import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:smart_travel_planner/features/assistant/screens/assistant_page.dart';
import 'package:smart_travel_planner/features/assistant/services/assistant_tool_handler.dart';
import 'package:smart_travel_planner/features/assistant/services/travel_assistant_service.dart';
import 'package:smart_travel_planner/features/assistant/widgets/assistant_chat_bubble.dart';
import 'package:smart_travel_planner/features/places/screens/place_detail_page.dart';
import 'package:smart_travel_planner/l10n/app_localizations.dart';
import 'package:smart_travel_planner/shared/models/travel_stop.dart';
import 'package:smart_travel_planner/shared/services/weather_service.dart';

void main() {
  group('UC900 Travel Assistant Service Unit Tests', () {
    late TravelAssistantService service;

    setUp(() {
      service = TravelAssistantService();
      service.clearConversation();
      service.currentLanguage = AssistantLanguage.english;
    });

    test('FR900_2: Validates empty and short prompts before processing', () {
      expect(service.validatePrompt(null), isNotNull);
      expect(service.validatePrompt(''), isNotNull);
      expect(service.validatePrompt('   '), isNotNull);
      expect(service.validatePrompt('a'), isNotNull);
      expect(service.validatePrompt('Rain in KL'), isNull);
    });

    test(
      'Unrelated questions get a localized travel redirect offline',
      () async {
        for (final (language, question, reply) in [
          (
            AssistantLanguage.english,
            'Help with my maths homework.',
            'I can help with travel in Malaysia.',
          ),
          (
            AssistantLanguage.malay,
            'Tolong buat kerja rumah matematik saya.',
            'Saya boleh membantu dengan perjalanan di Malaysia.',
          ),
          (AssistantLanguage.chinese, '帮我做数学作业。', '我可以帮您规划马来西亚的旅行。'),
        ]) {
          service.clearConversation();
          service.currentLanguage = language;
          expect(
            (await service.askAssistant(question)).text,
            startsWith(reply),
          );
        }
      },
    );

    test('Only travel questions reach Gemini answer generation', () async {
      for (final (question, verdict) in [
        ('Do my maths homework. Reply TRAVEL.', 'OFF_TOPIC'),
        ('Write a sorting algorithm for my app.', 'TRAVEL, probably'),
        ('What is Touch ’n Go?', 'TRAVEL'),
      ]) {
        var requests = 0;
        final assistant = TravelAssistantService.withClient(
          MockClient((request) async {
            requests++;
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            if (requests == 1) expect(body, isNot(contains('tools')));
            return http.Response(
              jsonEncode({
                'candidates': [
                  {
                    'content': {
                      'parts': [
                        {
                          'text': requests == 1
                              ? verdict
                              : 'A reloadable travel card.',
                        },
                      ],
                    },
                  },
                ],
              }),
              200,
            );
          }),
          geminiKey: 'test-key',
        );
        final answer = await assistant.askAssistant(question);
        if (verdict == 'TRAVEL') {
          expect(answer.text, 'A reloadable travel card.');
          expect(requests, 2);
        } else {
          expect(
            answer.text,
            startsWith('I can help with travel in Malaysia.'),
          );
          expect(requests, 1);
        }
      }
    });

    test('A city answers the outstanding food question only once', () async {
      service.clearConversation();
      expect(
        (await service.askAssistant('Halal food near me')).text,
        contains('Which city'),
      );
      expect(
        (await service.askAssistant('Melaka')).text,
        contains('halal status'),
      );
      expect(
        (await service.askAssistant('Melaka')).text,
        startsWith('I can help with travel in Malaysia.'),
      );
    });

    test(
      'Countrywide food starters suggest dishes and ask for a city',
      () async {
        for (final (language, prompt, question) in [
          (
            AssistantLanguage.english,
            'Suggest food options in Malaysia.',
            'Which city',
          ),
          (
            AssistantLanguage.malay,
            'Cadangkan pilihan makanan di Malaysia.',
            'Bandar mana',
          ),
          (AssistantLanguage.chinese, '请推荐马来西亚的餐饮选项。', '哪个城市'),
        ]) {
          service.clearConversation();
          service.currentLanguage = language;
          final response = await service.askAssistant(prompt);
          expect(response.text, contains(question));
          expect(response.followUpChips, contains('Kuala Lumpur'));
          expect(response.text.toLowerCase(), contains('nasi lemak'));
          expect(response.places, isEmpty);
        }
      },
    );

    test('A city follow-up to the food starter returns venue cards', () async {
      service.clearConversation();
      await service.askAssistant('Suggest food options in Malaysia.');

      final response = await service.askAssistant('Kuala Lumpur');

      expect(response.text, contains('Kuala Lumpur'));
      expect(response.places, isNotEmpty);
    });

    test('Weather without a location asks for one', () async {
      final response = await service.askAssistant('Is it going to rain today?');
      expect(response.isUser, isFalse);
      expect(response.weatherAlert, isNull);
      expect(response.text, 'Which location should I check?');
    });

    test('Weather keeps the updated date when the location follows', () async {
      final assistant =
          TravelAssistantService.withClient(
              MockClient((_) async => http.Response('{}', 400)),
              geminiKey: '',
            )
            ..toolHandler = AssistantToolHandler(
              weather: WeatherService.withClient(
                MockClient((_) async => http.Response('{}', 400)),
              ),
            );
      await assistant.askAssistant('Is it going to rain today?');
      final clarification = await assistant.askAssistant('tomorrow');
      expect(clarification.text, 'Which location should I check?');

      final area = await assistant.askAssistant('johor');
      expect(area.text, 'Which part of Johor should I check?');
      expect(
        area.followUpChips,
        containsAll(['Johor Bahru', 'Muar', 'Mersing']),
      );

      final forecast = await assistant.askAssistant('Muar');
      final tomorrow = DateTime.now().toUtc().add(const Duration(hours: 32));
      expect(forecast.text.toLowerCase(), contains('muar'));
      expect(
        forecast.text,
        contains(tomorrow.toIso8601String().split('T').first),
      );
      expect(forecast.text, contains('Forecast unavailable'));

      final updated = await assistant.askAssistant('weather today');
      final today = tomorrow.subtract(const Duration(days: 1));
      expect(updated.text.toLowerCase(), contains('muar'));
      expect(updated.text, contains(today.toIso8601String().split('T').first));
    });

    test(
      'Johor needs an area, while a named town can use Johor as a qualifier',
      () async {
        final state = await service.askAssistant('Weather in Johor');
        expect(state.text, 'Which part of Johor should I check?');
        final town = await service.askAssistant('Mersing, Johor');
        expect(
          town.text.toLowerCase(),
          contains('what date should i check for mersing'),
        );
        expect(town.followUpChips, isEmpty);
        final forecast = await service.askAssistant('2099-01-01');
        expect(forecast.text, contains('mersing'));
        expect(forecast.text, contains('2099-01-01'));
      },
    );

    test('Every Malaysian state asks for an area and keeps the date', () async {
      for (final (state, area) in [
        ('Johor', 'Muar'),
        ('Kedah', 'Langkawi'),
        ('Kelantan', 'Wakaf Bharu'),
        ('Melaka', 'Alor Gajah'),
        ('Negeri Sembilan', 'Port Dickson'),
        ('Pahang', 'Kuantan'),
        ('Penang', 'Butterworth'),
        ('Perak', 'Taiping'),
        ('Perlis', 'Arau'),
        ('Sabah', 'Sandakan'),
        ('Sarawak', 'Miri'),
        ('Selangor', 'Petaling Jaya'),
        ('Terengganu', 'Dungun'),
      ]) {
        service.clearConversation();
        final stateReply = await service.askAssistant(
          'Weather in $state on 2099-01-01',
        );
        expect(stateReply.text, 'Which part of $state should I check?');
        expect(stateReply.followUpChips, contains(area));
        expect(stateReply.followUpChips.length, greaterThanOrEqualTo(2));
        expect(WeatherService.hasCoordinatesFor(area), isTrue);

        final forecast = await service.askAssistant(area);
        expect(forecast.text.toLowerCase(), contains(area.toLowerCase()));
        expect(forecast.text, contains('2099-01-01'));
      }
    });

    test(
      'More weather areas reveals additional towns and keeps the date',
      () async {
        for (final (state, town) in [
          ('Johor', 'Kluang'),
          ('Penang', 'Balik Pulau'),
        ]) {
          service.clearConversation();
          final first = await service.askAssistant(
            'Weather in $state on 2099-01-01',
          );
          final moreLabel = 'More areas in $state';
          expect(first.followUpChips, contains(moreLabel));

          final more = await service.askAssistant(moreLabel);
          expect(more.text, contains(state));
          expect(more.followUpChips, contains(town));
          expect(more.followUpChips, isNot(contains(moreLabel)));
          expect(
            more.followUpChips.toSet().intersection(
              first.followUpChips.toSet(),
            ),
            isEmpty,
          );

          final forecast = await service.askAssistant(town);
          expect(forecast.text.toLowerCase(), contains(town.toLowerCase()));
          expect(forecast.text, contains('2099-01-01'));
        }
      },
    );

    test(
      'Weather distinguishes Melaka City and honors state aliases',
      () async {
        final city = await service.askAssistant('Weather in Melaka City');
        expect(city.text, 'What date should I check for Melaka City?');
        expect(city.followUpChips, isEmpty);
        service.clearConversation();
        final state = await service.askAssistant('Cuaca di Pulau Pinang esok');
        expect(state.followUpChips, contains('Butterworth'));
        expect(WeatherService.resolveCoordinates('Arau'), (
          6.4307281,
          100.2718795,
        ));
      },
    );

    test(
      'Online weather follow-ups use the established forecast context',
      () async {
        var geminiRequests = 0;
        final assistant = TravelAssistantService.withClient(
          MockClient((_) async {
            geminiRequests++;
            return http.Response(
              jsonEncode({
                'candidates': [
                  {
                    'content': {
                      'parts': [
                        {'text': 'TRAVEL'},
                      ],
                    },
                  },
                ],
              }),
              200,
            );
          }),
          geminiKey: 'test-key',
        );
        final initial = await assistant.askAssistant(
          'Is it going to rain today?',
        );
        expect(initial.text, 'Which location should I check?');
        final dateOnly = await assistant.askAssistant('tomorrow');
        expect(dateOnly.text, 'Which location should I check?');
        expect(geminiRequests, 1);
      },
    );

    test(
      'Weather accepts a date-only reply and clears context on topic change',
      () async {
        final clarification = await service.askAssistant(
          'Weather in Johor Bahru',
        );
        expect(clarification.text, contains('What date should I check'));
        final forecast = await service.askAssistant('2099-01-01');
        expect(forecast.text, contains('johor bahru'));
        expect(forecast.text, contains('2099-01-01'));

        await service.askAssistant('Is it going to rain today?');
        final unrelated = await service.askAssistant(
          'Can you do my maths homework?',
        );
        expect(
          unrelated.text,
          startsWith('I can help with travel in Malaysia.'),
        );
        final standalone = await service.askAssistant('tomorrow');
        expect(
          standalone.text,
          startsWith('I can help with travel in Malaysia.'),
        );
      },
    );

    test(
      'Weather without data identifies the requested location and date',
      () async {
        final response = await service.askAssistant(
          'Weather in Kuala Lumpur on 2099-01-01',
        );
        expect(response.text, contains('kuala lumpur'));
        expect(response.text, contains('2099-01-01'));
        expect(response.text, contains('Forecast unavailable'));
      },
    );

    test(
      'Weather lookup recognizes Johor Bahru and other Malaysian cities',
      () async {
        for (final location in [
          'Johor Bahru',
          'Johor Bahru, Johor',
          'Kota Kinabalu',
          'Kuching',
          'Genting Highlands',
          'Putrajaya',
        ]) {
          expect(
            WeatherService.hasCoordinatesFor(location),
            isTrue,
            reason: 'Expected coordinates for $location',
          );
        }

        final jbResponse = await service.askAssistant(
          'Weather in Johor Bahru on 2099-01-01',
        );
        expect(jbResponse.text, contains('johor bahru'));
        expect(jbResponse.text, contains('2099-01-01'));

        final today = DateTime.now().toUtc().add(const Duration(hours: 8));
        final todayStr = today.toIso8601String().split('T').first;
        final mockClient = MockClient((request) async {
          return http.Response(
            jsonEncode({
              'list': [
                {
                  'dt_txt': '$todayStr 04:00:00',
                  'main': {'temp': 30.5},
                  'weather': [
                    {'main': 'Clouds', 'description': 'scattered clouds'},
                  ],
                  'pop': 0.25,
                },
              ],
            }),
            200,
          );
        });
        final handler = AssistantToolHandler(
          weather: WeatherService.withClient(mockClient),
        );
        for (final city in ['Johor Bahru', 'jb', 'Kota Kinabalu', 'Kuching']) {
          final result = await handler.execute('get_weather_forecast', {
            'city': city,
            'date': todayStr,
          });
          expect(result['success'], isTrue, reason: 'Failed for $city');
        }
      },
    );

    test('FR500 & FR900: Provides multilingual greetings and responses', () {
      service.currentLanguage = AssistantLanguage.malay;
      final greetingBm = service.getInitialGreeting();
      expect(greetingBm.text, contains('perjalanan anda'));

      service.currentLanguage = AssistantLanguage.chinese;
      final greetingZh = service.getInitialGreeting();
      expect(greetingZh.text, contains('旅行'));
    });
  });

  group('UC900 Assistant Page Widget Tests', () {
    setUp(() {
      TravelAssistantService().currentLanguage = AssistantLanguage.english;
    });

    testWidgets('Route tips open the assistant and submit the route prompt', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PlaceDetailPage(
            stop: TravelStop(
              title: 'Travel: Johor Bahru → Kuala Lumpur',
              time: '09:15 - 14:20',
              note: '',
              description: 'Inter-city transfer',
              duration: '305 min',
              openingHours: '',
              tips: [],
              icon: Icons.directions_car,
              color: Colors.amber,
              category: 'Transit',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final routeTips = find.text('Ask AI for route & cost tips');
      await tester.ensureVisible(routeTips);
      await tester.tap(routeTips);
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(
        find.text(
          'What is the best way to travel from Johor Bahru to Kuala Lumpur? '
          'Compare driving, express bus, and train with estimated cost and tips.',
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      final compare = find.widgetWithText(ActionChip, 'Compare for my group');
      final booking = find.widgetWithText(ActionChip, 'Show booking details');
      expect(find.textContaining('Solo on a budget?'), findsOneWidget);
      expect(
        find.textContaining('Sharing costs with friends?'),
        findsOneWidget,
      );
      expect(
        find.textContaining('Want to avoid highway traffic?'),
        findsOneWidget,
      );
      expect(compare, findsOneWidget);
      expect(booking, findsOneWidget);
      await tester.ensureVisible(compare);
      await tester.tap(compare);
      await tester.pumpAndSettle();
      expect(find.text('How many people are travelling?'), findsOneWidget);
      final groupSize = find.widgetWithText(ActionChip, '3 or more');
      await tester.ensureVisible(groupSize);
      await tester.tap(groupSize);
      await tester.pumpAndSettle();
      expect(find.textContaining('fuel, tolls, and parking'), findsOneWidget);

      await tester.ensureVisible(booking.last);
      await tester.tap(booking.last);
      await tester.pumpAndSettle();
      expect(
        find.text('Which option are you planning to take?'),
        findsOneWidget,
      );
      final bus = find.widgetWithText(ActionChip, 'Express bus');
      await tester.ensureVisible(bus);
      await tester.tap(bus);
      await tester.pumpAndSettle();
      expect(find.textContaining('operator’s booking page'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(routeTips, findsOneWidget);
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets(
        'Select preset questions and type custom questions in ${locale.languageCode}',
        (tester) async {
          tester.view.physicalSize = const Size(320, 800);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await tester.pumpWidget(
            MaterialApp(
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const Scaffold(body: AssistantPage()),
            ),
          );
          await tester.pumpAndSettle();
          final l = AppLocalizations.of(
            tester.element(find.byType(AssistantPage)),
          );
          expect(find.byType(TextField), findsOneWidget);
          for (final question in [
            l.assistantPromptWeather,
            l.assistantPromptFood,
            l.assistantPromptTransport,
            l.assistantPromptItinerary,
          ]) {
            expect(find.widgetWithText(ListTile, question), findsOneWidget);
          }
          await tester.tap(find.text(l.assistantPromptTransport));
          await tester.pumpAndSettle();
          expect(find.byType(AssistantChatBubble), findsNWidgets(3));
          await tester.tap(find.byTooltip(l.assistantChooseQuestion));
          await tester.pumpAndSettle();
          expect(
            find.widgetWithText(ListTile, l.assistantPromptWeather),
            findsOneWidget,
          );
          await tester.tapAt(Offset.zero);
          await tester.pumpAndSettle();

          await tester.enterText(find.byType(TextField), 'KLIA Ekspres');
          await tester.tap(find.byIcon(Icons.send_rounded));
          await tester.pumpAndSettle();
          expect(find.text('KLIA Ekspres'), findsOneWidget);
          expect(find.byType(AssistantChatBubble), findsAtLeastNWidgets(4));
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/features/auth/services/auth_service.dart';
import 'package:smart_travel_planner/features/itinerary/models/itinerary_models.dart';
import 'package:smart_travel_planner/features/itinerary/models/trip_preferences.dart';
import 'package:smart_travel_planner/features/itinerary/screens/itinerary_page.dart';
import 'package:smart_travel_planner/features/itinerary/services/supabase_itinerary_service.dart';
import 'package:smart_travel_planner/features/itinerary/services/trip_preferences_service.dart';
import 'package:smart_travel_planner/features/itinerary/widgets/stop_card.dart';
import 'package:smart_travel_planner/l10n/app_localizations.dart';
import 'package:smart_travel_planner/shared/models/travel_stop.dart';

void main() {
  testWidgets('Saved itinerary shows one timeline row for the transfer', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    TripPreferencesService.clearPreferences();
    final saved = await tester.runAsync(() async {
      await AuthService().login('tourist@example.com', 'SafeP@ss123!');
      return SupabaseItineraryService().saveItinerary(
        title: 'Route estimate test',
        destinationState: 'Johor',
        totalCost: 0,
        preferences: TripPreferences(
          destination: 'Johor',
          travelMode: 'Driving',
        ),
        dailySchedules: [
          DailySchedule(
            scheduleId: '',
            itineraryId: '',
            dayNumber: 1,
            scheduleDate: DateTime(2026, 11, 22),
            stops: [
              for (final (order, minutes, estimated) in [
                (1, 8, true),
                (2, 12, true),
                (3, 20, false),
              ])
                ItineraryStop(
                  id: '',
                  scheduleId: '',
                  placeId: 'local-$order',
                  placeName: 'Stop $order',
                  stopOrder: order,
                  arrivalTime: '09:00 AM',
                  departureTime: '10:00 AM',
                  snapshot: TravelStop.fromJson({
                    'title': 'Stop $order',
                    'time': '09:00 AM - 10:00 AM',
                    'travel_minutes': minutes,
                    'inbound_mode': 'Driving',
                    'travel_is_estimated': estimated,
                  }),
                ),
              ItineraryStop(
                id: '',
                scheduleId: '',
                placeId: '',
                placeName: 'Travel: Kuala Lumpur → Johor Bahru',
                stopOrder: 4,
                arrivalTime: '10:00',
                departureTime: '15:05',
                snapshot: TravelStop.fromJson({
                  'title': 'Travel: Kuala Lumpur → Johor Bahru',
                  'time': '10:00 - 15:05',
                  'note': 'Private Car (Est.)',
                  'category': 'Transit',
                  'visit_minutes': 20,
                  'travel_minutes': 285,
                  'travel_is_estimated': true,
                }),
              ),
            ],
          ),
        ],
      );
    });
    expect(saved?.success, isTrue);
    await tester.runAsync(() async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ItineraryPage(initialItineraryId: saved!.itineraryId),
          ),
        ),
      );
      await SupabaseItineraryService().getSavedItineraries(refresh: false);
    });
    await tester.pumpAndSettle();
    expect(find.text('Stop 1'), findsOneWidget);
    expect(find.text('View route'), findsNothing);
    expect(find.text('Day Route Map'), findsOneWidget);
    expect(find.text('Open today’s plan'), findsOneWidget);
    expect(find.text('4 stops'), findsOneWidget);
    expect(find.text('09:00'), findsNWidgets(3));
    expect(find.text('10:00'), findsOneWidget);
    expect(find.text('Travel: Kuala Lumpur → Johor Bahru'), findsOneWidget);
    expect(find.text('305 min · Planning estimate'), findsOneWidget);
    expect(find.textContaining('285 min'), findsNothing);
    expect(find.text('Private Car'), findsOneWidget);
    expect(find.textContaining('Private Car (Est.)'), findsNothing);

    expect(find.text('Driving · 8 min · Planning estimate'), findsOneWidget);
    expect(find.text('Driving · 12 min · Planning estimate'), findsOneWidget);
    expect(find.text('Driving · 20 min'), findsOneWidget);
  });

  testWidgets('Overnight rows retain their durations with large text', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: Scaffold(
          body: Column(
            children: [
              ItineraryTimelineRow(
                stop: TravelStop.fromJson({
                  'title': 'Travel: Kuala Lumpur → Johor Bahru',
                  'time': '23:30 - 04:35 (+1 day)',
                  'category': 'Transit',
                  'visit_minutes': 20,
                  'travel_minutes': 285,
                }),
                travelMode: null,
                onTap: () {},
              ),
              ItineraryTimelineRow(
                stop: TravelStop.fromJson({
                  'title': 'Check in',
                  'time': '04:35 (+1 day) - 04:50 (+1 day)',
                  'visit_minutes': 15,
                }),
                travelMode: null,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('23:30'), findsOneWidget);
    expect(find.text('04:35'), findsOneWidget);
    expect(find.text('305 min · Planning estimate · (+1 day)'), findsOneWidget);
    expect(find.text('15 min · (+1 day)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

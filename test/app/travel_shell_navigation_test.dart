import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/app/smart_travel_app.dart';
import 'package:smart_travel_planner/app/travel_shell.dart';
import 'package:smart_travel_planner/features/auth/services/auth_service.dart';
import 'package:smart_travel_planner/features/itinerary/models/trip_preferences.dart';
import 'package:smart_travel_planner/features/itinerary/screens/itinerary_ready_page.dart';
import 'package:smart_travel_planner/features/itinerary/screens/itinerary_page.dart';
import 'package:smart_travel_planner/features/itinerary/screens/my_trips_screen.dart';
import 'package:smart_travel_planner/features/itinerary/screens/trip_selection_screen.dart';
import 'package:smart_travel_planner/features/itinerary/screens/planner_page.dart';
import 'package:smart_travel_planner/features/itinerary/services/smart_itinerary_service.dart';
import 'package:smart_travel_planner/features/itinerary/services/supabase_itinerary_service.dart';
import 'package:smart_travel_planner/features/itinerary/services/trip_preferences_service.dart';
import 'package:smart_travel_planner/shared/data/malaysia_states.dart';
import 'package:smart_travel_planner/shared/services/location_service.dart';
import 'package:smart_travel_planner/shared/widgets/app_header.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    TripPreferencesService.clearPreferences();
    SmartItineraryService.clearLiveCache();
    SupabaseItineraryService.resetOperationsForTesting();
  });

  testWidgets(
    'Explore header and distance origin follow a destination change',
    (tester) async {
      final location = LocationService();
      final initialPoint = location.currentLocation;
      final initialArea = location.currentAreaName;
      final initialState = location.currentState;
      final initialGps = location.isUsingRealGps;
      addTearDown(
        () => location.updateLocation(
          initialPoint,
          initialArea,
          state: initialState,
          isRealGps: initialGps,
        ),
      );

      await _withApp(tester, () async {
        final change = find.text('Change');
        await tester.ensureVisible(change);
        await tester.tap(change);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ListTile, 'Johor'));
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Johor'),
          ),
          findsOneWidget,
        );
        final johorBahru = malaysiaStatesData.first.areas.singleWhere(
          (area) => area.name == 'Johor Bahru',
        );
        expect(
          location.currentLocation,
          LatLng(johorBahru.latitude, johorBahru.longitude),
        );
      });
    },
  );

  testWidgets('Explore combines dashboard and discovery in one scroll view', (
    tester,
  ) async {
    await _withApp(tester, () async {
      expect(find.text('Featured story'), findsOneWidget);
      expect(find.byKey(const ValueKey('home-my-trips')), findsOneWidget);
      expect(find.text('My Trips'), findsOneWidget);
      expect(find.byKey(const ValueKey('home-community')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('home-my-trips')),
          matching: find.byWidgetPredicate(
            (widget) =>
                widget is Image &&
                widget.image is AssetImage &&
                (widget.image as AssetImage).assetName ==
                    'assets/recognition/my_trips_cameron_highlands.png',
          ),
        ),
        findsOneWidget,
      );
      for (final key in ['home-my-trips', 'home-community']) {
        expect(
          find.descendant(
            of: find.byKey(ValueKey(key)),
            matching: find.byIcon(Icons.arrow_forward_rounded),
          ),
          findsOneWidget,
        );
      }
      expect(find.text('Travel dashboard'), findsNothing);
      expect(find.text('Map View'), findsNothing);
      expect(
        find.byKey(const PageStorageKey('explore-attractions-list')),
        findsOneWidget,
      );
      await tester.ensureVisible(find.text('Featured story'));
      await tester.pump(const Duration(milliseconds: 350));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('Featured story uses the landmark image and fits its content', (
    tester,
  ) async {
    await _withApp(tester, () async {
      await tester.tap(find.text('Featured story'));
      await tester.pumpAndSettle();
      final image = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/recognition/featured_sultan_abdul_samad.png',
      );
      expect(image, findsOneWidget);
      final button = find.text('Plan a Trip to Kuala Lumpur');
      expect(button, findsOneWidget);
      final sheetBottom = tester.getBottomLeft(find.byType(BottomSheet)).dy;
      final buttonBottom = tester
          .getBottomLeft(
            find.ancestor(of: button, matching: find.byType(ElevatedButton)),
          )
          .dy;
      expect(sheetBottom - buttonBottom, lessThan(80));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets(
    'Five tabs open their destinations and Explore opens empty My Trips',
    (tester) async {
      await _withApp(tester, () async {
        for (final entry in {
          'Community': 'Community',
          'Scan': 'Image Recognition',
          'Plan': 'Plan Your Trip',
          'AI': 'Trip Assistant',
        }.entries) {
          await tester.tap(_tab(entry.key));
          await tester.pumpAndSettle();
          expect(
            find.descendant(
              of: find.byType(AppHeader),
              matching: find.text(entry.value),
            ),
            findsOneWidget,
          );
          expect(find.byTooltip('Notifications'), findsOneWidget);
        }
        await tester.tap(_tab('Explore'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('home-my-trips')));
        await tester.pumpAndSettle();
        expect(find.byType(TripSelectionScreen), findsOneWidget);
        await tester.pageBack();
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('home-my-trips')), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets(
    'Empty trips opens Plan and My Trips preserves the planner draft',
    (tester) async {
      await _withApp(tester, () async {
        await tester.tap(find.byKey(const ValueKey('home-my-trips')));
        await tester.pumpAndSettle();
        expect(find.byType(TripSelectionScreen), findsOneWidget);
        if (find.text('Plan Your Trip').evaluate().isNotEmpty) {
          await tester.tap(find.text('Plan Your Trip'));
          await tester.pumpAndSettle();
        } else {
          await tester.pageBack();
          await tester.pumpAndSettle();
          await tester.tap(_tab('Plan'));
          await tester.pumpAndSettle();
        }
        expect(find.byType(MyTripsScreen), findsNothing);
        expect(find.byKey(const ValueKey('plan-my-trips')), findsOneWidget);

        // Complete the full-page calendar gate first
        final today = DateTime.now();
        await tester.tap(find.text('${today.day}').first);
        await tester.pump();
        final endDay = today.day < 28 ? today.day + 1 : today.day;
        await tester.tap(find.text('$endDay').last);
        await tester.pump();
        await tester.tap(find.text('Confirm travel dates'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Select Destination'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Johor'));
        await tester.pumpAndSettle();
        expect(find.text('Johor'), findsOneWidget);
        await tester.ensureVisible(find.byKey(const ValueKey('plan-my-trips')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('plan-my-trips')));
        await tester.pumpAndSettle();
        expect(find.byType(MyTripsScreen), findsNothing);
        expect(find.byType(TripSelectionScreen), findsOneWidget);
        await tester.pageBack();
        await tester.pumpAndSettle();
        expect(find.text('Johor'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets('View Itinerary opens My Trips and back returns to Plan', (
    tester,
  ) async {
    await _withApp(tester, () async {
      await tester.tap(_tab('Plan'));
      await tester.pumpAndSettle();
      final planner = tester.widget<PlannerPage>(find.byType(PlannerPage));
      // Use the planner's completion callback without requesting live APIs.
      unawaited(
        Navigator.of(tester.element(find.byType(PlannerPage))).push<void>(
          MaterialPageRoute(
            builder: (_) =>
                ItineraryReadyPage(onViewItinerary: planner.onItineraryReady),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('View Itinerary'));
      await tester.tap(find.text('View Itinerary'));
      await tester.pumpAndSettle();
      expect(find.byType(MyTripsScreen), findsOneWidget);
      expect(find.byType(ItineraryReadyPage), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('plan-my-trips')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('Plan shows trip choices before opening an itinerary', (
    tester,
  ) async {
    const preferences = TripPreferences(
      destination: 'Kuala Lumpur',
      numberOfDays: 2,
      dailyStartTime: TimeOfDay(hour: 9, minute: 0),
      dailyEndTime: TimeOfDay(hour: 21, minute: 0),
      interests: ['Culture'],
      budgetCategory: 'Medium',
      travelMode: 'Driving',
    );
    final validation = TripPreferencesService.validatePreferences(preferences);
    expect(validation.success, isTrue);
    await _withApp(tester, () async {
      TripPreferencesService.activate(preferences);
      await tester.tap(find.byKey(const ValueKey('home-my-trips')));
      await tester.pumpAndSettle();
      expect(find.byType(TripSelectionScreen), findsOneWidget);
      await tester.tap(find.text('Kuala Lumpur Custom Schedule').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Day 2'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<DayPill>(
              find.byWidgetPredicate((w) => w is DayPill && w.label == 'Day 2'),
            )
            .active,
        isTrue,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(TripSelectionScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('home-my-trips')), findsOneWidget);
      await tester.tap(_tab('Plan'));
      await tester.pumpAndSettle();
      expect(find.text('Continue trip'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('plan-my-trips')));
      await tester.pumpAndSettle();
      expect(find.byType(TripSelectionScreen), findsOneWidget);
      expect(find.text('Select Planned Itinerary'), findsOneWidget);
      await tester.tap(find.text('Kuala Lumpur Custom Schedule').last);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<DayPill>(
              find.byWidgetPredicate((w) => w is DayPill && w.label == 'Day 2'),
            )
            .active,
        isFalse,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(TripSelectionScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('Plan continues the current saved trip on today’s itinerary day', (
    tester,
  ) async {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    await tester.runAsync(() async {
      await AuthService().loginAsGuest();
      for (final (title, offset, asDraft) in [
        ('Current Johor Trip', 0, false),
        ('Finished Johor Trip', -4, false),
        ('Upcoming Johor Trip', 2, false),
        ('Johor Draft', 0, true),
      ]) {
        final start = DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day + offset,
        );
        final result = await SupabaseItineraryService().saveItinerary(
          title: title,
          destinationState: 'Johor',
          totalCost: 0,
          dailySchedules: const [],
          preferences: TripPreferences(
            destination: 'Johor',
            numberOfDays: 3,
            startDate: start,
            endDate: DateTime(start.year, start.month, start.day + 2),
          ),
          asDraft: asDraft,
        );
        expect(result.success, isTrue);
      }
      final trips = await SupabaseItineraryService().getSavedItineraries(
        refresh: false,
      );
      expect(trips.map((trip) => trip.title), contains('Current Johor Trip'));
    });
    // Run widget reads on the test clock after saving the fixture in runAsync.
    SupabaseItineraryService.resetOperationsForTesting();

    await _withApp(tester, () async {
      await tester.tap(_tab('Plan'));
      await tester.pumpAndSettle();
      expect(find.text('Current trip'), findsOneWidget);
      expect(find.text('Current Johor Trip'), findsOneWidget);
      expect(find.text('Finished Johor Trip'), findsNothing);
      expect(find.text('Upcoming Johor Trip'), findsNothing);
      expect(find.text('Johor Draft'), findsNothing);
      expect(find.text('Day 2 of 3'), findsOneWidget);

      await tester.tap(find.text('Continue trip'));
      await tester.pumpAndSettle();
      expect(find.byType(MyTripsScreen), findsOneWidget);
      expect(find.byType(TripSelectionScreen), findsNothing);
      final dayTwo = find.byWidgetPredicate(
        (widget) => widget is DayPill && widget.label == 'Day 2',
      );
      expect(tester.widget<DayPill>(dayTwo).active, isTrue);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(PlannerPage), findsOneWidget);
      expect(find.text('Continue trip'), findsOneWidget);
    });
  });

  testWidgets('Plan can continue a generated trip on its start date', (
    tester,
  ) async {
    await _withApp(tester, () async {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      TripPreferencesService.activate(
        TripPreferences(
          destination: 'Johor',
          startDate: today,
          endDate: today,
          dailyStartTime: const TimeOfDay(hour: 9, minute: 0),
          dailyEndTime: const TimeOfDay(hour: 18, minute: 0),
          budgetCategory: 'Medium',
          interests: const ['Culture'],
          travelMode: 'Driving',
        ),
      );

      await tester.tap(_tab('Plan'));
      await tester.pumpAndSettle();
      expect(find.text('Johor Custom Schedule'), findsOneWidget);
      expect(find.text('Day 1 of 1'), findsOneWidget);

      await tester.tap(find.text('Continue trip'));
      await tester.pumpAndSettle();
      final screen = tester.widget<MyTripsScreen>(find.byType(MyTripsScreen));
      expect(screen.initialDayIndex, 0);
      expect(screen.initialItineraryId, isNull);
      expect(find.text('Johor Custom Schedule'), findsWidgets);
    });
  });

  testWidgets(
    'Previous trip plan prompt stays hidden until Plan is tapped and clears after saving',
    (tester) async {
      final now = DateTime.now();
      SharedPreferences.setMockInitialValues({
        'planner_draft_v1_00000000-0000-4000-8000-000000000003':
            '{"destination":"Johor","startDate":"${now.add(const Duration(days: 1)).toIso8601String()}","endDate":"${now.add(const Duration(days: 3)).toIso8601String()}","destinationConfirmed":true,"datesConfirmed":true}',
      });

      await _withApp(tester, () async {
        // Must not prompt on Explore/Home launch.
        expect(find.text('Previous Trip Plan'), findsNothing);

        // Switching to Community or AI also must not prompt.
        await tester.tap(_tab('Community'));
        await tester.pumpAndSettle();
        expect(find.text('Previous Trip Plan'), findsNothing);

        // Tapping Plan shows the prompt when there is an unsaved draft.
        await tester.tap(_tab('Plan'));
        await tester.pumpAndSettle();
        expect(find.text('Previous Trip Plan'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('plan-prompt-continue-btn')),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Plan Your Trip'),
          ),
          findsOneWidget,
        );
        expect(find.text('Johor'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets(
    'Saving an itinerary clears the planner draft so Plan does not prompt again',
    (tester) async {
      final now = DateTime.now();
      const draftKey = 'planner_draft_v1_00000000-0000-4000-8000-000000000003';
      SharedPreferences.setMockInitialValues({
        draftKey:
            '{"destination":"Penang","startDate":"${now.add(const Duration(days: 1)).toIso8601String()}","endDate":"${now.add(const Duration(days: 3)).toIso8601String()}","destinationConfirmed":true,"datesConfirmed":true}',
      });

      await tester.runAsync(() async {
        await AuthService().loginAsGuest();
        // Save as draft ("Decide later") -> should NOT clear the planner draft.
        final draftSave = await SupabaseItineraryService().saveItinerary(
          title: 'Penang Draft',
          destinationState: 'Penang',
          totalCost: 0,
          dailySchedules: const [],
          asDraft: true,
        );
        expect(draftSave.success, isTrue);
        final prefsAfterDraft = await SharedPreferences.getInstance();
        expect(prefsAfterDraft.getString(draftKey), isNotNull);

        // Final save -> MUST clear the planner draft.
        final finalizedSave = await SupabaseItineraryService().saveItinerary(
          title: 'Penang Trip',
          destinationState: 'Penang',
          totalCost: 0,
          dailySchedules: const [],
          asDraft: false,
        );
        expect(finalizedSave.success, isTrue);
        final prefsAfterSave = await SharedPreferences.getInstance();
        expect(prefsAfterSave.getString(draftKey), isNull);
      });

      await _withApp(tester, () async {
        expect(find.text('Previous Trip Plan'), findsNothing);
        await tester.tap(_tab('Plan'));
        await tester.pumpAndSettle();
        expect(find.text('Previous Trip Plan'), findsNothing);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets(
    'prompts confirmation when leaving Plan tab with unsaved selections',
    (tester) async {
      final now = DateTime.now();
      SharedPreferences.setMockInitialValues({
        'planner_draft_v1_00000000-0000-4000-8000-000000000003': jsonEncode({
          'startDate': now.add(const Duration(days: 1)).toIso8601String(),
          'endDate': now.add(const Duration(days: 3)).toIso8601String(),
          'datesConfirmed': true,
        }),
      });

      await _withApp(tester, () async {
        await tester.tap(_tab('Plan'));
        await tester.pumpAndSettle();

        // Dismiss the previous-selection prompt by continuing with the draft.
        final continueBtn = find.byKey(
          const ValueKey('plan-prompt-continue-btn'),
        );
        expect(continueBtn, findsOneWidget);
        await tester.tap(continueBtn);
        await tester.pumpAndSettle();

        // Try switching to AI tab -> should prompt to confirm leaving.
        await tester.tap(_tab('AI'));
        await tester.pumpAndSettle();
        expect(find.text('Leave trip planner?'), findsOneWidget);

        // Tap Stay -> remains on Plan Your Trip.
        await tester.tap(find.byKey(const ValueKey('plan-leave-stay-btn')));
        await tester.pumpAndSettle();
        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Plan Your Trip'),
          ),
          findsOneWidget,
        );

        // Try switching to AI tab again and choose Keep Draft & Leave.
        await tester.tap(_tab('AI'));
        await tester.pumpAndSettle();
        expect(find.text('Leave trip planner?'), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('plan-leave-keep-btn')));
        await tester.pumpAndSettle();
        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Trip Assistant'),
          ),
          findsOneWidget,
        );

        // Return to Plan: should resume draft directly without re-prompting.
        await tester.tap(_tab('Plan'));
        await tester.pumpAndSettle();
        expect(find.text('Previous Trip Plan'), findsNothing);
        await tester.tap(_tab('AI'));
        await tester.pumpAndSettle();
        expect(find.text('Leave trip planner?'), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('plan-leave-discard-btn')));
        await tester.pumpAndSettle();
        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Trip Assistant'),
          ),
          findsOneWidget,
        );

        final prefs = await SharedPreferences.getInstance();
        expect(
          prefs.getString(
            'planner_draft_v1_00000000-0000-4000-8000-000000000003',
          ),
          isNull,
        );
      });
    },
  );

  testWidgets(
    'does not prompt confirmation when leaving Plan tab with no user selections',
    (tester) async {
      await _withApp(tester, () async {
        await tester.tap(_tab('Plan'));
        await tester.pumpAndSettle();

        await tester.tap(_tab('AI'));
        await tester.pumpAndSettle();

        expect(find.text('Leave trip planner?'), findsNothing);
        expect(
          find.descendant(
            of: find.byType(AppHeader),
            matching: find.text('Trip Assistant'),
          ),
          findsOneWidget,
        );
      });
    },
  );
}

Finder _tab(String label) => find.descendant(
  of: find.byType(TravelBottomNavigation),
  matching: find.text(label),
);

Future<void> _withApp(
  WidgetTester tester,
  Future<void> Function() check,
) async {
  debugNetworkImageHttpClientProvider = () => _ImageClient();
  tester.view.physicalSize = const Size(800, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  try {
    await tester.runAsync(() => AuthService().loginAsGuest());
    await tester.pumpWidget(const SmartTravelApp());
    await tester.pumpAndSettle();
    if (find.text('Previous Trip Plan').evaluate().isEmpty &&
        find
            .byKey(const ValueKey('spotlight-dismiss-btn'))
            .evaluate()
            .isNotEmpty) {
      await tester.tap(find.byKey(const ValueKey('spotlight-dismiss-btn')));
      await tester.pumpAndSettle();
    }
    await check();
  } finally {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    debugNetworkImageHttpClientProvider = null;
  }
}

// Keep avatar and place images deterministic without external HTTP requests.
final _imageBytes = File('assets/recognition/nasi_lemak.jpg').readAsBytesSync();

class _ImageClient extends Fake implements HttpClient {
  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _ImageRequest();
}

class _ImageRequest extends Fake implements HttpClientRequest {
  @override
  Future<HttpClientResponse> close() async => _ImageResponse();
}

class _ImageResponse extends Stream<List<int>> implements HttpClientResponse {
  @override
  int get statusCode => HttpStatus.ok;
  @override
  int get contentLength => _imageBytes.length;
  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;
  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream<List<int>>.value(_imageBytes).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

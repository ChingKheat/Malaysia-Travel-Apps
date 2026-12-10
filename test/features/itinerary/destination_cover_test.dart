import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/features/auth/services/auth_service.dart';
import 'package:smart_travel_planner/features/itinerary/models/itinerary_models.dart';
import 'package:smart_travel_planner/features/itinerary/services/local_itinerary_store.dart';
import 'package:smart_travel_planner/features/itinerary/services/supabase_itinerary_service.dart';
import 'package:smart_travel_planner/features/itinerary/screens/trip_selection_screen.dart';
import 'package:smart_travel_planner/features/itinerary/widgets/trip_cover.dart';
import 'package:smart_travel_planner/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_travel_planner/features/itinerary/services/destination_covers.dart';
import 'package:smart_travel_planner/features/itinerary/models/destination_leg.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('legacy aliases resolve to stable catalog identifiers', () {
    for (final entry in {
      'KL': 'kuala_lumpur',
      'Malacca': 'melaka',
      'Pulau Pinang': 'penang',
      'JB': 'johor_bahru',
    }.entries) {
      expect(DestinationCovers.canonical(entry.key), entry.value);
    }
  });
  test('first planned leg wins, including after reordering', () {
    final jb = DestinationLeg.fromStateName(
      'Johor',
    ).copyWith(destinationId: 'jb', sequence: 2);
    final kl = DestinationLeg.fromStateName(
      'Kuala Lumpur',
    ).copyWith(sequence: 1, destinationId: 'kl');
    expect(DestinationCovers.primary('Johor', [jb, kl]), 'kuala_lumpur');
    expect(
      DestinationCovers.primary('Johor', [jb.copyWith(sequence: 0), kl]),
      'johor_bahru',
    );
    expect(DestinationCovers.primary('Atlantis', []), 'atlantis');
  });
  test('collection changes at local calendar boundaries', () {
    final start = DateTime(2026, 12, 2);
    expect(tripPeriod(start, 2, DateTime(2026, 12, 1)), TripPeriod.upcoming);
    expect(tripPeriod(start, 2, DateTime(2026, 12, 3, 23)), TripPeriod.current);
    expect(tripPeriod(start, 2, DateTime(2026, 12, 4)), TripPeriod.history);
  });
  test(
    'all bundled destinations have licensed photos with matching checksums',
    () async {
      SharedPreferences.setMockInitialValues({});
      final covers = DestinationCovers();
      await Future.wait([covers.load(), covers.load()]);
      expect(covers.catalog.value.length, 15);
      for (final photo in covers.catalog.value.values) {
        final data = await rootBundle.load(photo.asset!);
        expect(
          sha256
              .convert(
                data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
              )
              .toString(),
          photo.hash,
        );
        expect(
          photo.row['source_url'],
          startsWith('https://commons.wikimedia.org/'),
        );
        expect(photo.row['license_url'], isNotEmpty);
      }
    },
  );
  test(
    'private photos deduplicate, reload offline, and survive destination edits until reset',
    () async {
      SharedPreferences.setMockInitialValues({});
      await AuthService().login('tourist@example.com', 'SafeP@ss123!');
      final uid = AuthService().currentUser!.uid;
      final dir = await Directory.systemTemp.createTemp('citylore-cover-test');
      addTearDown(() => dir.delete(recursive: true));
      final covers = DestinationCovers(cacheRoot: dir);
      final data = await rootBundle.load(
        'assets/destination_covers/melaka.webp',
      );
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      final path = await covers.stage(uid, bytes);
      expect(await covers.stage(uid, bytes), path);
      final hash = sha256.convert(bytes).toString();
      final first = covers.imageFile('trip-covers', path, hash, uid: uid);
      expect(
        identical(first, covers.imageFile('trip-covers', path, hash, uid: uid)),
        isTrue,
      );
      expect((await first)?.lengthSync(), bytes.length);
      expect(
        await covers.imageFile('trip-covers', path, hash, uid: 'another-user'),
        isNull,
      );
      expect(
        await covers.imageFile(
          'destination-covers',
          'malaysia/missing.webp',
          hash,
        ),
        isNull,
      );
      await expectLater(
        covers.stage(uid, Uint8List(16)),
        throwsFormatException,
      );
      await expectLater(
        covers.stage(uid, Uint8List(2097153)),
        throwsFormatException,
      );
      final service = SupabaseItineraryService.withStore(LocalItineraryStore());
      final result = await service.saveItinerary(
        title: 'Holiday',
        destinationState: 'KL',
        totalCost: 0,
        dailySchedules: [],
        asDraft: true,
      );
      final id = result.itineraryId!;
      expect(await service.setCover(id, path, upload: true), isTrue);
      expect(
        await service.setCover(id, '../another/image', upload: true),
        isFalse,
      );
      await service.saveItinerary(
        title: 'Holiday',
        destinationState: 'Melaka',
        totalCost: 0,
        dailySchedules: [],
        itineraryId: id,
        asDraft: true,
      );
      Future<Itinerary> read() async => (await service.getSavedItineraries(
        includeDrafts: true,
        refresh: false,
      )).single;
      expect((await read()).coverChoice, path);
      expect(await service.setCover(id, 'penang'), isTrue);
      expect((await read()).coverChoice, 'penang');
      expect(await service.setCover(id, null), isTrue);
      final restored = await read();
      expect(restored.coverChoice, isNull);
      expect(
        DestinationCovers.primary(restored.destinationState, []),
        'melaka',
      );
    },
  );
  testWidgets(
    'large offline collection builds visible thumbnails and shares its destination cover',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.runAsync(
        () => AuthService().login('tourist@example.com', 'SafeP@ss123!'),
      );
      final uid = AuthService().currentUser!.uid;
      await LocalItineraryStore().write(uid, {
        for (var i = 0; i < 500; i++)
          'trip-$i': {
            'trip': {
              'itinerary_id': 'trip-$i',
              'user_id': uid,
              'title': 'Holiday $i',
              'destination_state': i == 0 ? 'Atlantis' : 'KL',
              'daily_schedules': [],
            },
            'pending': false,
            'draft': false,
          },
      });
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const TripSelectionScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Upcoming (500)'), findsOneWidget);
      expect(find.byType(TripCover).evaluate().length, inInclusiveRange(1, 24));
      await tester.drag(find.byType(ListView).first, const Offset(0, -450));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
  testWidgets(
    'offline photo priority and a broken library image fall back without external requests',
    (tester) async {
      final service = DestinationCovers.instance;
      final fresh = DestinationCovers();
      await tester.runAsync(fresh.load);
      final original = fresh.catalog.value;
      service.catalog.value = original;
      addTearDown(() => service.catalog.value = original);
      final trip = Itinerary.fromSupabase({
        'itinerary_id': 'trip',
        'user_id': 'owner',
        'destination_state': 'Johor',
        'daily_schedules': [
          {
            'day_number': 1,
            'schedule_date': '2026-12-02',
            'itinerary_stops': [
              {'place_id': 'curated_johor_03', 'place_name': 'Mosque'},
            ],
          },
        ],
      });
      Future<void> render(
        String destination,
        String region, {
        Itinerary? item,
      }) async {
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SizedBox(
                width: 200,
                height: 140,
                child: TripCover(
                  destination: destination,
                  region: region,
                  trip: item,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      String? asset() {
        final image =
            tester.widget<Image>(find.byType(Image).last).image as ResizeImage;
        return (image.imageProvider as AssetImage).assetName;
      }

      await render('penang', 'Johor', item: trip);
      expect(asset(), endsWith('/penang.webp'));
      service.catalog.value = {
        ...original,
        'missing': CoverPhoto({
          ...original['penang']!.row,
          'destination_id': 'missing',
        }, asset: 'assets/missing.webp'),
      };
      await render('missing', 'Johor', item: trip);
      for (var n = 0; n < 4; n++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(asset(), endsWith('/sultan_abu_bakar_mosque.jpg'));
      await render('unknown', 'Johor');
      expect(asset(), endsWith('/johor_bahru.webp'));
      await render('unknown', 'unknown');
      expect(find.byIcon(Icons.map_outlined), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/features/places/services/place_wishlist_cloud.dart';
import 'package:smart_travel_planner/features/places/services/place_wishlist_store.dart';
import 'package:smart_travel_planner/shared/models/attraction.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('wishlist persists places and separates users', () async {
    SharedPreferences.setMockInitialValues({});
    final place = Attraction(
      xid: 'google_test_place',
      name: 'Test Garden',
      latitude: 2.91,
      longitude: 101.68,
      category: 'Park',
      description: 'A garden',
    );
    final first = PlaceWishlistStore('first');
    await first.toggle(place);
    final saved = await PlaceWishlistStore('first').load();
    expect(saved.single.name, 'Test Garden');
    expect(saved.single.latitude, 2.91);
    expect(await PlaceWishlistStore('second').load(), isEmpty);
    await first.toggle(place);
    expect(await first.load(), isEmpty);
  });

  test('old Scan bookmarks appear in the wishlist once', () async {
    SharedPreferences.setMockInitialValues({
      'visual_scan_saved_spots:traveler': ['curated_kl_01'],
      'place_wishlist:traveler': '[]',
    });
    final store = PlaceWishlistStore('traveler');
    final first = await store.load();
    expect(first.single.name, contains('Petronas Twin Towers'));
    expect(await store.load(), hasLength(1));
    await store.toggle(first.single);
    expect(await store.load(), isEmpty);
  });

  test('uploads existing bookmarks and loads them on another device', () async {
    SharedPreferences.setMockInitialValues({
      'visual_scan_saved_spots:traveler': ['curated_kl_01'],
      'place_wishlist_notes:traveler': '{"curated_kl_01":"Visit at dusk"}',
    });
    final cloud = _MemoryWishlistCloud();
    final store = PlaceWishlistStore('traveler', cloud: cloud);
    final original = await store.load();
    expect(cloud.rows.keys, ['curated_kl_01']);

    SharedPreferences.setMockInitialValues({});
    final otherDevice = PlaceWishlistStore('traveler', cloud: cloud);
    final synced = await otherDevice.load();
    expect(synced.single.name, original.single.name);
    expect(await otherDevice.loadNotes(), {'curated_kl_01': 'Visit at dusk'});
  });

  test(
    'retries offline removals and keeps unrelated cloud bookmarks',
    () async {
      SharedPreferences.setMockInitialValues({});
      final cloud = _MemoryWishlistCloud();
      final store = PlaceWishlistStore('traveler', cloud: cloud);
      const place = Attraction(
        xid: 'garden',
        name: 'Garden',
        latitude: 2.91,
        longitude: 101.68,
        category: 'Park',
      );
      await store.add(place);
      await store.saveNote(place.xid, 'Bring water');
      cloud.rows['museum'] = {...cloud.rows['garden']!, 'id': 'museum'};
      cloud.offline = true;
      expect(await store.remove(place.xid), isTrue);
      expect(await store.load(), isEmpty);
      expect(cloud.rows.keys, contains('garden'));

      cloud.offline = false;
      expect((await store.load()).map((item) => item.xid), ['museum']);
      expect(cloud.rows['garden'], {'id': 'garden', 'deleted': true});

      SharedPreferences.setMockInitialValues({
        'place_wishlist:traveler': '[{"id":"garden","name":"Garden"}]',
      });
      final oldDevice = PlaceWishlistStore('traveler', cloud: cloud);
      expect((await oldDevice.load()).map((item) => item.xid), ['museum']);
    },
  );
}

class _MemoryWishlistCloud implements PlaceWishlistCloud {
  final rows = <String, Map<String, dynamic>>{};
  bool offline = false;

  @override
  bool isAuthenticated(String userId) => true;

  @override
  Future<List<Map<String, dynamic>>> load(String userId) async {
    if (offline) throw StateError('Offline');
    return rows.values.where((row) => row['deleted'] != true).toList();
  }

  @override
  Future<void> save(
    String userId,
    List<Map<String, dynamic>> places, {
    bool ignoreDuplicates = false,
  }) async {
    if (offline) throw StateError('Offline');
    for (final place in places) {
      final id = place['id'] as String;
      if (ignoreDuplicates && rows.containsKey(id)) continue;
      rows[id] = place;
    }
  }
}

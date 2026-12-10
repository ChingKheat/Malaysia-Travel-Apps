import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/features/image_recognition/services/recognition_history_store.dart';
import 'package:smart_travel_planner/features/image_recognition/services/recognition_clues.dart';
import 'package:smart_travel_planner/features/image_recognition/data/visual_scan_results.dart';
import 'package:smart_travel_planner/features/places/data/curated_attractions.dart';
import 'package:smart_travel_planner/features/places/services/place_wishlist_cloud.dart';
import 'package:smart_travel_planner/shared/models/attraction.dart';

/// Account-scoped wishlist for Explore and Scan with an offline cache.
class PlaceWishlistStore {
  PlaceWishlistStore(this.userId, {PlaceWishlistCloud? cloud})
    : _cloud = cloud ?? const SupabasePlaceWishlistCloud();

  final String userId;
  final PlaceWishlistCloud _cloud;
  static final _operations = <String, Future<void>>{};
  String get _key => 'place_wishlist_v2:$userId';
  String get _oldKey => 'place_wishlist:$userId';
  String get _migrationKey => 'place_wishlist_migrated:$userId';
  String get _legacyKey => 'visual_scan_saved_spots:$userId';
  String get _notesKey => 'place_wishlist_notes:$userId';

  Future<T> _serial<T>(Future<T> Function() operation) async {
    final result = (_operations[userId] ?? Future.value()).then(
      (_) => operation(),
    );
    final tail = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    _operations[userId] = tail;
    try {
      return await result;
    } finally {
      if (identical(_operations[userId], tail)) _operations.remove(userId);
    }
  }

  Future<Map<String, String>> loadNotes() => _serial(() async {
    try {
      final cache = await _read(await SharedPreferences.getInstance());
      return {
        for (final row in cache.places.values)
          if (row['note'] case final String note) row['id'] as String: note,
      };
    } catch (_) {
      return {};
    }
  });

  Future<void> saveNote(String placeId, String note) =>
      _change(placeId, (rows) {
        final row = rows[placeId];
        if (row == null) return false;
        final trimmed = note.trim();
        row['note'] = trimmed.isEmpty ? null : trimmed;
        return true;
      });

  Future<List<Attraction>> load() => _serial(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cache = await _read(prefs);
      await _sync(prefs, cache, refresh: true);
      return cache.places.values.map(_attraction).toList();
    } catch (_) {
      return [];
    }
  });

  Future<_WishlistCache> _read(SharedPreferences prefs) async {
    final raw = prefs.getString(_key);
    if (raw != null) {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      return _WishlistCache(
        _index((data['places'] as List).cast<Map<String, dynamic>>()),
        (data['pending'] as List).cast<String>().toSet(),
        data['imported'] == true,
      );
    }

    final rows = (jsonDecode(prefs.getString(_oldKey) ?? '[]') as List)
        .whereType<Map<String, dynamic>>();
    final places = rows.map(_attraction).toList();
    final oldIds = prefs.getBool(_migrationKey) == true
        ? const <String>[]
        : prefs.getStringList(_legacyKey) ?? const <String>[];
    if (oldIds.isNotEmpty) {
      final history = await RecognitionHistoryStore(userId: userId).load();
      for (final id in oldIds) {
        if (places.any((place) => place.xid == id)) continue;
        final curated = curatedMalaysianAttractions
            .where((place) => place.xid == id)
            .firstOrNull;
        if (curated != null) {
          places.add(curated);
          continue;
        }
        final entry = history.where((item) {
          final result = item.result;
          return id == 'google_${result.placeId}' ||
              id == 'scan_${scanNameKey(result.name)}' ||
              scanLandmarkByName(result.name)?.xid == id;
        }).firstOrNull;
        if (entry != null) {
          final result = entry.result;
          final known = scanLandmarkByName(result.name);
          places.add(
            Attraction(
              xid: id,
              name: result.name,
              latitude: known?.latitude ?? 0,
              longitude: known?.longitude ?? 0,
              category: known?.category ?? 'Landmark',
              description: result.description,
            ),
          );
        } else {
          places.add(
            Attraction(
              xid: id,
              name: 'Saved place',
              latitude: 0,
              longitude: 0,
              category: 'Place',
            ),
          );
        }
      }
    }
    final notes = jsonDecode(prefs.getString(_notesKey) ?? '{}') as Map;
    final cache = _WishlistCache(
      _index(places.map((place) => _row(place, note: notes[place.xid]))),
      {},
      false,
    );
    if (places.isNotEmpty) await _write(prefs, cache);
    return cache;
  }

  Future<List<Attraction>> toggle(Attraction place) => _serial(() async {
    final prefs = await SharedPreferences.getInstance();
    final cache = await _read(prefs);
    if (cache.places.remove(place.xid) == null) {
      cache.places[place.xid] = _row(place);
    }
    await _saveChange(prefs, cache, place.xid);
    return cache.places.values.map(_attraction).toList();
  });

  Future<bool> add(Attraction place) => _change(place.xid, (rows) {
    final name = place.name.trim().toLowerCase();
    if (rows.containsKey(place.xid) ||
        rows.values.any(
          (row) =>
              name.isNotEmpty &&
              (row['name'] as String).trim().toLowerCase() == name,
        )) {
      return false;
    }
    rows[place.xid] = _row(place);
    return true;
  });

  Future<bool> remove(String id) =>
      _change(id, (rows) => rows.remove(id) != null);

  Future<void> setSaved(Attraction place, {required bool saved}) =>
      _change(place.xid, (rows) {
        if (!saved) return rows.remove(place.xid) != null;
        if (rows.containsKey(place.xid)) return false;
        rows[place.xid] = _row(place);
        return true;
      });

  Future<void> updatePlace(Attraction place) => _change(place.xid, (rows) {
    final existing = rows[place.xid];
    if (existing == null) return false;
    rows[place.xid] = _row(place, note: existing['note']);
    return true;
  });

  Future<bool> _change(
    String id,
    bool Function(Map<String, Map<String, dynamic>>) update,
  ) => _serial(() async {
    final prefs = await SharedPreferences.getInstance();
    final cache = await _read(prefs);
    if (!update(cache.places)) return false;
    await _saveChange(prefs, cache, id);
    return true;
  });

  Future<void> _saveChange(
    SharedPreferences prefs,
    _WishlistCache cache,
    String id,
  ) async {
    if (userId != 'guest') cache.pending.add(id);
    await _write(prefs, cache);
    await _sync(prefs, cache);
  }

  Future<void> _sync(
    SharedPreferences prefs,
    _WishlistCache cache, {
    bool refresh = false,
  }) async {
    if (!_cloud.isAuthenticated(userId)) return;
    try {
      if (!cache.imported) {
        final legacy = cache.places.entries
            .where((entry) => !cache.pending.contains(entry.key))
            .map((entry) => entry.value)
            .toList();
        if (legacy.isNotEmpty) {
          await _cloud.save(userId, legacy, ignoreDuplicates: true);
        }
        cache.imported = true;
        await _write(prefs, cache);
      }
      if (cache.pending.isNotEmpty) {
        await _cloud.save(userId, [
          for (final id in cache.pending)
            cache.places[id] ?? {'id': id, 'deleted': true},
        ]);
        cache.pending.clear();
        await _write(prefs, cache);
      }
      if (refresh) {
        final places = _index(await _cloud.load(userId));
        // Keep the order of bookmarks already shown on this device.
        final ordered = {
          for (final id in cache.places.keys)
            if (places.containsKey(id)) id: places.remove(id)!,
          ...places,
        };
        await _write(prefs, _WishlistCache(ordered, {}, true));
        cache.places = ordered;
      }
    } catch (_) {
      // Local data and pending changes remain available until the next sync.
    }
  }

  Future<void> _write(SharedPreferences prefs, _WishlistCache cache) async {
    final saved = await prefs.setString(
      _key,
      jsonEncode({
        'places': cache.places.values.toList(),
        'pending': cache.pending.toList(),
        'imported': cache.imported,
      }),
    );
    if (!saved) throw StateError('Could not save wishlist');
  }

  static Map<String, Map<String, dynamic>> _index(
    Iterable<Map<String, dynamic>> rows,
  ) => {
    for (final row in rows) row['id'] as String: {...row},
  };

  static Attraction _attraction(Map<String, dynamic> data) => Attraction(
    xid: data['id'] as String,
    name: data['name'] as String,
    latitude: (data['latitude'] as num?)?.toDouble() ?? 0,
    longitude: (data['longitude'] as num?)?.toDouble() ?? 0,
    category: data['category'] as String? ?? '',
    description: data['description'] as String?,
  );

  static Map<String, dynamic> _row(Attraction place, {Object? note}) => {
    'id': place.xid,
    'name': place.name,
    'latitude': place.latitude,
    'longitude': place.longitude,
    'category': place.category,
    'description': place.description,
    'note': note is String ? note : null,
  };
}

class _WishlistCache {
  _WishlistCache(this.places, this.pending, this.imported);

  Map<String, Map<String, dynamic>> places;
  final Set<String> pending;
  bool imported;
}

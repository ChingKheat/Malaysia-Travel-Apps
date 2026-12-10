import 'package:smart_travel_planner/core/config/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class PlaceWishlistCloud {
  bool isAuthenticated(String userId);

  Future<List<Map<String, dynamic>>> load(String userId);

  Future<void> save(
    String userId,
    List<Map<String, dynamic>> places, {
    bool ignoreDuplicates = false,
  });
}

class SupabasePlaceWishlistCloud implements PlaceWishlistCloud {
  const SupabasePlaceWishlistCloud();

  static const _timeout = Duration(seconds: 3);

  @override
  bool isAuthenticated(String userId) =>
      SupabaseConfig.client?.auth.currentSession?.user.id == userId;

  SupabaseClient _clientFor(String userId) {
    final client = SupabaseConfig.client;
    if (client == null || client.auth.currentSession?.user.id != userId) {
      throw StateError('Saved places session changed');
    }
    return client;
  }

  @override
  Future<List<Map<String, dynamic>>> load(String userId) async {
    const pageSize = 250;
    final result = <Map<String, dynamic>>[];
    for (var offset = 0; ; offset += pageSize) {
      final rows = await _clientFor(userId)
          .from('saved_places')
          .select('place')
          .eq('user_id', userId)
          .not('place', 'is', null)
          .order('place_id')
          .range(offset, offset + pageSize - 1)
          .timeout(_timeout);
      result.addAll(rows.map((row) => row['place'] as Map<String, dynamic>));
      if (rows.length < pageSize) return result;
    }
  }

  @override
  Future<void> save(
    String userId,
    List<Map<String, dynamic>> places, {
    bool ignoreDuplicates = false,
  }) async {
    await _clientFor(userId)
        .from('saved_places')
        .upsert(
          [
            for (final place in places)
              {
                'user_id': userId,
                'place_id': place['id'],
                // A removed place keeps only its ID so legacy imports cannot
                // restore it on another device.
                'place': place['deleted'] == true ? null : place,
              },
          ],
          onConflict: 'user_id,place_id',
          ignoreDuplicates: ignoreDuplicates,
        )
        .timeout(_timeout);
  }
}

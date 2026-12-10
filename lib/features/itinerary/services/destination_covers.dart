import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/supabase_config.dart';
import '../../profile/services/profile_avatar_service.dart';
import '../models/destination_leg.dart';

enum TripPeriod { upcoming, current, history, drafts }

int calendarDay(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

TripPeriod tripPeriod(DateTime? start, int days, DateTime today) {
  if (start == null) return TripPeriod.upcoming;
  final elapsed = calendarDay(today) - calendarDay(start);
  if (elapsed < 0) return TripPeriod.upcoming;
  return elapsed < days ? TripPeriod.current : TripPeriod.history;
}

class CoverPhoto {
  CoverPhoto(this.row, {this.asset});
  final Map<String, dynamic> row;
  final String? asset;
  String get id => row['destination_id'] as String;
  String get name => row['name'] as String;
  String get path => row['storage_path'] as String;
  String get hash => row['sha256'] as String;
}

class DestinationCovers {
  DestinationCovers({this.cacheRoot});
  final Directory? cacheRoot;
  static final instance = DestinationCovers();
  CoverPhoto? bundled(String id) => _bundled[id];
  static const _catalogKey = 'citylore.cover.catalog.v1';
  static const _regions = {
    'johor': 'johor_bahru',
    'pahang': 'cameron_highlands',
    'sabah': 'kota_kinabalu',
    'sarawak': 'kuching',
    'perak': 'ipoh',
    'negeri_sembilan': 'port_dickson',
    'terengganu': 'redang_island',
    'kedah': 'langkawi',
  };
  static String? regional(String state) => _regions[canonical(state)];
  static String canonical(String text) {
    final key = text
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return const {
          'kl': 'kuala_lumpur',
          'klcc': 'kuala_lumpur',
          'kuala_lumpur_city_centre': 'kuala_lumpur',
          'malacca': 'melaka',
          'melaka_city': 'melaka',
          'bandar_hilir': 'melaka',
          'pulau_pinang': 'penang',
          'george_town': 'penang',
          'georgetown': 'penang',
          'jb': 'johor_bahru',
          'pulau_langkawi': 'langkawi',
          'pulau_redang': 'redang_island',
          'redang': 'redang_island',
          'tioman': 'tioman_island',
          'pulau_tioman': 'tioman_island',
          'pulau_perhentian': 'perhentian_islands',
          'tanah_rata': 'cameron_highlands',
        }[key] ??
        key;
  }

  static DestinationLeg? firstLeg(List<DestinationLeg> legs) => legs.isEmpty
      ? null
      : legs.reduce((a, b) => a.sequence <= b.sequence ? a : b);
  static String primary(String fallback, List<DestinationLeg> legs) =>
      canonical(firstLeg(legs)?.destinationId ?? fallback);

  final catalog = ValueNotifier<Map<String, CoverPhoto>>({});
  Map<String, CoverPhoto> _bundled = {};
  Future<void>? _loading;
  DateTime? _attempt;
  Future<void> load() =>
      _loading ??= _load().whenComplete(() => _loading = null);
  Map<String, CoverPhoto> _parse(List rows, {bool bundled = false}) {
    final result = <String, CoverPhoto>{};
    for (final item in rows.whereType<Map>()) {
      final row = Map<String, dynamic>.from(item);
      if (![
        'destination_id',
        'name',
        'storage_path',
        'sha256',
        'attribution',
        'source_url',
        'license_url',
      ].every((k) => row[k] is String)) {
        continue;
      }
      final id = row['destination_id'] as String;
      if (!RegExp(r'^[a-z0-9_]+$').hasMatch(id) ||
          !RegExp(r'^[a-f0-9]{64}$').hasMatch(row['sha256'])) {
        continue;
      }
      result[id] = CoverPhoto(
        row,
        asset: bundled
            ? 'assets/destination_covers/$id.webp'
            : (_bundled[id]?.hash == row['sha256']
                  ? _bundled[id]?.asset
                  : null),
      );
    }
    return result;
  }

  Future<void> _load() async {
    if (_bundled.isEmpty) {
      _bundled = _parse(
        jsonDecode(
          await rootBundle.loadString('assets/destination_covers/catalog.json'),
        ),
        bundled: true,
      );
      catalog.value = _bundled;
    }
    if (_attempt != null &&
        DateTime.now().difference(_attempt!) < const Duration(minutes: 10)) {
      return;
    }
    _attempt = DateTime.now();
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_catalogKey);
      if (cached != null) {
        catalog.value = {..._bundled, ..._parse(jsonDecode(cached))};
      }
      final stamp = prefs.getInt('$_catalogKey.time') ?? 0;
      if (DateTime.now().millisecondsSinceEpoch - stamp <
          const Duration(hours: 12).inMilliseconds) {
        return;
      }
      final client = SupabaseConfig.client;
      if (client == null) return;
      final rows = await client
          .from('destination_covers')
          .select()
          .timeout(const Duration(seconds: 8));
      catalog.value = {..._bundled, ..._parse(rows)};
      await prefs.setString(_catalogKey, jsonEncode(rows));
      await prefs.setInt(
        '$_catalogKey.time',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (_) {
      /* The bundled and last successful catalogs remain available. */
    }
  }

  final _reads = <String, Future<File?>>{};
  static bool privatePath(String uid, String path) =>
      RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(uid) &&
      path.startsWith('$uid/') &&
      RegExp(
        r'^[a-f0-9]{64}\.(jpg|png|webp)$',
      ).hasMatch(path.substring(uid.length + 1));
  Future<File> _file(String key) async {
    final root = cacheRoot ?? await getApplicationSupportDirectory();
    final file = File('${root.path}/trip_covers/$key');
    await file.parent.create(recursive: true);
    return file;
  }

  Future<File?> imageFile(
    String bucket,
    String path,
    String hash, {
    String? uid,
  }) {
    final private = bucket == 'trip-covers';
    if (private && (uid == null || !privatePath(uid, path))) {
      return Future.value(null);
    }
    if (!private &&
        (bucket != 'destination-covers' ||
            !RegExp(r'^malaysia/[a-z0-9_-]+[.]webp$').hasMatch(path))) {
      return Future.value(null);
    }
    if (!RegExp(r'^[a-f0-9]{64}$').hasMatch(hash)) return Future.value(null);
    final key = private ? 'private/$path' : 'library/$hash.webp';
    return _reads.putIfAbsent(
      key,
      () => _download(key, bucket, path, hash, uid).whenComplete(() {
        _reads.remove(key);
      }),
    );
  }

  Future<File?> _download(
    String key,
    String bucket,
    String path,
    String hash,
    String? uid,
  ) async {
    try {
      final file = await _file(key);
      if (await file.exists()) return file;
      final client = SupabaseConfig.client;
      if (client == null ||
          (uid != null && client.auth.currentUser?.id != uid)) {
        return null;
      }
      final bytes = await client.storage
          .from(bucket)
          .download(path)
          .timeout(const Duration(seconds: 12));
      if (sha256.convert(bytes).toString() != hash) return null;
      final tmp = File('${file.path}.part');
      await tmp.writeAsBytes(bytes, flush: true);
      return await tmp.rename(file.path);
    } catch (_) {
      return null;
    }
  }

  Future<String> stage(String uid, Uint8List bytes) async {
    final format = ProfileAvatarService.format(bytes);
    if (format == null) throw const FormatException('Image format or size');
    final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    try {
      final descriptor = await ui.ImageDescriptor.encoded(buffer);
      try {
        if (descriptor.width > 8192 ||
            descriptor.height > 8192 ||
            descriptor.width * descriptor.height > 24000000) {
          throw const FormatException('Image dimensions');
        }
        final codec = await descriptor.instantiateCodec(
          targetWidth: 64,
          targetHeight: 64,
        );
        try {
          (await codec.getNextFrame()).image.dispose();
        } finally {
          codec.dispose();
        }
      } finally {
        descriptor.dispose();
      }
    } finally {
      buffer.dispose();
    }
    final path = '$uid/${sha256.convert(bytes)}.${format.$1}';
    if (!privatePath(uid, path)) throw const FormatException('Owner');
    final file = await _file('private/$path');
    if (!await file.exists()) await file.writeAsBytes(bytes, flush: true);
    return path;
  }

  Future<void> upload(String uid, String path) async {
    if (!privatePath(uid, path)) throw const FormatException('Owner');
    final client = SupabaseConfig.client;
    if (client == null || client.auth.currentUser?.id != uid) {
      throw StateError('Session unavailable');
    }
    final file = await _file('private/$path');
    final bytes = await file.readAsBytes();
    final format = ProfileAvatarService.format(bytes);
    if (format == null ||
        path != '$uid/${sha256.convert(bytes)}.${format.$1}') {
      throw const FormatException('Invalid photo');
    }
    try {
      final bucket = client.storage.from('trip-covers');
      if (await bucket.exists(path).timeout(const Duration(seconds: 10))) {
        return;
      }
      await bucket
          .uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(contentType: format.$2),
          )
          .timeout(const Duration(seconds: 15));
    } on StorageException catch (e) {
      if (e.statusCode != '409' && e.error != 'Duplicate') rethrow;
    }
  }
}

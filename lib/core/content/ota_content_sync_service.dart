import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import '../database/app_database.dart';
import 'seed_asset_loader.dart';

class OtaSyncState extends Equatable {
  final bool isSyncing;
  final int updatedPacksCount;
  final int totalPacksCount;
  final DateTime? lastSyncedAt;
  final String? lastError;

  const OtaSyncState({
    this.isSyncing = false,
    this.updatedPacksCount = 0,
    this.totalPacksCount = 0,
    this.lastSyncedAt,
    this.lastError,
  });

  OtaSyncState copyWith({
    bool? isSyncing,
    int? updatedPacksCount,
    int? totalPacksCount,
    DateTime? lastSyncedAt,
    String? lastError,
  }) {
    return OtaSyncState(
      isSyncing: isSyncing ?? this.isSyncing,
      updatedPacksCount: updatedPacksCount ?? this.updatedPacksCount,
      totalPacksCount: totalPacksCount ?? this.totalPacksCount,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastError: lastError,
    );
  }

  @override
  List<Object?> get props => [
        isSyncing,
        updatedPacksCount,
        totalPacksCount,
        lastSyncedAt,
        lastError,
      ];
}

/// Downloads fresh JSON content packs OTA from GitHub Raw and applies them
/// into Drift cache without losing user study progress.
class OtaContentSyncService extends ValueNotifier<OtaSyncState> {
  static const String defaultRawBaseUrl =
      'https://raw.githubusercontent.com/badmuchi/nexus-kids-english/main/';

  final AppDatabase _db;
  final Dio _dio;
  final String _baseUrl;

  OtaContentSyncService({
    required AppDatabase database,
    Dio? dio,
    String baseUrl = defaultRawBaseUrl,
  })  : _db = database,
        _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 4),
                receiveTimeout: const Duration(seconds: 6),
              ),
            ),
        _baseUrl = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/',
        super(const OtaSyncState());

  Future<int> syncNow() async {
    if (value.isSyncing) return 0;
    value = value.copyWith(isSyncing: true, lastError: null);

    try {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final manifestResp = await _dio.get<dynamic>(
        '${_baseUrl}assets/seed/content_manifest.json?t=$ts',
      );
      final manifestMap = _decodeJsonMap(manifestResp.data);
      final rawPacks = (manifestMap['packs'] as List?) ?? const [];

      final existingCached = await _db.getAllCachedContentPacks();
      final cachedByPath = {
        for (final row in existingCached) row.assetPath: row.contentHash,
      };

      var updated = 0;
      for (final rawItem in rawPacks) {
        if (rawItem is! Map<String, dynamic>) continue;
        final assetPath = rawItem['assetPath'] as String? ?? '';
        final remoteHash = rawItem['hash'] as String? ?? '';
        final kind = rawItem['kind'] as String? ?? 'json';
        if (assetPath.isEmpty || remoteHash.isEmpty) continue;
        if (cachedByPath[assetPath] == remoteHash) continue;

        final packResp = await _dio.get<dynamic>(
          '$_baseUrl$assetPath?t=$ts',
          options: Options(responseType: ResponseType.plain),
        );
        final payload = packResp.data is String
            ? packResp.data as String
            : jsonEncode(packResp.data);

        // Verify valid JSON before caching
        jsonDecode(payload);

        await _db.upsertCachedContentPack(
          assetPath: assetPath,
          contentHash: remoteHash,
          jsonPayload: payload,
        );
        SeedAssetLoader.instance.setMemoryOverride(assetPath, payload);
        if (kind == 'table') {
          await _db.syncTableSeedFromJson(assetPath, payload);
        }
        updated++;
      }

      value = OtaSyncState(
        isSyncing: false,
        updatedPacksCount: updated,
        totalPacksCount: rawPacks.length,
        lastSyncedAt: DateTime.now(),
      );
      return updated;
    } catch (e) {
      value = value.copyWith(
        isSyncing: false,
        lastSyncedAt: DateTime.now(),
        lastError: e.toString(),
      );
      return 0;
    }
  }

  Map<String, dynamic> _decodeJsonMap(dynamic raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is String) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    }
    throw const FormatException('Invalid content manifest JSON');
  }
}

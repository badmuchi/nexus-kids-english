import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'web_reload.dart';

class WebUpdateState extends Equatable {
  final String currentSha;
  final String? latestSha;
  final bool isChecking;
  final bool updateAvailable;
  final DateTime? lastCheckedAt;

  const WebUpdateState({
    required this.currentSha,
    this.latestSha,
    this.isChecking = false,
    this.updateAvailable = false,
    this.lastCheckedAt,
  });

  WebUpdateState copyWith({
    String? currentSha,
    String? latestSha,
    bool? isChecking,
    bool? updateAvailable,
    DateTime? lastCheckedAt,
  }) {
    return WebUpdateState(
      currentSha: currentSha ?? this.currentSha,
      latestSha: latestSha ?? this.latestSha,
      isChecking: isChecking ?? this.isChecking,
      updateAvailable: updateAvailable ?? this.updateAvailable,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
    );
  }

  @override
  List<Object?> get props => [
        currentSha,
        latestSha,
        isChecking,
        updateAvailable,
        lastCheckedAt,
      ];
}

/// Checks `build_meta.json` on Flutter Web to detect fresh GitHub Pages deploys.
class WebUpdateChecker extends ValueNotifier<WebUpdateState> {
  static const String buildSha = String.fromEnvironment(
    'APP_BUILD_SHA',
    defaultValue: 'local',
  );

  static final WebUpdateChecker instance = WebUpdateChecker._internal();

  final Dio _dio;
  final bool _isWebOverride;

  WebUpdateChecker._internal({
    Dio? dio,
    bool? isWebOverride,
  })  : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 4),
                receiveTimeout: const Duration(seconds: 4),
              ),
            ),
        _isWebOverride = isWebOverride ?? kIsWeb,
        super(const WebUpdateState(currentSha: buildSha));

  @visibleForTesting
  factory WebUpdateChecker.forTest({
    required Dio dio,
    required String currentSha,
    bool isWeb = true,
  }) {
    final checker = WebUpdateChecker._internal(dio: dio, isWebOverride: isWeb);
    checker.value = WebUpdateState(currentSha: currentSha);
    return checker;
  }

  Future<bool> checkForUpdates() async {
    if (!_isWebOverride) {
      return false;
    }
    value = value.copyWith(isChecking: true);
    try {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final response = await _dio.get<dynamic>('build_meta.json?t=$ts');
      final raw = response.data;
      Map<String, dynamic>? jsonMap;
      if (raw is Map<String, dynamic>) {
        jsonMap = raw;
      } else if (raw is String && raw.trim().isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          jsonMap = decoded;
        }
      }
      final remoteSha = (jsonMap?['sha'] as String?)?.trim() ?? '';
      final hasUpdate = remoteSha.isNotEmpty &&
          value.currentSha != 'local' &&
          remoteSha != value.currentSha;
      value = value.copyWith(
        isChecking: false,
        latestSha: remoteSha.isEmpty ? null : remoteSha,
        updateAvailable: hasUpdate,
        lastCheckedAt: DateTime.now(),
      );
      return hasUpdate;
    } catch (_) {
      value = value.copyWith(
        isChecking: false,
        lastCheckedAt: DateTime.now(),
      );
      return false;
    }
  }

  void applyUpdateNow() {
    triggerWebForceReload();
  }
}

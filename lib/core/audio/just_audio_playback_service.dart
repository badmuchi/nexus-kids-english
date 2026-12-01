import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import '../logging/app_logger.dart';

class JustAudioPlaybackService {
  final AudioPlayer _player;
  final AppLogger _logger;

  JustAudioPlaybackService({
    AudioPlayer? player,
    required AppLogger logger,
  })  : _player = player ?? AudioPlayer(),
        _logger = logger;

  Stream<bool> get isPlayingStream => _player.playingStream;
  Stream<ProcessingState> get processingStateStream => _player.processingStateStream;
  Stream<Duration> get positionStream => _player.positionStream;
  Stream<Duration?> get durationStream => _player.durationStream;
  Duration get currentPosition => _player.position;
  Duration? get totalDuration => _player.duration;

  Future<bool> playUrl(String url) async {
    try {
      await _player.setUrl(url);
      await _player.play();
      return true;
    } on Object catch (e, st) {
      _logger.error('Audio', 'Error playing URL: $url', e, st);
      return false;
    }
  }

  /// Plays a locally recorded audio file on native platforms or blob/http URL on Web.
  Future<bool> playLocalFile(String filePath) async {
    final clean = filePath.trim();
    if (clean.isEmpty) return false;
    if (kIsWeb ||
        clean.startsWith('blob:') ||
        clean.startsWith('http://') ||
        clean.startsWith('https://')) {
      return playUrl(clean);
    }
    try {
      await _player.setFilePath(clean);
      await _player.play();
      return true;
    } on Object catch (e, st) {
      _logger.error('Audio', 'Error playing recorded file: $clean', e, st);
      return false;
    }
  }

  Future<bool> playAsset(String assetPath) async {
    final clean = assetPath.trim();
    if (clean.isEmpty) return false;

    if (kIsWeb) {
      try {
        final webAssetUrl = Uri.base.resolve('assets/$clean').toString();
        await _player.setUrl(webAssetUrl);
        await _player.play();
        return true;
      } on Object catch (e, st) {
        _logger.warning('Audio', 'Web asset URL failed for $clean, trying setAsset', e, st);
      }
    }

    try {
      await _player.setAsset(clean);
      await _player.play();
      return true;
    } on Object catch (e, st) {
      _logger.warning('Audio', 'setAsset failed for $clean, trying base64 fallback', e, st);
      try {
        final byteData = await rootBundle.load(clean);
        final bytes = byteData.buffer.asUint8List();
        final base64Audio = base64Encode(bytes);
        final dataUri = 'data:audio/mpeg;base64,$base64Audio';
        await _player.setUrl(dataUri);
        await _player.play();
        return true;
      } catch (_) {}
      return false;
    }
  }

  Future<void> seek(Duration position) async {
    try {
      final maxDur = _player.duration ?? Duration.zero;
      final clamped = position < Duration.zero
          ? Duration.zero
          : (maxDur > Duration.zero && position > maxDur ? maxDur : position);
      await _player.seek(clamped);
    } on Object catch (e, st) {
      _logger.warning('Audio', 'Error seeking audio', e, st);
    }
  }

  Future<void> resume() async {
    try {
      await _player.play();
    } on Object catch (e, st) {
      _logger.warning('Audio', 'Error resuming audio', e, st);
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } on Object catch (e, st) {
      _logger.warning('Audio', 'Error stopping audio', e, st);
    }
  }

  Future<void> pause() async {
    try {
      await _player.pause();
    } on Object catch (e, st) {
      _logger.warning('Audio', 'Error pausing audio', e, st);
    }
  }

  Future<void> setSpeed(double speed) async {
    try {
      await _player.setSpeed(speed);
    } on Object catch (e, st) {
      _logger.warning('Audio', 'Error setting speed', e, st);
    }
  }

  Future<void> dispose() async {
    await _player.dispose();
  }
}

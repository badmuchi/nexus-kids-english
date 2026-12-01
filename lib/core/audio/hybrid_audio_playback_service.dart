import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import '../logging/app_logger.dart';
import 'audio_playback_service.dart';
import 'just_audio_playback_service.dart';
import 'tts_speech_service.dart';

class HybridAudioPlaybackService implements AudioPlaybackService {
  final JustAudioPlaybackService _primaryAudioService;
  final TtsSpeechService _ttsService;
  final AppLogger _logger;

  final _playingController = StreamController<bool>.broadcast();
  final ValueNotifier<String?> activeTitleNotifier = ValueNotifier<String?>(null);
  final ValueNotifier<bool> hasActiveAudioNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<double> speedNotifier = ValueNotifier<double>(1.0);

  bool _isPlaying = false;
  bool _usingPrimaryPlayer = false;
  String _currentAccent = 'en-US';
  double _playbackSpeed = 1.0;
  Set<String>? _bundledAssets;

  HybridAudioPlaybackService({
    required JustAudioPlaybackService primaryAudioService,
    required TtsSpeechService ttsService,
    required AppLogger logger,
  })  : _primaryAudioService = primaryAudioService,
        _ttsService = ttsService,
        _logger = logger {
    _primaryAudioService.isPlayingStream.listen((playing) {
      if (_usingPrimaryPlayer) {
        _setPlaying(playing);
      }
    });
    _primaryAudioService.processingStateStream.listen((processingState) {
      if (_usingPrimaryPlayer && processingState == ProcessingState.completed) {
        _setPlaying(false);
      }
    });
    unawaited(_loadAssetManifest());
  }

  Future<void> _loadAssetManifest() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _bundledAssets = manifest.listAssets().toSet();
    } catch (_) {
      _bundledAssets = <String>{};
    }
  }

  static String computeNeuralKey(String text, String language) {
    final normalized = text.trim().replaceAll(RegExp(r'\s+'), ' ');
    final bytes = utf8.encode('${language.toLowerCase()}|$normalized');
    int hash = 0x811c9dc5;
    for (final b in bytes) {
      hash ^= b;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    final langTag = language.toLowerCase().contains('gb') || language.toLowerCase().contains('uk')
        ? 'uk'
        : 'us';
    return '${langTag}_${hash.toRadixString(16).padLeft(8, '0')}';
  }

  void _setPlaying(bool val) {
    if (_isPlaying != val) {
      _isPlaying = val;
      _playingController.add(val);
    }
  }

  void handleTtsComplete() {
    if (!_usingPrimaryPlayer) {
      _setPlaying(false);
    }
  }

  void handleTtsError(String msg) {
    if (!_usingPrimaryPlayer) {
      _setPlaying(false);
    }
    _logger.warning('Audio', 'TTS playback error: $msg');
  }

  @override
  Stream<bool> get isPlayingStream => _playingController.stream;
  bool get isPlaying => _isPlaying;
  bool get supportsSeek => _usingPrimaryPlayer;
  Stream<Duration> get positionStream => _primaryAudioService.positionStream;
  Stream<Duration?> get durationStream => _primaryAudioService.durationStream;

  Future<void> seek(Duration position) async {
    if (_usingPrimaryPlayer) {
      await _primaryAudioService.seek(position);
    }
  }

  Future<void> seekRelative(Duration offset) async {
    if (_usingPrimaryPlayer) {
      await _primaryAudioService.seek(_primaryAudioService.currentPosition + offset);
    }
  }

  Future<void> togglePlayPause() async {
    if (!_usingPrimaryPlayer) {
      await stop();
      return;
    }
    if (_isPlaying) {
      await _primaryAudioService.pause();
    } else {
      await _primaryAudioService.resume();
    }
  }

  @override
  Future<void> playAudio(String source, {bool isAsset = false, String? fallbackText}) async {
    await stop();
    _setPlaying(true);
    _usingPrimaryPlayer = true;
    activeTitleNotifier.value = fallbackText ?? source.split('/').last;
    hasActiveAudioNotifier.value = true;

    bool success = false;
    try {
      if (isAsset) {
        success = await _primaryAudioService.playAsset(source);
      } else {
        success = await _primaryAudioService.playUrl(source);
      }
    } catch (e, st) {
      _logger.warning('Audio', 'Failed to play $source, will try fallback', e, st);
    }

    if (!success && fallbackText != null && fallbackText.isNotEmpty) {
      _logger.info('Audio', 'Asset playback fallback to speech: $fallbackText');
      await speakText(fallbackText);
    }
  }

  /// Plays a user-recorded voice file path (native) or blob URL (Web).
  Future<bool> playRecordedAudio(String pathOrUrl, {String title = 'Твоя запись голоса'}) async {
    await stop();
    _usingPrimaryPlayer = true;
    _setPlaying(true);
    activeTitleNotifier.value = title;
    hasActiveAudioNotifier.value = true;

    await _primaryAudioService.setSpeed(_playbackSpeed);
    final success = await _primaryAudioService.playLocalFile(pathOrUrl);
    if (!success) {
      _usingPrimaryPlayer = false;
      _setPlaying(false);
      hasActiveAudioNotifier.value = false;
      activeTitleNotifier.value = null;
    }
    return success;
  }

  @override
  Future<void> speakText(String text, {String? language, double? rate}) async {
    await stop();
    _setPlaying(true);
    final lang = language ?? _currentAccent;
    final speed = rate ?? _playbackSpeed;

    if (_bundledAssets == null) {
      await _loadAssetManifest();
    }

    final neuralPath = 'assets/audio/neural/${computeNeuralKey(text, lang)}.mp3';
    if (_bundledAssets != null && _bundledAssets!.contains(neuralPath)) {
      _usingPrimaryPlayer = true;
      activeTitleNotifier.value = text.trim();
      hasActiveAudioNotifier.value = true;
      await _primaryAudioService.setSpeed(speed);
      final ok = await _primaryAudioService.playAsset(neuralPath);
      if (ok) return;
    }

    _usingPrimaryPlayer = false;
    activeTitleNotifier.value = text.trim();
    hasActiveAudioNotifier.value = text.trim().split(' ').length >= 4;
    await _ttsService.speak(text, language: lang, rate: speed);
  }

  @override
  Future<void> stop() async {
    await _primaryAudioService.stop();
    await _ttsService.stop();
    _usingPrimaryPlayer = false;
    _setPlaying(false);
    hasActiveAudioNotifier.value = false;
    activeTitleNotifier.value = null;
  }

  @override
  Future<void> pause() async {
    await _primaryAudioService.pause();
    await _ttsService.stop();
    _setPlaying(false);
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    _playbackSpeed = speed;
    speedNotifier.value = speed;
    await _primaryAudioService.setSpeed(speed);
    await _ttsService.setSpeechRate(speed);
  }

  @override
  Future<void> setVoiceAccent(String languageCode) async {
    _currentAccent = languageCode;
    await _ttsService.setLanguage(languageCode);
  }

  Future<void> playVictorySound() async {
    try {
      await speakText('Awesome! Victory! You are a champion!', rate: 1.05);
    } catch (_) {}
  }

  Future<void> playBadgeEarnedSound() async {
    try {
      await speakText('Badge unlocked! Incredible work!', rate: 1.05);
    } catch (_) {}
  }

  @override
  Future<void> dispose() async {
    await stop();
    await _primaryAudioService.dispose();
    await _ttsService.dispose();
    activeTitleNotifier.dispose();
    hasActiveAudioNotifier.dispose();
    speedNotifier.dispose();
    await _playingController.close();
  }
}

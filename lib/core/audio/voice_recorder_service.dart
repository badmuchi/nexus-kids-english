import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'hybrid_audio_playback_service.dart';

enum VoiceRecorderStatus {
  idle,
  recording,
  recorded,
  playing,
}

abstract class VoiceRecorderService {
  VoiceRecorderStatus get status;
  Stream<VoiceRecorderStatus> get statusStream;
  Stream<double> get amplitudeStream;
  Duration get recordedDuration;
  String? get lastRecordedPath;
  String? get errorMessage;

  Future<bool> startRecording();
  Future<String?> stopRecording();
  Future<void> playRecording();
  Future<void> stopPlayback();
  Future<void> reset();
}

/// Real cross-platform microphone recorder (Web / macOS / iOS) backed by `record`.
class KidVoiceRecorderService implements VoiceRecorderService {
  final HybridAudioPlaybackService _audioService;
  final AudioRecorder _audioRecorder;
  final Future<String> Function(String extension)? _pathBuilder;
  final bool _isWebOverride;

  final _statusController = StreamController<VoiceRecorderStatus>.broadcast();
  final _amplitudeController = StreamController<double>.broadcast();

  VoiceRecorderStatus _status = VoiceRecorderStatus.idle;
  Timer? _recordTimer;
  StreamSubscription<Amplitude>? _amplitudeSub;
  StreamSubscription<bool>? _playbackSub;

  int _secondsRecorded = 0;
  String? _lastRecordedPath;
  String? _errorMessage;
  bool _disposed = false;

  KidVoiceRecorderService({
    required HybridAudioPlaybackService audioService,
    AudioRecorder? audioRecorder,
    Future<String> Function(String extension)? pathBuilder,
    bool? isWebOverride,
  })  : _audioService = audioService,
        _audioRecorder = audioRecorder ?? AudioRecorder(),
        _pathBuilder = pathBuilder,
        _isWebOverride = isWebOverride ?? kIsWeb;

  @override
  VoiceRecorderStatus get status => _status;

  @override
  Stream<VoiceRecorderStatus> get statusStream => _statusController.stream;

  @override
  Stream<double> get amplitudeStream => _amplitudeController.stream;

  @override
  Duration get recordedDuration => Duration(seconds: _secondsRecorded);

  @override
  String? get lastRecordedPath => _lastRecordedPath;

  @override
  String? get errorMessage => _errorMessage;

  void _setStatus(VoiceRecorderStatus newStatus) {
    if (_disposed) return;
    _status = newStatus;
    _statusController.add(newStatus);
  }

  Future<AudioEncoder> _resolveEncoder() async {
    if (!_isWebOverride) {
      return AudioEncoder.aacLc;
    }
    for (final candidate in const [
      AudioEncoder.opus,
      AudioEncoder.aacLc,
      AudioEncoder.wav,
    ]) {
      try {
        if (await _audioRecorder.isEncoderSupported(candidate)) {
          return candidate;
        }
      } catch (_) {}
    }
    return AudioEncoder.opus;
  }

  Future<String> _resolveTargetPath(AudioEncoder encoder) async {
    if (_isWebOverride) {
      return '';
    }
    final ext = encoder == AudioEncoder.wav ? 'wav' : 'm4a';
    if (_pathBuilder != null) {
      return _pathBuilder(ext);
    }
    final tempDir = await getTemporaryDirectory();
    return '${tempDir.path}/sparky_voice_${DateTime.now().millisecondsSinceEpoch}.$ext';
  }

  double _normalizeDb(double dbfs) {
    if (dbfs.isNaN || dbfs.isInfinite) return 0.05;
    return ((dbfs + 50.0) / 50.0).clamp(0.05, 1.0);
  }

  @override
  Future<bool> startRecording() async {
    _errorMessage = null;
    await _playbackSub?.cancel();
    _playbackSub = null;
    await _audioService.stop();

    try {
      final granted = await _audioRecorder.hasPermission();
      if (!granted) {
        _errorMessage = 'Нет доступа к микрофону. Разреши доступ в настройках браузера или системы.';
        _setStatus(VoiceRecorderStatus.idle);
        return false;
      }

      final encoder = await _resolveEncoder();
      final targetPath = await _resolveTargetPath(encoder);
      final config = RecordConfig(
        encoder: encoder,
        bitRate: 128000,
        sampleRate: 44100,
        numChannels: 1,
        echoCancel: true,
        noiseSuppress: true,
      );

      await _audioRecorder.start(config, path: targetPath);
    } catch (e) {
      _errorMessage = 'Не удалось запустить запись с микрофона: $e';
      _setStatus(VoiceRecorderStatus.idle);
      return false;
    }

    _recordTimer?.cancel();
    _secondsRecorded = 0;
    _lastRecordedPath = null;
    _setStatus(VoiceRecorderStatus.recording);

    await _amplitudeSub?.cancel();
    _amplitudeSub = _audioRecorder
        .onAmplitudeChanged(const Duration(milliseconds: 120))
        .listen((amp) {
      if (!_disposed && _status == VoiceRecorderStatus.recording) {
        _amplitudeController.add(_normalizeDb(amp.current));
      }
    });

    _recordTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_disposed) {
        timer.cancel();
        return;
      }
      _secondsRecorded++;
      _statusController.add(_status);
      if (_secondsRecorded >= 120) {
        unawaited(stopRecording());
      }
    });

    return true;
  }

  @override
  Future<String?> stopRecording() async {
    _recordTimer?.cancel();
    _recordTimer = null;
    await _amplitudeSub?.cancel();
    _amplitudeSub = null;

    if (!_disposed) {
      _amplitudeController.add(0.0);
    }

    String? recordedPath;
    try {
      recordedPath = await _audioRecorder.stop();
    } catch (e) {
      _errorMessage = 'Ошибка сохранения записи: $e';
    }

    if (recordedPath != null && recordedPath.isNotEmpty) {
      _lastRecordedPath = recordedPath;
      _setStatus(VoiceRecorderStatus.recorded);
      return recordedPath;
    }

    _setStatus(VoiceRecorderStatus.idle);
    return null;
  }

  @override
  Future<void> playRecording() async {
    final path = _lastRecordedPath;
    if (path == null || path.isEmpty) return;
    if (_status != VoiceRecorderStatus.recorded && _status != VoiceRecorderStatus.idle) {
      return;
    }

    await _playbackSub?.cancel();
    _setStatus(VoiceRecorderStatus.playing);

    final completer = Completer<void>();
    _playbackSub = _audioService.isPlayingStream.listen((playing) {
      if (!playing && !completer.isCompleted) {
        completer.complete();
      }
    });

    final started = await _audioService.playRecordedAudio(path);
    if (!started) {
      await _playbackSub?.cancel();
      _playbackSub = null;
      _setStatus(VoiceRecorderStatus.recorded);
      return;
    }

    // Safety timeout in case playback stream doesn't emit false on mock/edge cases
    await completer.future.timeout(
      Duration(seconds: (_secondsRecorded + 3).clamp(4, 130)),
      onTimeout: () {},
    );
    await _playbackSub?.cancel();
    _playbackSub = null;
    if (!_disposed && _status == VoiceRecorderStatus.playing) {
      _setStatus(VoiceRecorderStatus.recorded);
    }
  }

  @override
  Future<void> stopPlayback() async {
    await _playbackSub?.cancel();
    _playbackSub = null;
    await _audioService.stop();
    _setStatus(
      _lastRecordedPath != null ? VoiceRecorderStatus.recorded : VoiceRecorderStatus.idle,
    );
  }

  @override
  Future<void> reset() async {
    _recordTimer?.cancel();
    _recordTimer = null;
    await _amplitudeSub?.cancel();
    _amplitudeSub = null;
    await _playbackSub?.cancel();
    _playbackSub = null;

    try {
      if (await _audioRecorder.isRecording()) {
        await _audioRecorder.stop();
      }
    } catch (_) {}

    _secondsRecorded = 0;
    _lastRecordedPath = null;
    _errorMessage = null;
    await _audioService.stop();
    _setStatus(VoiceRecorderStatus.idle);
  }

  void dispose() {
    _disposed = true;
    _recordTimer?.cancel();
    unawaited(_amplitudeSub?.cancel() ?? Future<void>.value());
    unawaited(_playbackSub?.cancel() ?? Future<void>.value());
    unawaited(_audioRecorder.dispose());
    unawaited(_statusController.close());
    unawaited(_amplitudeController.close());
  }
}

import 'dart:async';
import 'package:english_for_children/core/audio/hybrid_audio_playback_service.dart';
import 'package:english_for_children/core/audio/voice_recorder_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';

class MockHybridAudioPlaybackService extends Mock
    implements HybridAudioPlaybackService {}

class MockAudioRecorder extends Mock implements AudioRecorder {}

void main() {
  late MockHybridAudioPlaybackService mockAudioService;
  late MockAudioRecorder mockAudioRecorder;
  late StreamController<bool> playingStreamCtrl;
  late StreamController<Amplitude> amplitudeCtrl;
  late KidVoiceRecorderService recorder;

  setUpAll(() {
    registerFallbackValue(const RecordConfig());
    registerFallbackValue(AudioEncoder.opus);
    registerFallbackValue(Duration.zero);
  });

  setUp(() {
    mockAudioService = MockHybridAudioPlaybackService();
    mockAudioRecorder = MockAudioRecorder();
    playingStreamCtrl = StreamController<bool>.broadcast();
    amplitudeCtrl = StreamController<Amplitude>.broadcast();

    when(() => mockAudioService.isPlayingStream)
        .thenAnswer((_) => playingStreamCtrl.stream);
    when(() => mockAudioService.stop()).thenAnswer((_) async {});
    when(
      () => mockAudioService.playRecordedAudio(
        any(),
        title: any(named: 'title'),
      ),
    ).thenAnswer((_) async => true);

    when(() => mockAudioRecorder.hasPermission()).thenAnswer((_) async => true);
    when(() => mockAudioRecorder.isEncoderSupported(any()))
        .thenAnswer((_) async => true);
    when(
      () => mockAudioRecorder.start(any(), path: any(named: 'path')),
    ).thenAnswer((_) async {});
    when(() => mockAudioRecorder.stop())
        .thenAnswer((_) async => '/tmp/sparky_voice_test.m4a');
    when(() => mockAudioRecorder.isRecording()).thenAnswer((_) async => false);
    when(() => mockAudioRecorder.onAmplitudeChanged(any()))
        .thenAnswer((_) => amplitudeCtrl.stream);
    when(() => mockAudioRecorder.dispose()).thenAnswer((_) async {});

    recorder = KidVoiceRecorderService(
      audioService: mockAudioService,
      audioRecorder: mockAudioRecorder,
      pathBuilder: (ext) async => '/tmp/sparky_voice_test.$ext',
      isWebOverride: false,
    );
  });

  tearDown(() async {
    recorder.dispose();
    await playingStreamCtrl.close();
    await amplitudeCtrl.close();
  });

  group('KidVoiceRecorderService Tests', () {
    test('initial state is idle with zero duration', () {
      expect(recorder.status, VoiceRecorderStatus.idle);
      expect(recorder.recordedDuration, Duration.zero);
      expect(recorder.lastRecordedPath, isNull);
    });

    test('returns false and error message when microphone permission is denied', () async {
      when(() => mockAudioRecorder.hasPermission()).thenAnswer((_) async => false);

      final started = await recorder.startRecording();

      expect(started, isFalse);
      expect(recorder.status, VoiceRecorderStatus.idle);
      expect(recorder.errorMessage, isNotNull);
      verifyNever(() => mockAudioRecorder.start(any(), path: any(named: 'path')));
    });

    test('startRecording & stopRecording record real native file and emit amplitude', () async {
      final emitted = <VoiceRecorderStatus>[];
      final amps = <double>[];
      final sub = recorder.statusStream.listen(emitted.add);
      final ampSub = recorder.amplitudeStream.listen(amps.add);

      final started = await recorder.startRecording();
      expect(started, isTrue);
      expect(recorder.status, VoiceRecorderStatus.recording);

      amplitudeCtrl.add(Amplitude(current: -10.0, max: 0.0));
      await pumpEventQueue();
      expect(amps, contains(closeTo(0.8, 0.01)));

      final path = await recorder.stopRecording();
      expect(path, '/tmp/sparky_voice_test.m4a');
      expect(recorder.lastRecordedPath, '/tmp/sparky_voice_test.m4a');
      expect(recorder.status, VoiceRecorderStatus.recorded);

      await pumpEventQueue();
      expect(
        emitted,
        containsAllInOrder([
          VoiceRecorderStatus.recording,
          VoiceRecorderStatus.recorded,
        ]),
      );

      await sub.cancel();
      await ampSub.cancel();
    });

    test('web mode selects supported web encoder and plays back blob url', () async {
      final webRecorder = KidVoiceRecorderService(
        audioService: mockAudioService,
        audioRecorder: mockAudioRecorder,
        isWebOverride: true,
      );
      when(() => mockAudioRecorder.stop())
          .thenAnswer((_) async => 'blob:http://localhost/audio-123');

      final started = await webRecorder.startRecording();
      expect(started, isTrue);
      verify(
        () => mockAudioRecorder.start(
          any(that: isA<RecordConfig>().having((c) => c.encoder, 'encoder', AudioEncoder.opus)),
          path: '',
        ),
      ).called(1);

      final blobUrl = await webRecorder.stopRecording();
      expect(blobUrl, 'blob:http://localhost/audio-123');

      final playFuture = webRecorder.playRecording();
      await pumpEventQueue();
      expect(webRecorder.status, VoiceRecorderStatus.playing);
      playingStreamCtrl.add(false);
      await playFuture;

      verify(
        () => mockAudioService.playRecordedAudio('blob:http://localhost/audio-123'),
      ).called(1);
      expect(webRecorder.status, VoiceRecorderStatus.recorded);
      webRecorder.dispose();
    });

    test('stopPlayback calls audioService.stop and preserves recorded status', () async {
      await recorder.startRecording();
      await recorder.stopRecording();

      await recorder.stopPlayback();

      verify(() => mockAudioService.stop()).called(2); // once on start, once on stopPlayback
      expect(recorder.status, VoiceRecorderStatus.recorded);
    });

    test('reset returns status to idle and clears recorded path and duration', () async {
      await recorder.startRecording();
      await recorder.stopRecording();

      await recorder.reset();

      expect(recorder.status, VoiceRecorderStatus.idle);
      expect(recorder.recordedDuration, Duration.zero);
      expect(recorder.lastRecordedPath, isNull);
    });
  });
}

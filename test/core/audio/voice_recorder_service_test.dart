import 'package:english_for_children/core/audio/hybrid_audio_playback_service.dart';
import 'package:english_for_children/core/audio/voice_recorder_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHybridAudioPlaybackService extends Mock
    implements HybridAudioPlaybackService {}

void main() {
  late MockHybridAudioPlaybackService mockAudioService;
  late KidVoiceRecorderService recorder;

  setUp(() {
    mockAudioService = MockHybridAudioPlaybackService();
    when(
      () => mockAudioService.speakText(
        any(),
        language: any(named: 'language'),
        rate: any(named: 'rate'),
      ),
    ).thenAnswer((_) async {});
    when(() => mockAudioService.stop()).thenAnswer((_) async {});

    recorder = KidVoiceRecorderService(audioService: mockAudioService);
  });

  tearDown(() {
    recorder.dispose();
  });

  group('KidVoiceRecorderService Tests', () {
    test('initial state is idle with zero duration', () {
      expect(recorder.status, VoiceRecorderStatus.idle);
      expect(recorder.recordedDuration, Duration.zero);
    });

    test('startRecording transitions to recording and stopRecording transitions to recorded', () async {
      final emitted = <VoiceRecorderStatus>[];
      final sub = recorder.statusStream.listen(emitted.add);

      final started = await recorder.startRecording();
      expect(started, isTrue);
      expect(recorder.status, VoiceRecorderStatus.recording);

      final path = await recorder.stopRecording();
      expect(path, isNotNull);
      expect(path, endsWith('.m4a'));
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
    });

    test('playRecording speaks playback prompt and returns status to recorded', () async {
      await recorder.startRecording();
      await recorder.stopRecording();

      await recorder.playRecording();

      verify(
        () => mockAudioService.speakText(
          any(),
          language: 'en-US',
        ),
      ).called(1);
      expect(recorder.status, VoiceRecorderStatus.recorded);
    });

    test('stopPlayback calls audioService.stop and preserves recorded status', () async {
      await recorder.startRecording();
      await recorder.stopRecording();

      await recorder.stopPlayback();

      verify(() => mockAudioService.stop()).called(1);
      expect(recorder.status, VoiceRecorderStatus.recorded);
    });

    test('reset returns status to idle and clears duration', () async {
      await recorder.startRecording();
      await recorder.stopRecording();

      await recorder.reset();

      verify(() => mockAudioService.stop()).called(1);
      expect(recorder.status, VoiceRecorderStatus.idle);
      expect(recorder.recordedDuration, Duration.zero);
    });
  });
}

import 'package:flutter/material.dart';
import '../../features/sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../features/sparky_progress/presentation/sparky_activity_reporter.dart';
import '../audio/hybrid_audio_playback_service.dart';
import '../audio/voice_recorder_service.dart';
import '../settings/immersion_mode_controller.dart';
import '../theme/app_theme.dart';

class InteractiveVoiceRecorder extends StatefulWidget {
  final HybridAudioPlaybackService audioService;
  final String label;
  final ValueChanged<String?>? onRecordCompleted;
  final String? referenceModelText;
  final VoidCallback? onSaveToPortfolio;

  const InteractiveVoiceRecorder({
    super.key,
    required this.audioService,
    this.label = 'Запиши свой ответ на микрофон:',
    this.onRecordCompleted,
    this.referenceModelText,
    this.onSaveToPortfolio,
  });

  @override
  State<InteractiveVoiceRecorder> createState() => _InteractiveVoiceRecorderState();
}

class _InteractiveVoiceRecorderState extends State<InteractiveVoiceRecorder> {
  late final KidVoiceRecorderService _recorder;
  bool _isComparing = false;

  @override
  void initState() {
    super.initState();
    _recorder = KidVoiceRecorderService(audioService: widget.audioService);
  }

  Future<void> _compareWithModel() async {
    final model = widget.referenceModelText;
    if (model == null || model.trim().isEmpty || _isComparing) return;
    setState(() => _isComparing = true);
    try {
      await widget.audioService.speakText(model);
      await widget.audioService.isPlayingStream
          .firstWhere((playing) => !playing)
          .timeout(const Duration(seconds: 25), onTimeout: () => false);
      if (!mounted) return;
      await Future.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      await _recorder.playRecording();
    } finally {
      if (mounted) {
        setState(() => _isComparing = false);
      }
    }
  }

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, englishOnly, _) {
        String tr(String ru, String en) => englishOnly ? en : ru;
        return StreamBuilder<VoiceRecorderStatus>(
          stream: _recorder.statusStream,
          initialData: _recorder.status,
          builder: (context, snapshot) {
            final status = snapshot.data ?? VoiceRecorderStatus.idle;
            final isRecording = status == VoiceRecorderStatus.recording;
            final isPlaying = status == VoiceRecorderStatus.playing;

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isRecording
                    ? const Color(0xFFFEF2F2)
                    : Theme.of(context).colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isRecording
                      ? AppTheme.errorColor
                      : Theme.of(context).colorScheme.outlineVariant,
                  width: isRecording ? 1.5 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              Icons.mic,
                              color: isRecording ? AppTheme.errorColor : AppTheme.primaryColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                englishOnly ? 'Record your spoken answer:' : widget.label,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isRecording)
                        Row(
                          children: [
                            const CircleAvatar(radius: 4, backgroundColor: AppTheme.errorColor),
                            const SizedBox(width: 6),
                            Text(
                              'REC ${_formatDuration(_recorder.recordedDuration)}',
                              style: const TextStyle(
                                color: AppTheme.errorColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        )
                      else if (status == VoiceRecorderStatus.recorded || isPlaying)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${tr('Запись', 'Recorded')}: ${_formatDuration(_recorder.recordedDuration)} ✅',
                            style: const TextStyle(
                              color: AppTheme.successColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (!englishOnly && status == VoiceRecorderStatus.idle) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Подсказка: нажми кнопку и говори чётко — потом сможешь прослушать свой голос.',
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (isRecording) ...[
                    const SizedBox(height: 10),
                    _MicLevelMeter(amplitudeStream: _recorder.amplitudeStream),
                  ],
                  if (_recorder.errorMessage != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _recorder.errorMessage!,
                      style: const TextStyle(
                        color: AppTheme.errorColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  if (status == VoiceRecorderStatus.idle) ...[
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(42),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () async {
                        final ok = await _recorder.startRecording();
                        if (!ok && mounted) {
                          setState(() {});
                        }
                      },
                      icon: const Icon(Icons.fiber_manual_record, size: 18),
                      label: Text(tr('Начать запись ответа', 'Start Recording')),
                    ),
                  ] else if (isRecording) ...[
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.errorColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(42),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () async {
                        final path = await _recorder.stopRecording();
                        if (!context.mounted) return;
                        if (path != null) {
                          reportSparkyActivity(
                            context,
                            activityType: SparkyActivityType.voiceRecording,
                            xpEarned: 20,
                          );
                        }
                        widget.onRecordCompleted?.call(path);
                      },
                      icon: const Icon(Icons.stop, size: 18),
                      label: Text(tr('Остановить запись (+20 XP)', 'Stop Recording (+20 XP)')),
                    ),
                  ] else ...[
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isPlaying ? Colors.grey : AppTheme.secondaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              if (isPlaying) {
                                _recorder.stopPlayback();
                              } else {
                                _recorder.playRecording();
                              }
                            },
                            icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                            label: Text(
                              isPlaying ? tr('Пауза', 'Pause') : tr('Слушать себя', 'Play Back'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () => _recorder.reset(),
                          icon: const Icon(Icons.refresh, size: 18),
                          label: Text(tr('Перезаписать', 'Re-record')),
                        ),
                      ],
                    ),
                    if (widget.referenceModelText != null || widget.onSaveToPortfolio != null) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (widget.referenceModelText != null)
                            FilledButton.tonalIcon(
                              icon: Icon(
                                _isComparing ? Icons.graphic_eq : Icons.compare_arrows_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _isComparing
                                    ? tr('Сравнение: эталон → ты...', 'Comparing: Model → You...')
                                    : tr('Сравнить с носителем', 'Compare with Model'),
                              ),
                              onPressed: _isComparing ? null : _compareWithModel,
                            ),
                          if (widget.onSaveToPortfolio != null)
                            OutlinedButton.icon(
                              icon: const Icon(Icons.folder_special_outlined, size: 18),
                              label: Text(tr('В IB Портфолио', 'Save to IB Portfolio')),
                              onPressed: widget.onSaveToPortfolio,
                            ),
                        ],
                      ),
                    ],
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _MicLevelMeter extends StatelessWidget {
  final Stream<double> amplitudeStream;

  const _MicLevelMeter({required this.amplitudeStream});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<double>(
      stream: amplitudeStream,
      initialData: 0.1,
      builder: (context, snapshot) {
        final level = (snapshot.data ?? 0.1).clamp(0.05, 1.0);
        return Row(
          children: List.generate(12, (idx) {
            final threshold = (idx + 1) / 12.0;
            final active = level >= threshold * 0.85;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 90),
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                height: active ? 10.0 + (idx % 3) * 4.0 : 6.0,
                decoration: BoxDecoration(
                  color: active
                      ? (idx > 8 ? AppTheme.errorColor : AppTheme.primaryColor)
                      : Colors.red.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

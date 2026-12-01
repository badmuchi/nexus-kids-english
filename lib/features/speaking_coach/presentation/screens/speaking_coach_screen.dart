import 'package:flutter/material.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/audio/voice_recorder_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/settings/immersion_mode_controller.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';
import '../../data/speaking_coach_seed.dart';
import '../../domain/models/speaking_coach_models.dart';

class SpeakingCoachScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const SpeakingCoachScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<SpeakingCoachScreen> createState() => _SpeakingCoachScreenState();
}

class _SpeakingCoachScreenState extends State<SpeakingCoachScreen> {
  late final KidVoiceRecorderService _recorder;

  CefrSpeakingLevel _selectedLevel = CefrSpeakingLevel.a2;
  int _turnIndex = 0;
  int? _selectedOptionIndex;
  int _earnedXp = 0;
  bool get _englishOnly => ImmersionModeController.instance.isEnglishOnly;
  bool _isRecording = false;
  bool _hasRecorded = false;

  String _tr(String ru, String en) => _englishOnly ? en : ru;

  void _onImmersionChanged() { if (mounted) setState(() {}); }

  @override
  void initState() {
    super.initState();
    ImmersionModeController.instance.addListener(_onImmersionChanged);
    _recorder = KidVoiceRecorderService(audioService: widget.audioService);
  }

  @override
  void dispose() {
    ImmersionModeController.instance.removeListener(_onImmersionChanged);
    widget.audioService.stop();
    _recorder.dispose();
    super.dispose();
  }

  CoachDialogueScenario get _currentScenario =>
      SpeakingCoachSeed.scenarios.firstWhere((s) => s.level == _selectedLevel);

  void _selectLevel(CefrSpeakingLevel level) {
    widget.audioService.stop();
    _recorder.reset();
    setState(() {
      _selectedLevel = level;
      _turnIndex = 0;
      _selectedOptionIndex = null;
      _isRecording = false;
      _hasRecorded = false;
    });
  }

  Future<void> _toggleMic() async {
    if (_isRecording) {
      final path = await _recorder.stopRecording();
      if (!mounted) return;
      final recorded = path != null;
      if (recorded) {
        reportSparkyActivity(
          context,
          activityType: SparkyActivityType.voiceRecording,
          xpEarned: 20,
        );
      }
      setState(() {
        _isRecording = false;
        _hasRecorded = recorded;
        if (recorded) _earnedXp += 20;
      });
    } else {
      await _recorder.reset();
      final started = await _recorder.startRecording();
      if (!mounted) return;
      if (!started) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _recorder.errorMessage ??
                  _tr('Нет доступа к микрофону', 'Microphone permission required'),
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
        return;
      }
      setState(() {
        _isRecording = true;
        _hasRecorded = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scenario = _currentScenario;
    final turn = scenario.turns[_turnIndex];
    final isLastTurn = _turnIndex >= scenario.turns.length - 1;
    final selectedOption =
        _selectedOptionIndex != null ? turn.options[_selectedOptionIndex!] : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tr('Разговор по уровням', 'Speaking Coach (A2–C1)'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: ImmersionModeToggleButton(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SegmentedButton<CefrSpeakingLevel>(
                  segments: const [
                    ButtonSegment(value: CefrSpeakingLevel.a2, label: Text('A2')),
                    ButtonSegment(value: CefrSpeakingLevel.b1, label: Text('B1')),
                    ButtonSegment(value: CefrSpeakingLevel.b2, label: Text('B2')),
                    ButtonSegment(value: CefrSpeakingLevel.c1, label: Text('C1')),
                  ],
                  selected: {_selectedLevel},
                  onSelectionChanged: (set) => _selectLevel(set.first),
                ),
                Chip(
                  avatar: const Icon(Icons.bolt, color: Colors.amber, size: 18),
                  label: Text('+$_earnedXp XP', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${_selectedLevel.name.toUpperCase()} • ${scenario.accentCode}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${_tr('Реплика', 'Turn')} ${_turnIndex + 1}/${scenario.turns.length}',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _tr(scenario.titleRu, scenario.titleEn),
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _tr(scenario.settingRu, scenario.settingEn),
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E3A8A).withValues(alpha: 0.06),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 16,
                          child: Icon(Icons.person, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                turn.speakerName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Text(
                                _tr(turn.speakerRoleRu, turn.speakerRoleEn),
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                        IconButton.filledTonal(
                          icon: const Icon(Icons.volume_up_rounded),
                          tooltip: _tr('Озвучить реплику', 'Listen to line'),
                          onPressed: () => widget.audioService.speakText(
                            turn.promptEn,
                            language: scenario.accentCode,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      turn.promptEn,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.45),
                    ),
                    if (!_englishOnly) ...[
                      const SizedBox(height: 6),
                      Text(
                        turn.promptRu,
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              _tr(
                '1. Выбери сильный ответ и послушай эталонное звучание:',
                '1. Choose a strong reply and listen to native delivery:',
              ),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 8),
            ...List.generate(turn.options.length, (idx) {
              final opt = turn.options[idx];
              final isSelected = _selectedOptionIndex == idx;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.primaryColor
                        : Colors.grey.withValues(alpha: 0.25),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      if (_selectedOptionIndex == null) {
                        _earnedXp += opt.xpReward;
                      }
                      _selectedOptionIndex = idx;
                    });
                    widget.audioService.speakText(
                      opt.textEn,
                      language: scenario.accentCode,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                opt.textEn,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.volume_up_outlined, size: 20),
                              onPressed: () => widget.audioService.speakText(
                                opt.textEn,
                                language: scenario.accentCode,
                              ),
                            ),
                          ],
                        ),
                        if (!_englishOnly) ...[
                          const SizedBox(height: 4),
                          Text(
                            opt.hintRu,
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (selectedOption != null) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.teal.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _tr(selectedOption.feedbackRu, selectedOption.feedbackEn),
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: selectedOption.keyExpressions
                          .map((expr) => Chip(
                                label: Text(expr, style: const TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _tr(
                          '2. Повтори вслух в микрофон и сравни своё произношение:',
                          '2. Shadow aloud into the mic and compare your delivery:',
                        ),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: _isRecording ? Colors.red : null,
                            ),
                            icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                            label: Text(
                              _isRecording
                                  ? _tr('Остановить запись', 'Stop Recording')
                                  : _tr('Записать голос', 'Record Voice'),
                            ),
                            onPressed: _toggleMic,
                          ),
                          if (_hasRecorded) ...[
                            const SizedBox(width: 10),
                            StreamBuilder<VoiceRecorderStatus>(
                              stream: _recorder.statusStream,
                              initialData: _recorder.status,
                              builder: (context, snap) {
                                final isPlaying = snap.data == VoiceRecorderStatus.playing;
                                return OutlinedButton.icon(
                                  icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                                  label: Text(
                                    isPlaying
                                        ? _tr('Пауза', 'Pause')
                                        : _tr('Моя запись', 'My Playback'),
                                  ),
                                  onPressed: () => isPlaying
                                      ? _recorder.stopPlayback()
                                      : _recorder.playRecording(),
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                icon: Icon(isLastTurn ? Icons.check_circle : Icons.arrow_forward),
                label: Text(
                  isLastTurn
                      ? _tr('Завершить диалог и перейти на уровень выше', 'Finish & Level Up')
                      : _tr('Следующая реплика собеседника', 'Next Dialogue Turn'),
                ),
                onPressed: () {
                  if (!isLastTurn) {
                    setState(() {
                      _turnIndex++;
                      _selectedOptionIndex = null;
                      _hasRecorded = false;
                    });
                  } else {
                    const levels = CefrSpeakingLevel.values;
                    final nextIdx = (levels.indexOf(_selectedLevel) + 1) % levels.length;
                    _selectLevel(levels[nextIdx]);
                  }
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

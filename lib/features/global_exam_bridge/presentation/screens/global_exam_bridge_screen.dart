import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/audio/voice_recorder_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/settings/immersion_mode_controller.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../srs/domain/entities/srs_card_entity.dart';
import '../../../srs/domain/repositories/srs_repository.dart';
import '../../../srs/presentation/srs_bloc.dart';
import '../../../srs/presentation/srs_event.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';
import '../../data/exam_bridge_seed.dart';
import '../../domain/models/exam_bridge_models.dart';

class GlobalExamBridgeScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const GlobalExamBridgeScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<GlobalExamBridgeScreen> createState() => _GlobalExamBridgeScreenState();
}

class _GlobalExamBridgeScreenState extends State<GlobalExamBridgeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final KidVoiceRecorderService _recorder;

  // Language immersion mode: false = RU/EN helper, true = Pure EN immersion
  bool get _englishOnly => ImmersionModeController.instance.isEnglishOnly;

  // Reading & SRS state
  int _passageIndex = 0;
  final Map<String, int> _readingAnswers = {};
  final Set<String> _savedVocabIds = {};

  // Listening state
  int _listeningIndex = 0;
  final Map<String, int> _listeningAnswers = {};
  bool _showTranscript = false;
  bool _isSpeakingAudio = false;

  // Speaking state
  InternationalExamTrack _speakingTrack = InternationalExamTrack.toefl;
  Timer? _speakingTimer;
  String _timerPhase = 'IDLE';
  int _secondsLeft = 0;
  final Set<int> _speakingChecklist = {};

  // Writing state
  InternationalExamTrack _writingTrack = InternationalExamTrack.toefl;
  final TextEditingController _writingController = TextEditingController();
  Timer? _writingTimer;
  int _writingSecondsLeft = 600;
  bool _writingTimerRunning = false;
  bool _showEvaluation = false;
  bool _showModelAnswer = false;

  static const List<String> _academicConnectors = [
    'furthermore',
    'moreover',
    'however',
    'nevertheless',
    'consequently',
    'therefore',
    'on the one hand',
    'on the other hand',
    'for instance',
    'in conclusion',
    'whereas',
    'although',
  ];

  String _tr(String ru, String en) => _englishOnly ? en : ru;

  void _onImmersionChanged() { if (mounted) setState(() {}); }

  @override
  void initState() {
    super.initState();
    ImmersionModeController.instance.addListener(_onImmersionChanged);
    _tabController = TabController(length: 4, vsync: this);
    _recorder = KidVoiceRecorderService(audioService: widget.audioService);
    _writingController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    ImmersionModeController.instance.removeListener(_onImmersionChanged);
    _speakingTimer?.cancel();
    _writingTimer?.cancel();
    _writingController.dispose();
    _recorder.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _saveVocabToSrs(BridgeVocabItem item) async {
    if (_savedVocabIds.contains(item.id)) return;
    final repo = context.read<SrsRepository>();
    final card = SrsCardEntity(
      id: item.id,
      frontEnglish: item.english,
      backRussian: item.russian,
      level: 'B2',
      category: 'TOEFL / IELTS Bridge',
      exampleSentence: item.exampleSentence,
      dueAt: DateTime.now(),
    );
    await repo.addCard(card);
    if (!mounted) return;
    context.read<SrsBloc>().add(const LoadDueCardsEvent());
    setState(() => _savedVocabIds.add(item.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _tr(
            '«${item.english}» добавлено в колоду SRS!',
            '"${item.english}" added to your SRS deck!',
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _startSpeakingCycle(BridgeSpeakingPrompt prompt) {
    _speakingTimer?.cancel();
    _recorder.reset();
    setState(() {
      _timerPhase = 'PREP';
      _secondsLeft = prompt.prepSeconds;
      _speakingChecklist.clear();
    });

    _speakingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft > 1) {
        setState(() => _secondsLeft--);
      } else if (_timerPhase == 'PREP') {
        _recorder.startRecording();
        setState(() {
          _timerPhase = 'SPEAK';
          _secondsLeft = prompt.speakSeconds;
        });
      } else {
        timer.cancel();
        _finishBridgeSpeakingRecording();
      }
    });
  }

  Future<void> _finishBridgeSpeakingRecording() async {
    final path = await _recorder.stopRecording();
    if (!mounted) return;
    if (path != null) {
      reportSparkyActivity(
        context,
        activityType: SparkyActivityType.voiceRecording,
        xpEarned: 20,
      );
    }
    setState(() {
      _timerPhase = 'DONE';
      _secondsLeft = 0;
    });
  }

  Future<void> _stopSpeakingEarly() async {
    _speakingTimer?.cancel();
    if (_recorder.status == VoiceRecorderStatus.recording) {
      final path = await _recorder.stopRecording();
      if (path != null && mounted) {
        reportSparkyActivity(
          context,
          activityType: SparkyActivityType.voiceRecording,
          xpEarned: 20,
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _timerPhase = 'DONE';
      _secondsLeft = 0;
    });
  }

  void _toggleWritingTimer(int defaultMinutes) {
    if (_writingTimerRunning) {
      _writingTimer?.cancel();
      setState(() => _writingTimerRunning = false);
      return;
    }
    if (_writingSecondsLeft <= 0) {
      _writingSecondsLeft = defaultMinutes * 60;
    }
    setState(() => _writingTimerRunning = true);
    _writingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_writingSecondsLeft > 0) {
        setState(() => _writingSecondsLeft--);
      } else {
        timer.cancel();
        setState(() => _writingTimerRunning = false);
      }
    });
  }

  Map<String, dynamic> _evaluateEssay(String text, BridgeWritingPrompt prompt) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return {
        'toeflScore': 0,
        'ieltsBand': '0.0',
        'ttr': 0,
        'advice': _tr(
          'Напиши хотя бы 3–4 предложения с тезисом и примером, чтобы получить оценку.',
          'Write at least 3–4 sentences with a clear thesis and an example to receive a rubric estimate.',
        ),
      };
    }
    final wordList = trimmed
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z\s]'), '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final totalWords = wordList.length;
    final uniqueWords = wordList.toSet().length;
    final ttr = totalWords == 0 ? 0 : ((uniqueWords / totalWords) * 100).round();

    final lower = trimmed.toLowerCase();
    final connectorsCount =
        _academicConnectors.where((c) => lower.contains(c)).length;

    final lengthRatio = (totalWords / prompt.targetWords).clamp(0.0, 1.2);
    final connectorBonus = (connectorsCount * 2.5).clamp(0.0, 7.0);
    final vocabBonus = ttr >= 55 ? 4.0 : (ttr >= 45 ? 2.5 : 1.0);

    final rawToefl = (lengthRatio * 18.0 + connectorBonus + vocabBonus).round().clamp(8, 29);
    final rawIelts = (4.0 +
            lengthRatio * 2.5 +
            (connectorsCount * 0.4).clamp(0.0, 1.2) +
            (ttr >= 55 ? 0.5 : 0.0))
        .clamp(4.0, 8.5);
    final ieltsRounded = (rawIelts * 2).round() / 2;

    final tips = <String>[];
    if (totalWords < prompt.targetWords) {
      final diff = prompt.targetWords - totalWords;
      tips.add(_tr(
        'Добавь ещё $diff слов (раскрой пример из жизни).',
        'Add ~$diff more words by expanding your real-world example.',
      ));
    }
    if (connectorsCount < 2) {
      tips.add(_tr(
        'Используй минимум 2–3 связки (Furthermore, However, Consequently).',
        'Use at least 2–3 cohesive devices (e.g., Furthermore, However, Consequently).',
      ));
    }
    if (ttr < 50) {
      tips.add(_tr(
        'Постарайся заменить повторяющиеся простые слова синонимами.',
        'Replace repeated basic words with more precise academic synonyms.',
      ));
    }
    if (tips.isEmpty) {
      tips.add(_tr(
        'Отличный баланс объёма, связок и лексики! Сравни свой текст с эталоном ниже.',
        'Strong balance of length, cohesion, and vocabulary! Compare with the Band 8.0 / TOEFL 28 model below.',
      ));
    }

    return {
      'toeflScore': rawToefl,
      'ieltsBand': ieltsRounded.toStringAsFixed(1),
      'ttr': ttr,
      'advice': tips.join(' '),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TOEFL & IELTS Bridge',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: ImmersionModeToggleButton(),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(icon: Icon(Icons.menu_book_rounded), text: 'Reading (5)'),
            Tab(icon: Icon(Icons.headphones_rounded), text: 'Listening (4)'),
            Tab(icon: Icon(Icons.mic_rounded), text: 'Speaking'),
            Tab(icon: Icon(Icons.edit_note_rounded), text: 'Writing'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildReadingTab(),
          _buildListeningTab(),
          _buildSpeakingTab(),
          _buildWritingTab(),
        ],
      ),
    );
  }

  Widget _buildReadingTab() {
    final passage = ExamBridgeSeed.passages[_passageIndex];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(ExamBridgeSeed.passages.length, (idx) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('Text ${idx + 1}'),
                    selected: idx == _passageIndex,
                    onSelected: (_) => setState(() => _passageIndex = idx),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      passage.topicTag,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    passage.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    passage.text,
                    style: const TextStyle(fontSize: 15, height: 1.55),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _tr(
                      'Академическая лексика (нажми, чтобы отправить в SRS):',
                      'Academic Vocabulary (tap to add to SRS deck):',
                    ),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: passage.keyVocabulary.map((vocab) {
                      final isSaved = _savedVocabIds.contains(vocab.id);
                      final label = _englishOnly
                          ? vocab.english
                          : '${vocab.english} — ${vocab.russian}';
                      return ActionChip(
                        avatar: Icon(
                          isSaved ? Icons.check_circle : Icons.add_circle_outline,
                          size: 18,
                          color: isSaved ? Colors.green : AppTheme.primaryColor,
                        ),
                        label: Text(label, style: const TextStyle(fontSize: 12)),
                        backgroundColor: isSaved
                            ? Colors.green.withValues(alpha: 0.12)
                            : AppTheme.primaryColor.withValues(alpha: 0.08),
                        onPressed: () => _saveVocabToSrs(vocab),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(passage.questions.length, (qIdx) {
            final q = passage.questions[qIdx];
            final key = '${passage.id}_$qIdx';
            final chosen = _readingAnswers[key];
            final isToefl = q.format == InternationalExamTrack.toefl;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (isToefl ? const Color(0xFF2563EB) : const Color(0xFFDC2626))
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isToefl ? 'TOEFL Format' : 'IELTS T/F/NG',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isToefl ? const Color(0xFF2563EB) : const Color(0xFFDC2626),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      q.prompt,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ...List.generate(q.options.length, (optIdx) {
                      final isSelected = chosen == optIdx;
                      final isCorrect = optIdx == q.correctIndex;
                      Color? tileColor;
                      if (chosen != null) {
                        if (isCorrect) {
                          tileColor = Colors.green.withValues(alpha: 0.15);
                        } else if (isSelected) {
                          tileColor = Colors.red.withValues(alpha: 0.15);
                        }
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: tileColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primaryColor
                                : Colors.grey.withValues(alpha: 0.3),
                          ),
                        ),
                        child: ListTile(
                          dense: true,
                          title: Text(q.options[optIdx]),
                          onTap: () => setState(() => _readingAnswers[key] = optIdx),
                        ),
                      );
                    }),
                    if (chosen != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _englishOnly ? q.explanationEn : q.explanation,
                          style: const TextStyle(fontSize: 13, height: 1.4),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildListeningTab() {
    final task = ExamBridgeSeed.listeningTasks[_listeningIndex];
    final chosen = _listeningAnswers[task.id];
    final isToefl = task.examType == InternationalExamTrack.toefl;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(ExamBridgeSeed.listeningTasks.length, (idx) {
                final item = ExamBridgeSeed.listeningTasks[idx];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(
                      item.examType == InternationalExamTrack.toefl
                          ? 'TOEFL #${idx + 1} (US)'
                          : 'IELTS #${idx + 1} (UK)',
                    ),
                    selected: idx == _listeningIndex,
                    onSelected: (_) {
                      widget.audioService.stop();
                      setState(() {
                        _listeningIndex = idx;
                        _showTranscript = false;
                        _isSpeakingAudio = false;
                      });
                    },
                  ),
                );
              }),
            ),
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
                      Icon(
                        Icons.record_voice_over,
                        color: isToefl ? const Color(0xFF2563EB) : const Color(0xFFDC2626),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          task.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          icon: Icon(_isSpeakingAudio ? Icons.stop : Icons.play_arrow_rounded),
                          label: Text(
                            _isSpeakingAudio
                                ? _tr('Остановить аудио', 'Stop Audio')
                                : _tr('Слушать (${task.accentCode})', 'Listen (${task.accentCode})'),
                          ),
                          onPressed: () async {
                            if (_isSpeakingAudio) {
                              await widget.audioService.stop();
                              if (mounted) setState(() => _isSpeakingAudio = false);
                            } else {
                              setState(() => _isSpeakingAudio = true);
                              await widget.audioService.speakText(
                                task.transcript,
                                language: task.accentCode,
                              );
                              if (mounted) setState(() => _isSpeakingAudio = false);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () => setState(() => _showTranscript = !_showTranscript),
                        child: Text(
                          _showTranscript
                              ? _tr('Скрыть текст', 'Hide Script')
                              : _tr('Транскрипт', 'Transcript'),
                        ),
                      ),
                    ],
                  ),
                  if (_showTranscript) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        task.transcript,
                        style: const TextStyle(fontSize: 14, height: 1.5),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.question,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(task.options.length, (optIdx) {
                    final isSelected = chosen == optIdx;
                    final isCorrect = optIdx == task.correctIndex;
                    Color? bg;
                    if (chosen != null) {
                      if (isCorrect) bg = Colors.green.withValues(alpha: 0.15);
                      if (isSelected && !isCorrect) bg = Colors.red.withValues(alpha: 0.15);
                    }
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : Colors.grey.withValues(alpha: 0.3),
                        ),
                      ),
                      child: ListTile(
                        dense: true,
                        title: Text(task.options[optIdx]),
                        onTap: () => setState(() => _listeningAnswers[task.id] = optIdx),
                      ),
                    );
                  }),
                  if (chosen != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _englishOnly ? task.rationaleEn : task.rationale,
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpeakingTab() {
    final prompt = ExamBridgeSeed.speakingPrompts
        .firstWhere((e) => e.examType == _speakingTrack);

    final checklistItems = [
      _tr(
        'Дал чёткий ответ / тезис в первые 5–7 секунд',
        'Delivered a clear thesis / direct answer within the first 5–7 seconds',
      ),
      _tr(
        'Привёл 2 аргумента или конкретный пример из жизни',
        'Supported my position with 2 reasons or a specific real-life example',
      ),
      _tr(
        'Использовал минимум 2 академические связки',
        'Used at least 2 cohesive academic transition phrases',
      ),
      _tr(
        'Говорил ровно без длинных пауз до конца таймера',
        'Maintained steady fluency without long pauses until the timer ended',
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<InternationalExamTrack>(
            segments: const [
              ButtonSegment(
                value: InternationalExamTrack.toefl,
                label: Text('TOEFL (15s / 45s)'),
                icon: Icon(Icons.timer),
              ),
              ButtonSegment(
                value: InternationalExamTrack.ielts,
                label: Text('IELTS Cue Card (60s / 120s)'),
                icon: Icon(Icons.style),
              ),
            ],
            selected: {_speakingTrack},
            onSelectionChanged: (set) {
              _speakingTimer?.cancel();
              _recorder.reset();
              setState(() {
                _speakingTrack = set.first;
                _timerPhase = 'IDLE';
                _secondsLeft = 0;
                _speakingChecklist.clear();
              });
            },
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    prompt.topic,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    prompt.prompt,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  ...prompt.bulletPoints.map(
                    (bp) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                          Expanded(child: Text(bp, style: const TextStyle(fontSize: 13))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: _timerPhase == 'SPEAK'
                ? Colors.red.withValues(alpha: 0.08)
                : _timerPhase == 'PREP'
                    ? Colors.amber.withValues(alpha: 0.12)
                    : null,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(
                    _timerPhase == 'PREP'
                        ? _tr('ПОДГОТОВКА (ЗАМЕТКИ)', 'PREPARATION (OUTLINE NOTES)')
                        : _timerPhase == 'SPEAK'
                            ? _tr('ЗАПИСЬ ОТВЕТА В МИКРОФОН', 'SPEAK NOW — RECORDING')
                            : _timerPhase == 'DONE'
                                ? _tr('ОТВЕТ ЗАПИСАН', 'RESPONSE RECORDED')
                                : _tr('ГОТОВ К СТАРТУ', 'READY TO START'),
                    style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.8),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _timerPhase == 'IDLE'
                        ? '${prompt.prepSeconds}s prep → ${prompt.speakSeconds}s speak'
                        : '$_secondsLeft ${_tr('сек', 'sec')}',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.icon(
                        icon: const Icon(Icons.play_circle_fill),
                        label: Text(
                          _timerPhase == 'IDLE'
                              ? _tr('Запустить таймер экзамена', 'Start Exam Timer')
                              : _tr('Перезапустить', 'Restart'),
                        ),
                        onPressed: () => _startSpeakingCycle(prompt),
                      ),
                      if (_timerPhase == 'PREP' || _timerPhase == 'SPEAK')
                        OutlinedButton.icon(
                          icon: const Icon(Icons.stop),
                          label: Text(_tr('Стоп', 'Stop')),
                          onPressed: _stopSpeakingEarly,
                        ),
                      if (_timerPhase == 'DONE' && _recorder.lastRecordedPath != null)
                        StreamBuilder<VoiceRecorderStatus>(
                          stream: _recorder.statusStream,
                          initialData: _recorder.status,
                          builder: (context, snap) {
                            final isPlaying = snap.data == VoiceRecorderStatus.playing;
                            return OutlinedButton.icon(
                              icon: Icon(isPlaying ? Icons.pause : Icons.volume_up),
                              label: Text(
                                isPlaying
                                    ? _tr('Пауза', 'Pause')
                                    : _tr('Прослушать', 'Play Recording'),
                              ),
                              onPressed: () => isPlaying
                                  ? _recorder.stopPlayback()
                                  : _recorder.playRecording(),
                            );
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_timerPhase == 'DONE') ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _tr(
                        'Чек-лист самооценки (${_speakingChecklist.length}/${checklistItems.length}):',
                        'Self-Evaluation Checklist (${_speakingChecklist.length}/${checklistItems.length}):',
                      ),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...List.generate(checklistItems.length, (idx) {
                      return CheckboxListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(checklistItems[idx], style: const TextStyle(fontSize: 13)),
                        value: _speakingChecklist.contains(idx),
                        onChanged: (val) {
                          setState(() {
                            if (val == true) {
                              _speakingChecklist.add(idx);
                            } else {
                              _speakingChecklist.remove(idx);
                            }
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tr(
                      'Клише высокого балла (Band 7+ / TOEFL 24+):',
                      'High-Scoring Discourse Markers (Band 7+ / TOEFL 24+):',
                    ),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...prompt.usefulPhrases.map(
                    (phrase) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: InkWell(
                        onTap: () => widget.audioService.speakText(
                          phrase,
                          language: _speakingTrack == InternationalExamTrack.toefl
                              ? 'en-US'
                              : 'en-GB',
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.volume_up_outlined, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                phrase,
                                style: const TextStyle(fontStyle: FontStyle.italic),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWritingTab() {
    final prompt = ExamBridgeSeed.writingPrompts
        .firstWhere((e) => e.examType == _writingTrack);

    final rawText = _writingController.text.trim();
    final words = rawText.isEmpty ? 0 : rawText.split(RegExp(r'\s+')).length;
    final lowerText = rawText.toLowerCase();
    final usedConnectors =
        _academicConnectors.where((c) => lowerText.contains(c)).toList();

    final minutes = (_writingSecondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_writingSecondsLeft % 60).toString().padLeft(2, '0');
    final eval = _evaluateEssay(_writingController.text, prompt);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<InternationalExamTrack>(
            segments: const [
              ButtonSegment(
                value: InternationalExamTrack.toefl,
                label: Text('TOEFL Discussion (100+ w)'),
              ),
              ButtonSegment(
                value: InternationalExamTrack.ielts,
                label: Text('IELTS Essay (150+ w)'),
              ),
            ],
            selected: {_writingTrack},
            onSelectionChanged: (set) {
              _writingTimer?.cancel();
              final next = set.first;
              final nextPrompt = ExamBridgeSeed.writingPrompts
                  .firstWhere((e) => e.examType == next);
              setState(() {
                _writingTrack = next;
                _writingTimerRunning = false;
                _writingSecondsLeft = nextPrompt.timerMinutes * 60;
                _showEvaluation = false;
                _showModelAnswer = false;
              });
            },
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          prompt.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ),
                      ActionChip(
                        avatar: Icon(
                          _writingTimerRunning ? Icons.pause : Icons.timer_outlined,
                          size: 18,
                        ),
                        label: Text('$minutes:$seconds'),
                        onPressed: () => _toggleWritingTimer(prompt.timerMinutes),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    prompt.scenario,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _writingController,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: 'Write your structured response here...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: Icon(
                  words >= prompt.targetWords ? Icons.check_circle : Icons.edit,
                  color: words >= prompt.targetWords ? Colors.green : null,
                  size: 18,
                ),
                label: Text('${_tr('Слов', 'Words')}: $words / ${prompt.targetWords}'),
              ),
              Chip(
                label: Text('${_tr('Связок', 'Connectors')}: ${usedConnectors.length}'),
              ),
              FilledButton.icon(
                icon: const Icon(Icons.analytics_outlined, size: 18),
                label: Text(_tr('Оценить по рубрике', 'Evaluate Rubric')),
                onPressed: () => setState(() => _showEvaluation = true),
              ),
            ],
          ),
          if (_showEvaluation) ...[
            const SizedBox(height: 12),
            Card(
              color: const Color(0xFF1E3A8A).withValues(alpha: 0.08),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'TOEFL Est: ${eval['toeflScore']} / 30',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'IELTS Band: ${eval['ieltsBand']} / 9.0',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${_tr('Лексическое разнообразие (TTR)', 'Lexical Diversity (TTR)')}: ${eval['ttr']}%',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      eval['advice'] as String,
                      style: const TextStyle(fontSize: 13, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tr(
                      'Опорные фразы (нажми, чтобы вставить в текст):',
                      'Sentence Starters (tap to insert into your draft):',
                    ),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  ...prompt.starterFrames.map(
                    (frame) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: InkWell(
                        onTap: () {
                          final prefix = _writingController.text.isEmpty ||
                                  _writingController.text.endsWith(' ')
                              ? ''
                              : ' ';
                          _writingController.text =
                              '${_writingController.text}$prefix$frame ';
                        },
                        child: Text(
                          '+ $frame',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                  TextButton.icon(
                    icon: Icon(_showModelAnswer ? Icons.visibility_off : Icons.auto_awesome),
                    label: Text(
                      _showModelAnswer
                          ? _tr('Скрыть эталонный ответ', 'Hide Model Answer')
                          : _tr(
                              'Показать эталон (Band 8.0 / TOEFL 28)',
                              'Show Model Answer (Band 8.0 / TOEFL 28)',
                            ),
                    ),
                    onPressed: () => setState(() => _showModelAnswer = !_showModelAnswer),
                  ),
                  if (_showModelAnswer) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.teal.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        prompt.modelAnswer,
                        style: const TextStyle(fontSize: 13, height: 1.5),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

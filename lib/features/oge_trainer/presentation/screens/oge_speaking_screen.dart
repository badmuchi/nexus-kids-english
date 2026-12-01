import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/home_nav_button.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../../core/widgets/interactive_voice_recorder.dart';

class OgeSpeakingScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const OgeSpeakingScreen({super.key, required this.audioService});

  @override
  State<OgeSpeakingScreen> createState() => _OgeSpeakingScreenState();
}

class _OgeSpeakingScreenState extends State<OgeSpeakingScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  Timer? _timer;
  int _secondsLeft = 90;
  bool _isTimerRunning = false;
  bool _isReadingPhase = false;

  final String _readingText =
      "The Arctic is one of the most mysterious and fragile ecosystems on our planet. Although the climate there is extremely cold and unforgiving, many animals have adapted to survive on thick ice and in freezing water. Polar bears, Arctic foxes, and seals hunt and live across this frozen desert. In recent decades, rising global temperatures have accelerated the melting of polar glaciers. Scientists from all continents study the Arctic to understand environmental changes and protect endangered species before the sea ice permanently disappears.";

  final List<Map<String, String>> _assistantQuestions = [
    {
      "q": "What is your favourite subject at school and why do you like it?",
      "a": "My favourite subject is Computer Science because I enjoy learning how to write algorithms and create mobile apps."
    },
    {
      "q": "How many hours a week do you usually spend on your homework?",
      "a": "I usually spend around ten to twelve hours a week doing my homework, which is about two hours every evening."
    },
    {
      "q": "What foreign languages can you speak, or which one would you like to learn?",
      "a": "I speak Russian fluently and study English at school. In the future, I would also like to learn Spanish or German."
    },
    {
      "q": "What school event or celebration was the most memorable for you this year?",
      "a": "The most memorable event was our annual Science Fair, where our team built a working model of a solar-powered car."
    },
    {
      "q": "Why is it important for teenagers to spend time outdoors every day?",
      "a": "Spending time outdoors helps teenagers reduce digital eye strain, get fresh air, and stay physically fit and energized."
    },
    {
      "q": "What advice would you give to a friend who wants to improve their English speaking skills?",
      "a": "I would advise them to watch films in original English with subtitles and practice speaking with friends or apps every day."
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _toggleTimer() {
    if (_isTimerRunning) {
      _timer?.cancel();
      setState(() => _isTimerRunning = false);
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondsLeft > 0) {
          setState(() => _secondsLeft--);
        } else {
          timer.cancel();
          setState(() {
            _isTimerRunning = false;
            if (!_isReadingPhase) {
              _isReadingPhase = true;
              _secondsLeft = 120;
            }
          });
        }
      });
      setState(() => _isTimerRunning = true);
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isTimerRunning = false;
      _isReadingPhase = false;
      _secondsLeft = 90;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('ОГЭ • Устная часть (Говорение)', 'OGE • Speaking Exam (Parts 1–3)')),
          actions: const [
            HomeNavButton(),
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: ImmersionModeToggleButton(),
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.primaryColor,
            tabs: [
              Tab(text: tr('1. Чтение вслух', '1. Read Aloud')),
              Tab(text: tr('2. Диалог-ассистент', '2. Assistant Q&A')),
              Tab(text: tr('3. Монолог', '3. Monologue')),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildTask1ReadingAloud(tr),
            _buildTask2DialogueAssistant(tr),
            _buildTask3Monologue(tr),
          ],
        ),
      ),
    );
  }

  Widget _buildTask1ReadingAloud(String Function(String, String) tr) {
    final minutes = _secondsLeft ~/ 60;
    final seconds = _secondsLeft % 60;
    final timeStr = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: _isReadingPhase
                ? AppTheme.successColor.withValues(alpha: 0.1)
                : Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isReadingPhase
                            ? tr('ФАЗА ЧТЕНИЯ (2:00)', 'READING PHASE (2:00)')
                            : tr('ПОДГОТОВКА (1:30)', 'PREPARATION (1:30)'),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _isReadingPhase ? AppTheme.successColor : AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timeStr,
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton.filled(
                        icon: Icon(_isTimerRunning ? Icons.pause : Icons.play_arrow),
                        onPressed: _toggleTimer,
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        icon: const Icon(Icons.refresh),
                        onPressed: _resetTimer,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        tr('Текст для чтения:', 'Passage to Read Aloud:'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      IconButton(
                        icon: const Icon(Icons.volume_up, color: AppTheme.primaryColor),
                        tooltip: tr('Послушать эталонное чтение', 'Listen to model reading'),
                        onPressed: () => widget.audioService.speakText(_readingText),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  SelectableText(
                    _readingText,
                    style: const TextStyle(fontSize: 16, height: 1.7),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            tr('Фонетические подсказки:', 'Pronunciation Tips:'),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            tr(
              '• Звуки [θ] и [ð] в словах "although", "there", "thick".',
              '• Pronounce [θ] and [ð] clearly in "although", "there", "thick".',
            ),
          ),
          Text(
            tr(
              '• Не оглушать окончания звонких звуков: "ecosystems", "glaciers".',
              '• Keep voiced endings clear: "ecosystems", "glaciers".',
            ),
          ),
          Text(
            tr(
              '• Паузы на знаках препинания и интонация перечисления.',
              '• Pause naturally at punctuation and use rising/falling list intonation.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTask2DialogueAssistant(String Function(String, String) tr) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: _assistantQuestions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = _assistantQuestions[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      tr('Вопрос ${index + 1} из 6 (40 сек)', 'Question ${index + 1} of 6 (40 sec)'),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.secondaryColor,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.record_voice_over, color: AppTheme.primaryColor),
                      onPressed: () => widget.audioService.speakText(item['q']!),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item['q']!,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const Divider(height: 24),
                Text(
                  tr('Пример идеального ответа (1-2 фразы):', 'Model Answer (1–2 sentences):'),
                  style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  item['a']!,
                  style: const TextStyle(fontSize: 14, color: AppTheme.primaryColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTask3Monologue(String Function(String, String) tr) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${tr('Тема', 'Topic')}: "School and Future Career"',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            tr(
              'Требование: 10–12 связных фраз, 1.5 мин подготовка, до 2 мин ответ.',
              'Target: 10–12 connected sentences, 1.5 min prep, up to 2 min speaking.',
            ),
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr('План ответа (4 пункта):', 'Speaking Plan (4 points):'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildPlanItem('1. Why getting a good education is important for modern teenagers;'),
                  _buildPlanItem('2. What school subjects you find most useful for your future job;'),
                  _buildPlanItem('3. Whether teenagers should have part-time jobs during holidays and why;'),
                  _buildPlanItem('4. What career or profession you are planning to choose in the future.'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(
                      'Структура и фразы-клише (для высшего балла):',
                      'Structure & Cliché Linkers (for top score):',
                    ),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('• ${tr('Вступление', 'Intro')}: "I am going to give a talk about school and my future career."'),
                  Text('• ${tr('Связки', 'Linkers')}: "Firstly, ...", "Besides, ...", "As for me, ...", "To tell the truth, ..."'),
                  Text('• ${tr('Заключение', 'Outro')}: "That is all I wanted to say. Thank you for listening."'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          InteractiveVoiceRecorder(
            audioService: widget.audioService,
            label: tr(
              'Запиши свой монолог и сравни с эталоном:',
              'Record your monologue & compare with model:',
            ),
            referenceModelText:
                'I am going to give a talk about school and my future career. Getting a good education is essential for modern teenagers because it opens doors to exciting opportunities. For me, Computer Science and English are the most useful subjects. I believe part-time holiday jobs teach responsibility. In the future, I am planning to become a software engineer. That is all I wanted to say. Thank you for listening.',
          ),
        ],
      ),
    );
  }

  Widget _buildPlanItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.arrow_right, color: AppTheme.primaryColor),
          const SizedBox(width: 4),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

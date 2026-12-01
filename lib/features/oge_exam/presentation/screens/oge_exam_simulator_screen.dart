import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';
import '../../domain/entities/oge_exam_entity.dart';
import '../oge_exam_bloc.dart';
import '../oge_exam_event.dart';
import '../oge_exam_state.dart';

class OgeExamSimulatorScreen extends StatefulWidget {
  const OgeExamSimulatorScreen({super.key});

  @override
  State<OgeExamSimulatorScreen> createState() => _OgeExamSimulatorScreenState();
}

class _OgeExamSimulatorScreenState extends State<OgeExamSimulatorScreen> {
  Timer? _examTimer;
  int _secondsRemaining = 7200; // 120 minutes

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _examTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
        context.read<OgeExamBloc>().add(const CompleteExamEvent());
      }
    });
  }

  @override
  void dispose() {
    _examTimer?.cancel();
    super.dispose();
  }

  String _formatTime(int sec) {
    final h = sec ~/ 3600;
    final m = (sec % 3600) ~/ 60;
    final s = sec % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(
            tr('Полный симулятор ОГЭ (120 мин)', 'Full OGE Simulator (120 min)'),
          ),
          actions: [
            const ImmersionModeToggleButton(),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: AppTheme.primaryColor, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    _formatTime(_secondsRemaining),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: BlocConsumer<OgeExamBloc, OgeExamState>(
          listener: (context, state) {
            if (state is OgeExamFinished) {
              reportSparkyActivity(
                context,
                activityType: SparkyActivityType.taskCompleted,
                xpEarned: 60,
                studyMinutes: 10,
              );
            }
          },
          builder: (context, state) {
            return switch (state) {
              OgeExamInitial() || OgeExamLoading() => const Center(child: CircularProgressIndicator()),
              OgeExamErrorState(message: final m) => Center(child: Text('${tr('Ошибка', 'Error')}: $m')),
              OgeExamFinished(summary: final s) => _buildFinishedView(context, s, tr),
              OgeExamInProgress() => _buildExamView(context, state, tr),
            };
          },
        ),
      ),
    );
  }

  Widget _buildFinishedView(
    BuildContext context,
    ExamResultSummary summary,
    String Function(String, String) tr,
  ) {
    final markColor = summary.gradeMark == 5
        ? AppTheme.successColor
        : (summary.gradeMark == 4 ? AppTheme.primaryColor : AppTheme.accentColor);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: markColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(color: markColor, width: 3),
              ),
              alignment: Alignment.center,
              child: Text(
                '${summary.gradeMark}',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: markColor),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              tr(
                'Оценка: ${summary.gradeMark} (${summary.totalScore} из 68 баллов)',
                'Grade: ${summary.gradeMark} (${summary.totalScore} / 68 pts)',
              ),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              summary.gradeMark == 5
                  ? tr(
                      'Блестяще! По шкале ФИПИ это высший балл (от 59 до 68).',
                      'Brilliant! Top FIPI band (59 to 68 points).',
                    )
                  : tr(
                      'Хороший результат! Разбери ошибки для выхода на «5».',
                      'Good effort! Review mistakes to reach Grade 5.',
                    ),
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildScoreRow(tr('1. Аудирование (Задания 1–11):', '1. Listening (Tasks 1–11):'), '${summary.listeningScore}/15'),
                    _buildScoreRow(tr('2. Чтение (Задания 12–19):', '2. Reading (Tasks 12–19):'), '${summary.readingScore}/13'),
                    _buildScoreRow(tr('3. Грамматика и лексика (20–34):', '3. Grammar & Vocab (20–34):'), '${summary.grammarScore}/15'),
                    _buildScoreRow(tr('4. Электронное письмо (35):', '4. Email Writing (Task 35):'), '${summary.emailScore}/10'),
                    _buildScoreRow(tr('5. Говорение (Устная часть 1–3):', '5. Speaking (Parts 1–3):'), '${summary.speakingScore}/15'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(tr('Вернуться в хаб', 'Back to Hub')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildExamView(
    BuildContext context,
    OgeExamInProgress state,
    String Function(String, String) tr,
  ) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          tr('Экзаменационный бланк ОГЭ', 'OGE Official Exam Sheet'),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          tr(
            'Выполняй задания последовательно. В конце нажми "Сдать экзамен".',
            'Complete each section in order, then tap "Submit Exam" at the bottom.',
          ),
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        _buildSectionHeader(tr('Раздел 1: Аудирование (Задания 1–4)', 'Section 1: Listening (Tasks 1–4)')),
        ...state.listeningTasks1_4.map((q) {
          final sel = state.selectedListeningAnswers[q.id];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(q.question, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...List.generate(q.options.length, (idx) {
                    return RadioListTile<int>(
                      dense: true,
                      value: idx,
                      groupValue: sel,
                      title: Text(q.options[idx]),
                      onChanged: (val) {
                        context.read<OgeExamBloc>().add(
                              SelectListeningOptionEvent(
                                questionId: q.id,
                                selectedIndex: val!,
                              ),
                            );
                      },
                    );
                  }),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 20),
        _buildSectionHeader(
          tr(
            'Раздел 2: Чтение (Задания 13–19 True/False/Not Stated)',
            'Section 2: Reading (Tasks 13–19 True/False/Not Stated)',
          ),
        ),
        ...state.readingTrueFalse.map((q) {
          final sel = state.selectedTrueFalse[q.id];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(q.statement, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: ['TRUE', 'FALSE', 'NOT_STATED'].map((choice) {
                      final isChosen = sel == choice;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isChosen ? AppTheme.primaryColor : null,
                              foregroundColor: isChosen ? Colors.white : null,
                            ),
                            onPressed: () {
                              context.read<OgeExamBloc>().add(
                                    SelectTrueFalseEvent(
                                      questionId: q.id,
                                      choice: choice,
                                    ),
                                  );
                            },
                            child: Text(choice, style: const TextStyle(fontSize: 11)),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 24),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.successColor,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onPressed: () {
            context.read<OgeExamBloc>().add(const CompleteExamEvent());
          },
          child: Text(
            tr('Сдать экзамен и получить оценку ОГЭ', 'Submit Exam & Get Score'),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
      ),
    );
  }
}

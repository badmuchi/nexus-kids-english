import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';

class ExamReadinessReportScreen extends StatelessWidget {
  const ExamReadinessReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('Отчет о готовности к ОГЭ и IB', 'OGE & IB Readiness Report')),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: ImmersionModeToggleButton(),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF06B6D4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr('Студент: 13 лет (7–9 класс)', 'Student: Age 13 (Grades 7–9)'),
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tr(
                        'Прогноз ОГЭ: 62 / 68 баллов (Оценка: 5)',
                        'OGE Forecast: 62 / 68 pts (Grade: 5)',
                      ),
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'IB MYP Language Acquisition: Phase 3/4 (Proficient)',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                tr('Разбивка по разделам ОГЭ (ФИПИ):', 'OGE Section Breakdown:'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildSectionProgress(tr('1. Аудирование (Задания 1–11)', '1. Listening (Tasks 1–11)'), 13, 15, AppTheme.primaryColor),
              _buildSectionProgress(tr('2. Чтение (Задания 12–19)', '2. Reading (Tasks 12–19)'), 12, 13, AppTheme.secondaryColor),
              _buildSectionProgress(tr('3. Грамматика и лексика (20–34)', '3. Grammar & Vocab (20–34)'), 14, 15, const Color(0xFF10B981)),
              _buildSectionProgress(tr('4. Электронное письмо (35)', '4. Email Writing (Task 35)'), 10, 10, const Color(0xFF8B5CF6)),
              _buildSectionProgress(tr('5. Устная часть (1–3)', '5. Speaking (Parts 1–3)'), 13, 15, AppTheme.accentColor),
              const SizedBox(height: 24),
              Text(
                tr('Критерии IB MYP (Criteria A–D):', 'IB MYP Criteria (A–D):'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildSectionProgress(tr('Criterion A: Listening (Аудирование)', 'Criterion A: Listening'), 6, 8, AppTheme.primaryColor),
              _buildSectionProgress(tr('Criterion B: Reading (Чтение мультимодальных текстов)', 'Criterion B: Reading Multimodal Texts'), 7, 8, AppTheme.secondaryColor),
              _buildSectionProgress(tr('Criterion C: Speaking (Устная интеракция)', 'Criterion C: Oral Interaction'), 6, 8, const Color(0xFF10B981)),
              _buildSectionProgress(tr('Criterion D: Writing (Письменная речь и связки)', 'Criterion D: Writing & Cohesion'), 7, 8, const Color(0xFF8B5CF6)),
              const SizedBox(height: 24),
              Card(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.tips_and_updates, color: AppTheme.accentColor),
                          const SizedBox(width: 8),
                          Text(
                            tr('Рекомендация репетитора / ИИ-куратора:', 'Tutor / AI Coach Advice:'),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        tr(
                          'Подросток демонстрирует твердый уровень B1. Основное внимание перед экзаменом рекомендуется уделить точности соблюдения тайминга в устной части (диалог-расспрос без пауз дольше 5 сек) и закреплению отрицательных приставок un-/dis-/im- в блоке словообразования.',
                          'Solid B1 trajectory. Focus on speaking pacing (40s Q&A without long pauses) and negative prefixes (un-/dis-/im-) in word formation.',
                        ),
                        style: const TextStyle(fontSize: 13, height: 1.45),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionProgress(String title, int current, int max, Color color) {
    final frac = current / max;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
                Text('$current / $max', style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: frac,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ],
        ),
      ),
    );
  }
}

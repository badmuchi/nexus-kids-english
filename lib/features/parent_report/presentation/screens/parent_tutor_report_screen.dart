import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:printing/printing.dart';
import '../../../../core/settings/immersion_mode_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../ib_portfolio/presentation/ib_portfolio_bloc.dart';
import '../../../ib_portfolio/presentation/ib_portfolio_state.dart';
import '../../../mistakes/presentation/mistakes_bloc.dart';
import '../../../mistakes/presentation/mistakes_state.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_progress_bloc.dart';
import '../../../sparky_progress/presentation/sparky_progress_state.dart';
import '../../domain/services/pdf_report_generator.dart';

class ParentTutorReportScreen extends StatelessWidget {
  const ParentTutorReportScreen({super.key});

  Future<void> _exportPdfReport(
    BuildContext context, {
    required int activeMistakesCount,
    required int resolvedMistakesCount,
    required int ibTotal,
    required int ibGrade,
  }) async {
    const generator = PdfReportGenerator();
    await Printing.layoutPdf(
      name: 'English_Progress_Report.pdf',
      onLayout: (format) => generator.generateAcademicReport(
        activeMistakesCount: activeMistakesCount,
        resolvedMistakesCount: resolvedMistakesCount,
        ibTotalScore: ibTotal,
        ibGrade: ibGrade,
        ogeEstimatedScore: 58,
        studentName: 'Ученик (13 лет)',
      ),
    );
  }

  void _copyReportToClipboard(
    BuildContext context, {
    required int activeMistakesCount,
    required int resolvedMistakesCount,
    required int ibTotal,
    required int ibGrade,
  }) {
    final tr = ImmersionModeController.instance.tr;
    final report = StringBuffer();
    report.writeln('📋 ОТЧЕТ ОБ УСПЕВАЕМОСТИ УЧЕНИКА (13 ЛЕТ • ENGLISH FOR CHILDREN)');
    report.writeln('Дата формирования: ${DateTime.now().day}.${DateTime.now().month}.${DateTime.now().year}');
    report.writeln('');
    report.writeln('1. ПОДГОТОВКА К ОГЭ (7–9 КЛАССЫ):');
    report.writeln('   • Прогноз готовности: ~58/68 баллов (уверенная оценка «4», порог «5»)');
    report.writeln('   • Тетрадь ошибок: $activeMistakesCount на контроле, $resolvedMistakesCount успешно закреплено');
    report.writeln('   • Устная часть: темп чтения 110 WPM (норма 100–120), клише вступительные и финальные освоены');
    report.writeln('');
    report.writeln('2. ПРОГРАММА INTERNATIONAL BACCALAUREATE (IB MYP):');
    report.writeln('   • Итоговый балл: $ibTotal / 32');
    report.writeln('   • Текущая оценка IB: Grade $ibGrade (Very Good)');
    report.writeln('');
    report.writeln('3. РЕКОМЕНДАЦИИ К СЛЕДУЮЩЕМУ ЗАНЯТИЮ С РЕПЕТИТОРОМ:');
    report.writeln('   • Грамматика: закрепить Conditionals Type 2 и видо-временные формы Past Simple.');
    report.writeln('   • Устная часть: диалог-расспрос (Задание 2) — тренировка формулирования развернутых ответов за 40 сек.');
    report.writeln('   • IB эссе: расширить использование академических связок (consequently, furthermore).');

    Clipboard.setData(ClipboardData(text: report.toString()));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          tr(
            'Отчет скопирован в буфер обмена! Готов для отправки в Telegram/WhatsApp.',
            'Report copied to clipboard! Ready to share with your tutor/parent.',
          ),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('Отчет для родителей и репетитора', 'Parent & Tutor Report')),
          actions: [
            const ImmersionModeToggleButton(),
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              tooltip: tr('Экспорт в PDF', 'Export PDF'),
              onPressed: () {
                final mistakesState = context.read<MistakesBloc>().state;
                final ibState = context.read<IbPortfolioBloc>().state;

                int activeMistakes = 3;
                int resolvedMistakes = 0;
                if (mistakesState is MistakesLoaded) {
                  activeMistakes = mistakesState.activeCount;
                  resolvedMistakes = mistakesState.resolvedCount;
                }

                int ibTotal = 26;
                int ibGrade = 6;
                if (ibState is IbPortfolioLoaded) {
                  ibTotal = ibState.summary.totalOutOf32;
                  ibGrade = ibState.summary.ibFinalGrade;
                }

                _exportPdfReport(
                  context,
                  activeMistakesCount: activeMistakes,
                  resolvedMistakesCount: resolvedMistakes,
                  ibTotal: ibTotal,
                  ibGrade: ibGrade,
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<MistakesBloc, MistakesState>(
          builder: (context, mistakesState) {
            return BlocBuilder<IbPortfolioBloc, IbPortfolioState>(
              builder: (context, ibState) {
                int activeMistakes = 3;
                int resolvedMistakes = 0;
                if (mistakesState is MistakesLoaded) {
                  activeMistakes = mistakesState.activeCount;
                  resolvedMistakes = mistakesState.resolvedCount;
                }

                int ibTotal = 26;
                int ibGrade = 6;
                if (ibState is IbPortfolioLoaded) {
                  ibTotal = ibState.summary.totalOutOf32;
                  ibGrade = ibState.summary.ibFinalGrade;
                }

                final sparkyState = context.watch<SparkyProgressBloc>().state;
                final sparkyStats = sparkyState is SparkyProgressLoaded
                    ? sparkyState.bundle.stats
                    : null;

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeroHeader(ibTotal: ibTotal, ibGrade: ibGrade, tr: tr),
                      const SizedBox(height: 16),
                      _buildKpiMetrics(
                        activeMistakes: activeMistakes,
                        resolvedMistakes: resolvedMistakes,
                        ibTotal: ibTotal,
                        tr: tr,
                      ),
                      if (sparkyStats != null) ...[
                        const SizedBox(height: 16),
                        _buildDriftActivityCard(sparkyStats, tr),
                      ],
                      const SizedBox(height: 16),
                      _buildStrengthsCard(tr),
                      const SizedBox(height: 16),
                      _buildFocusAreasCard(tr),
                      const SizedBox(height: 16),
                      _buildTutorRecommendationsCard(tr),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        icon: const Icon(Icons.picture_as_pdf),
                        label: Text(
                          tr(
                            '📄 Экспорт официального табеля в PDF',
                            '📄 Export Official Report PDF',
                          ),
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        onPressed: () => _exportPdfReport(
                          context,
                          activeMistakesCount: activeMistakes,
                          resolvedMistakesCount: resolvedMistakes,
                          ibTotal: ibTotal,
                          ibGrade: ibGrade,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryColor,
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        icon: const Icon(Icons.copy_all),
                        label: Text(
                          tr(
                            'Скопировать текст для мессенджера',
                            'Copy Summary to Clipboard',
                          ),
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        onPressed: () => _copyReportToClipboard(
                          context,
                          activeMistakesCount: activeMistakes,
                          resolvedMistakesCount: resolvedMistakes,
                          ibTotal: ibTotal,
                          ibGrade: ibGrade,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildDriftActivityCard(
    SparkyStatsEntity stats,
    String Function(String, String) tr,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr(
                '🦊 Активность в приложении (сохранено в Drift)',
                '🦊 App Activity (Persisted in Drift)',
              ),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                Chip(label: Text('${tr('Уровень', 'Level')}: Lv.${stats.level} (${stats.xp} XP)')),
                Chip(label: Text('${tr('Стрик', 'Streak')}: ${stats.streakDays} ${tr('дн.', 'd')}')),
                Chip(label: Text('${tr('Записи голоса', 'Voice takes')}: ${stats.voiceRecordingsCount}')),
                Chip(label: Text('${tr('Дуэли со Спарки', 'Sparky Duels')}: ${stats.duelsWon}/${stats.duelsPlayed}')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroHeader({
    required int ibTotal,
    required int ibGrade,
    required String Function(String, String) tr,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.12),
                  child: const Icon(Icons.school, color: AppTheme.primaryColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr('Сводный табель прогресса', 'Academic Progress Report'),
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        tr(
                          '13 лет • Программа 7–9 классов + IB MYP',
                          'Age 13 • Grades 7–9 OGE + IB MYP',
                        ),
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildScoreBadge(
                  tr('Прогноз ОГЭ', 'OGE Forecast'),
                  tr('58 / 68 (Оценка 4/5)', '58 / 68 (Grade 4/5)'),
                  Colors.indigo,
                ),
                _buildScoreBadge('IB MYP Phase 3/4', '$ibTotal/32 (Grade $ibGrade)', Colors.teal),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBadge(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildKpiMetrics({
    required int activeMistakes,
    required int resolvedMistakes,
    required int ibTotal,
    required String Function(String, String) tr,
  }) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricTile(
            title: tr('Темп речи', 'Speech Pace'),
            value: '110 WPM',
            subtitle: tr('Идеал ФИПИ', 'Target range'),
            color: Colors.green,
            icon: Icons.speed,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: tr('Ошибок в работе', 'Active Mistakes'),
            value: '$activeMistakes',
            subtitle: tr('На контроле', 'In progress'),
            color: Colors.deepOrange,
            icon: Icons.assignment_late,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: tr('Закреплено', 'Mastered'),
            value: '$resolvedMistakes',
            subtitle: tr('3/3 стрики 🔥', '3/3 streaks 🔥'),
            color: Colors.amber.shade800,
            icon: Icons.local_fire_department,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile({
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87)),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildStrengthsCard(String Function(String, String) tr) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.thumb_up, color: Colors.green, size: 20),
                const SizedBox(width: 8),
                Text(
                  tr('Сильные стороны (Strengths)', 'Strengths'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              tr(
                '• Задание 35 (Email): безошибочное соблюдение структуры и подсчета 100–120 слов.',
                '• Task 35 (Email): accurate structure and 100–120 word count discipline.',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '• Устная часть: быстрое включение с обязательными клише ОГЭ без запинок.',
                '• Speaking: smooth opening and closing transitions with target clichés.',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '• Словарный запас: высокая плотность связок (furthermore, in addition).',
                '• Vocabulary: consistent use of academic cohesive devices (furthermore, in addition).',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusAreasCard(String Function(String, String) tr) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.flag, color: Colors.deepOrange, size: 20),
                const SizedBox(width: 8),
                Text(
                  tr('Зоны роста (Focus Areas)', 'Focus Areas'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              tr(
                '• Грамматика 20–28: различия Past Simple и Past Participle в неправильных глаголах.',
                '• Grammar 20–28: Past Simple vs. Past Participle in irregular verbs.',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '• Словообразование 29–34: выбор отрицательных приставок (im- vs un-).',
                '• Word Formation 29–34: negative prefixes (im- vs. un-).',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '• Диалог 40 сек: раскрытие второго предложения без пауз раздумий.',
                '• 40s Q&A: expanding the second sentence smoothly without pauses.',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTutorRecommendationsCard(String Function(String, String) tr) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      color: AppTheme.accentColor.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb, color: Colors.brown, size: 20),
                const SizedBox(width: 8),
                Text(
                  tr('План к следующему уроку с репетитором', 'Next Tutor Session Plan'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.brown),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              tr(
                '1. Блиц-разминка на 10 минут по Тетради ошибок (активные 3 карточки).',
                '1. 10-min warm-up via Mistake Notebook blitz.',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '2. Устный диалог: 6 вопросов ассистента с таймером 40 секунд на каждый.',
                '2. Speaking dialogue: 6 assistant questions with 40s timer each.',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tr(
                '3. Обсуждение IB Global Context: этика искусственного интеллекта и авторские права.',
                '3. IB Global Context discussion: AI ethics and creative authorship.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

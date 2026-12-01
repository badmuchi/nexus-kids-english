import 'dart:async';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/home_nav_button.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../ib_myp/domain/services/cohesive_devices_analyzer.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';

class OgeEmailScreen extends StatefulWidget {
  const OgeEmailScreen({super.key});

  @override
  State<OgeEmailScreen> createState() => _OgeEmailScreenState();
}

class _OgeEmailScreenState extends State<OgeEmailScreen> {
  static const _draftId = 'oge_email_ben';
  final _emailController = TextEditingController();
  final _analyzer = const CohesiveDevicesAnalyzer();
  int _wordCount = 0;
  bool _showSampleAnswer = false;
  bool _draftLoaded = false;
  Timer? _autoSaveTimer;
  WritingAnalysisResult? _analysis;
  Map<String, int> _repeatedWords = const {};
  EmailStructureCheck _structure = const EmailStructureCheck(
    hasGreeting: false,
    hasThanks: false,
    hasFutureContact: false,
    hasSignOff: false,
  );

  final String _letterPrompt =
      "...In our school, they are launching new after-school clubs this semester, and I've decided to join the AI and robotics club. How do you usually spend your free time after classes? What sports or clubs are popular among your classmates, and why? What new hobby would you like to try in the future?...\n\nWrite an email to Ben. In your email:\n• Answer his 3 questions;\n• Ask 0 questions (in OGE you only answer questions);\n• Write 100–120 words (acceptable 90–132 words).";

  final String _sampleAnswer =
      "Dear Ben,\n\nThanks a lot for your email! It was great to hear from you again.\n\nIn your message you asked me about my free time. Usually after classes, I do my homework and then ride my bicycle or read sci-fi books in the park.\n\nAt our school, basketball and the chess club are very popular. My classmates love basketball because it keeps them energetic, while chess helps them improve logic and concentration.\n\nAs for a new hobby, in the future I would really love to try 3D graphic design, because I want to create my own indie video games one day.\n\nI need to do my project now. Write back soon!\n\nBest wishes,\nAlex";

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_updateWordCount);
    _loadDraft();
  }

  Future<void> _loadDraft() async {
    try {
      final db = context.read<AppDatabase>();
      final row = await db.getWritingDraft(_draftId);
      if (row != null && row.content.isNotEmpty && mounted) {
        _emailController.text = row.content;
        _draftLoaded = true;
      }
    } catch (_) {}
  }

  Future<void> _persistDraft() async {
    try {
      final db = context.read<AppDatabase>();
      await db.upsertWritingDraft(
        WritingDraftsCompanion(
          id: const Value(_draftId),
          mode: const Value('OGE_EMAIL'),
          title: const Value('OGE Task 35: Email to Ben'),
          content: Value(_emailController.text),
          wordCount: Value(_wordCount),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } catch (_) {}
  }

  void _updateWordCount() {
    final text = _emailController.text.trim();
    final analysis = _analyzer.analyze(text);
    final repeated = _analyzer.findRepeatedWords(text);
    final structure = _analyzer.evaluateOgeEmailStructure(text);
    setState(() {
      _wordCount = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
      _analysis = analysis;
      _repeatedWords = repeated;
      _structure = structure;
    });
    if (_draftLoaded || text.isNotEmpty) {
      _autoSaveTimer?.cancel();
      _autoSaveTimer = Timer(const Duration(milliseconds: 800), _persistDraft);
    }
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCountValid = _wordCount >= 90 && _wordCount <= 132;
    final isTooShort = _wordCount > 0 && _wordCount < 90;
    final isTooLong = _wordCount > 132;

    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('ОГЭ • Задание 35: Электронное письмо', 'OGE • Task 35: Friend Email')),
          actions: [
            const HomeNavButton(),
            const ImmersionModeToggleButton(),
            TextButton.icon(
              icon: Icon(
                _showSampleAnswer ? Icons.edit_note : Icons.visibility_outlined,
                color: AppTheme.primaryColor,
              ),
              label: Text(
                _showSampleAnswer
                    ? tr('Мой текст', 'My Draft')
                    : tr('Эталон (10/10)', 'Model (10/10)'),
              ),
              onPressed: () => setState(() => _showSampleAnswer = !_showSampleAnswer),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.mail_outline, color: AppTheme.primaryColor, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            tr('Письмо-стимул от друга Ben (UK):', 'Prompt Email from Ben (UK):'),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _letterPrompt,
                        style: const TextStyle(fontSize: 14, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (_showSampleAnswer) ...[
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppTheme.successColor, width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.check_circle, color: AppTheme.successColor),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                tr(
                                  'Идеальный эталон ответа на максимум баллов:',
                                  'Model 10/10 Email Sample:',
                                ),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SelectableText(
                          _sampleAnswer,
                          style: const TextStyle(fontSize: 15, height: 1.6),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          tr(
                            'Объем эталона: 108 слов (идеально попадает в норматив 100-120 слов).',
                            'Word count: 108 words (right inside the 100–120 target).',
                          ),
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      tr('Твой ответ:', 'Your Reply:'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isCountValid
                            ? AppTheme.successColor.withValues(alpha: 0.1)
                            : (isTooShort || isTooLong
                                ? AppTheme.errorColor.withValues(alpha: 0.1)
                                : Colors.grey.shade100),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isCountValid
                              ? AppTheme.successColor
                              : (isTooShort || isTooLong ? AppTheme.errorColor : Colors.grey.shade300),
                        ),
                      ),
                      child: Text(
                        '$_wordCount / 100–120 ${tr('слов', 'words')}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isCountValid
                              ? AppTheme.successColor
                              : (isTooShort || isTooLong ? AppTheme.errorColor : Colors.black87),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (isTooShort)
                  Text(
                    tr(
                      '⚠️ Внимание: менее 90 слов на ОГЭ не проверяются (0 баллов)! Добавь подробностей.',
                      '⚠️ Under 90 words scores 0 on the exam! Add more details.',
                    ),
                    style: const TextStyle(color: AppTheme.errorColor, fontSize: 12),
                  ),
                if (isTooLong)
                  Text(
                    tr(
                      '⚠️ Внимание: более 132 слов! Эксперт отсчитает ровно 120 слов, а концовка будет отрезана.',
                      '⚠️ Over 132 words! Examiners cut off everything past word 120.',
                    ),
                    style: const TextStyle(color: AppTheme.errorColor, fontSize: 12),
                  ),
                const SizedBox(height: 12),
                TextField(
                  controller: _emailController,
                  maxLines: 12,
                  decoration: const InputDecoration(
                    hintText: 'Dear Ben,\n\nThanks for your email!...\n\nBest wishes,\nAlex',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.save_rounded),
                    label: Text(tr('Сохранить черновик (+15 XP)', 'Save Draft (+15 XP)')),
                    onPressed: () async {
                      await _persistDraft();
                      if (!context.mounted) return;
                      reportSparkyActivity(
                        context,
                        activityType: SparkyActivityType.taskCompleted,
                        xpEarned: 15,
                        studyMinutes: 4,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            tr('Черновик письма сохранён!', 'Email draft saved!'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (_analysis != null && _wordCount > 0) ...[
                  const SizedBox(height: 14),
                  Card(
                    color: AppTheme.primaryColor.withValues(alpha: 0.06),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr('🧠 Умный разбор стиля:', '🧠 Smart Writing Check:'),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tr(
                              'Связующие слова: ${_analysis!.foundDevices.isEmpty ? "пока 0 (добавь and, because, however)" : _analysis!.foundDevices.map((d) => d.phrase).join(", ")}',
                              'Cohesive linkers: ${_analysis!.foundDevices.isEmpty ? "none yet (try however, because, moreover)" : _analysis!.foundDevices.map((d) => d.phrase).join(", ")}',
                            ),
                            style: const TextStyle(fontSize: 12),
                          ),
                          if (_repeatedWords.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              tr(
                                'Повторы (подбери синонимы): ${_repeatedWords.entries.map((e) => "${e.key} (${e.value}x)").join(", ")}',
                                'Word repetitions (try synonyms): ${_repeatedWords.entries.map((e) => "${e.key} (${e.value}x)").join(", ")}',
                              ),
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.accentColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Text(
                  tr('Чек-лист критериев ОГЭ:', 'OGE Rubric Checklist:'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),
                _buildChecklistItem(
                  tr(
                    '1. Неформальное обращение (Dear Ben, / Hello Ben,) на отдельной строке.',
                    '1. Informal greeting (Dear Ben, / Hello Ben,) on its own line.',
                  ),
                  checked: _structure.hasGreeting,
                ),
                _buildChecklistItem(
                  tr(
                    '2. Благодарность за полученное письмо в начале.',
                    '2. Thank Ben for his email in the opening paragraph.',
                  ),
                  checked: _structure.hasThanks,
                ),
                _buildChecklistItem(
                  tr(
                    '3. Полные развернутые ответы на ВСЕ 3 вопроса Бена.',
                    '3. Clear, complete answers to ALL 3 questions.',
                  ),
                  checked: isCountValid,
                ),
                _buildChecklistItem(
                  tr(
                    '4. Ссылка на будущие контакты (Write back soon!).',
                    '4. Reference to future contact (Write back soon!).',
                  ),
                  checked: _structure.hasFutureContact,
                ),
                _buildChecklistItem(
                  tr(
                    '5. Прощальная фраза (Best wishes,) и только имя на новой строке БЕЗ точки.',
                    '5. Sign-off (Best wishes,) + your first name only, NO period.',
                  ),
                  checked: _structure.hasSignOff,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChecklistItem(String text, {bool checked = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            checked ? Icons.check_box : Icons.check_box_outline_blank,
            size: 18,
            color: checked ? AppTheme.successColor : AppTheme.primaryColor,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13, height: 1.4))),
        ],
      ),
    );
  }
}

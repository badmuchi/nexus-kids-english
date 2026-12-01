import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/settings/immersion_mode_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../domain/entities/mistake_entity.dart';
import '../mistakes_bloc.dart';
import '../mistakes_event.dart';
import '../mistakes_state.dart';
import 'mistakes_blitz_screen.dart';

class MistakesScreen extends StatefulWidget {
  const MistakesScreen({super.key});

  @override
  State<MistakesScreen> createState() => _MistakesScreenState();
}

class _MistakesScreenState extends State<MistakesScreen> {
  int _selectedFilter = 0;

  @override
  void initState() {
    super.initState();
    context.read<MistakesBloc>().add(const LoadMistakes());
  }

  void _openAddMistakeDialog() {
    final tr = ImmersionModeController.instance.tr;
    final formKey = GlobalKey<FormState>();
    String taskType = 'GRAMMAR';
    String prompt = '';
    String wrong = '';
    String correct = '';
    String explanation = '';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(tr('Зафиксировать ошибку', 'Log New Mistake')),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        value: taskType,
                        decoration: InputDecoration(labelText: tr('Раздел', 'Section')),
                        items: [
                          DropdownMenuItem(value: 'GRAMMAR', child: Text(tr('Грамматика 20–28', 'Grammar 20–28'))),
                          DropdownMenuItem(value: 'WORD_FORMATION', child: Text(tr('Словообразование 29–34', 'Word Formation 29–34'))),
                          DropdownMenuItem(value: 'LISTENING', child: Text(tr('Аудирование', 'Listening'))),
                          DropdownMenuItem(value: 'READING', child: Text(tr('Чтение', 'Reading'))),
                        ],
                        onChanged: (v) => setDialogState(() => taskType = v!),
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: tr('Предложение / Задание', 'Sentence / Prompt')),
                        onSaved: (v) => prompt = v ?? '',
                        validator: (v) => v == null || v.isEmpty ? tr('Заполните поле', 'Required') : null,
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: tr('Ошибочный ответ', 'Your Wrong Answer')),
                        onSaved: (v) => wrong = v ?? '',
                        validator: (v) => v == null || v.isEmpty ? tr('Заполните поле', 'Required') : null,
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: tr('Правильный ответ', 'Correct Answer')),
                        onSaved: (v) => correct = v ?? '',
                        validator: (v) => v == null || v.isEmpty ? tr('Заполните поле', 'Required') : null,
                      ),
                      TextFormField(
                        decoration: InputDecoration(labelText: tr('Объяснение правила', 'Rule Explanation')),
                        onSaved: (v) => explanation = v ?? '',
                        validator: (v) => v == null || v.isEmpty ? tr('Заполните поле', 'Required') : null,
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(tr('Отмена', 'Cancel')),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      context.read<MistakesBloc>().add(
                            AddManualMistake(
                              id: 'mst_manual_${DateTime.now().millisecondsSinceEpoch}',
                              taskType: taskType,
                              prompt: prompt,
                              wrongAnswer: wrong,
                              correctAnswer: correct,
                              explanation: explanation,
                            ),
                          );
                      Navigator.pop(ctx);
                    }
                  },
                  child: Text(tr('Сохранить', 'Save')),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('Умная тетрадь ошибок', 'Smart Mistake Notebook')),
          actions: [
            const ImmersionModeToggleButton(),
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: tr('Добавить ошибку вручную', 'Add mistake manually'),
              onPressed: _openAddMistakeDialog,
            ),
          ],
        ),
        body: BlocBuilder<MistakesBloc, MistakesState>(
          builder: (context, state) {
            if (state is MistakesLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is MistakesError) {
              return Center(child: Text('${tr('Ошибка', 'Error')}: ${state.message}'));
            }
            if (state is MistakesLoaded) {
              final displayList = _getFilteredList(state);
              return Column(
                children: [
                  _buildSummaryHeader(state, tr),
                  _buildFilterChips(tr),
                  Expanded(
                    child: displayList.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.done_all, size: 64, color: Colors.green),
                                const SizedBox(height: 12),
                                Text(
                                  tr('Нет ошибок в этой категории!', 'No mistakes in this category!'),
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: displayList.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (ctx, index) {
                              return _buildMistakeCard(displayList[index], englishOnly, tr);
                            },
                          ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
        bottomNavigationBar: BlocBuilder<MistakesBloc, MistakesState>(
          builder: (context, state) {
            if (state is MistakesLoaded && state.unresolvedMistakes.isNotEmpty) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentColor,
                    foregroundColor: Colors.black87,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.flash_on, color: Colors.black87),
                  label: Text(
                    '⚡ ${tr('Запустить Блиц-исправление', 'Start Mistake Blitz')} (${state.unresolvedMistakes.length})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MistakesBlitzScreen(
                          mistakesToPractice: state.unresolvedMistakes,
                        ),
                      ),
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  List<MistakeEntity> _getFilteredList(MistakesLoaded state) {
    switch (_selectedFilter) {
      case 0:
        return state.unresolvedMistakes;
      case 1:
        return state.allMistakes;
      case 2:
        return state.allMistakes.where((m) => m.isResolved).toList();
      default:
        return state.unresolvedMistakes;
    }
  }

  Widget _buildSummaryHeader(MistakesLoaded state, String Function(String, String) tr) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: AppTheme.primaryColor.withValues(alpha: 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildMetricItem(tr('На контроле', 'Active'), '${state.activeCount}', Colors.deepOrange),
          _buildMetricItem(tr('Закреплено', 'Mastered'), '${state.resolvedCount}', Colors.green),
          _buildMetricItem(tr('Всего', 'Total'), '${state.allMistakes.length}', AppTheme.primaryColor),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }

  Widget _buildFilterChips(String Function(String, String) tr) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          ChoiceChip(
            label: Text(tr('На контроле', 'Active')),
            selected: _selectedFilter == 0,
            onSelected: (s) => setState(() => _selectedFilter = 0),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: Text(tr('Все ошибки', 'All')),
            selected: _selectedFilter == 1,
            onSelected: (s) => setState(() => _selectedFilter = 1),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: Text(tr('Закрепленные', 'Mastered')),
            selected: _selectedFilter == 2,
            onSelected: (s) => setState(() => _selectedFilter = 2),
          ),
        ],
      ),
    );
  }

  Widget _buildMistakeCard(
    MistakeEntity m,
    bool englishOnly,
    String Function(String, String) tr,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    m.taskType,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
                const Spacer(),
                if (m.isResolved)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tr('Закреплено (3/3 🔥)', 'Mastered (3/3 🔥)'),
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  )
                else
                  Row(
                    children: [
                      Text('${tr('Стрик', 'Streak')}: ', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(
                        '${m.masteryStreak}/3 🔥',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.orange),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              m.prompt,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.close, color: Colors.red, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${tr('Было', 'Wrong')}: ${m.wrongAnswer}',
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w500, fontSize: 13),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.check, color: Colors.green, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${tr('Верно', 'Correct')}: ${m.correctAnswer}',
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ],
            ),
            if (!englishOnly) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        m.explanation,
                        style: const TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

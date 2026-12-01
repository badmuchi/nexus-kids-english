import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/home_nav_button.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';
import '../../domain/entities/srs_card_entity.dart';
import '../../domain/repositories/srs_repository.dart';
import '../srs_bloc.dart';
import '../srs_event.dart';

class VocabImportScreen extends StatefulWidget {
  const VocabImportScreen({super.key});

  @override
  State<VocabImportScreen> createState() => _VocabImportScreenState();
}

class _VocabImportScreenState extends State<VocabImportScreen> {
  final _inputController = TextEditingController();
  final _categoryController = TextEditingController(text: 'Custom_Pack');
  List<SrsCardEntity> _previewCards = const [];
  String? _parseError;
  bool _isSaving = false;

  static const String _sampleTemplate =
      'resilient ; стойкий, гибкий ; /rɪˈzɪl.i.ənt/ ; B1 ; Teens stay resilient when learning new skills.\n'
      'hypothesis ; гипотеза ; /haɪˈpɒθ.ə.sɪs/ ; B2 ; Let us test this hypothesis in the science lab.';

  @override
  void dispose() {
    _inputController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _parseInput() {
    final text = _inputController.text.trim();
    if (text.isEmpty) {
      setState(() {
        _previewCards = const [];
        _parseError = null;
      });
      return;
    }

    final category = _categoryController.text.trim().isEmpty
        ? 'Custom_Pack'
        : _categoryController.text.trim();
    final now = DateTime.now();

    try {
      if (text.startsWith('[')) {
        final decoded = jsonDecode(text) as List;
        final cards = <SrsCardEntity>[];
        for (var i = 0; i < decoded.length; i++) {
          final map = decoded[i] as Map<String, dynamic>;
          final front = (map['frontEnglish'] as String? ?? '').trim();
          final back = (map['backRussian'] as String? ?? '').trim();
          if (front.isEmpty || back.isEmpty) continue;
          cards.add(
            SrsCardEntity(
              id: (map['id'] as String?) ??
                  'custom_${now.millisecondsSinceEpoch}_$i',
              frontEnglish: front,
              backRussian: back,
              transcriptionIpa: map['transcriptionIpa'] as String?,
              level: (map['level'] as String?) ?? 'B1',
              category: (map['category'] as String?) ?? category,
              exampleSentence: map['exampleSentence'] as String?,
              exampleTranslation: map['exampleTranslation'] as String?,
              dueAt: now,
            ),
          );
        }
        setState(() {
          _previewCards = cards;
          _parseError = cards.isEmpty ? 'No valid cards found in JSON.' : null;
        });
        return;
      }

      final lines = text.split('\n');
      final cards = <SrsCardEntity>[];
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i].trim();
        if (line.isEmpty || line.startsWith('#')) continue;
        final parts = line.contains('\t')
            ? line.split('\t')
            : line.contains(';')
                ? line.split(';')
                : line.split(' - ');
        if (parts.length < 2) continue;
        final front = parts[0].trim();
        final back = parts[1].trim();
        if (front.isEmpty || back.isEmpty) continue;

        cards.add(
          SrsCardEntity(
            id: 'custom_${front.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}_${now.millisecondsSinceEpoch}_$i',
            frontEnglish: front,
            backRussian: back,
            transcriptionIpa: parts.length > 2 && parts[2].trim().isNotEmpty
                ? parts[2].trim()
                : null,
            level: parts.length > 3 && parts[3].trim().isNotEmpty
                ? parts[3].trim()
                : 'B1',
            category: category,
            exampleSentence: parts.length > 4 && parts[4].trim().isNotEmpty
                ? parts[4].trim()
                : null,
            dueAt: now,
          ),
        );
      }

      setState(() {
        _previewCards = cards;
        _parseError = cards.isEmpty
            ? 'Формат строки: word ; перевод [; /ipa/ ; B1 ; Example sentence]'
            : null;
      });
    } catch (e) {
      setState(() {
        _previewCards = const [];
        _parseError = 'Ошибка парсинга: $e';
      });
    }
  }

  Future<void> _saveCards() async {
    if (_previewCards.isEmpty || _isSaving) return;
    setState(() => _isSaving = true);
    final repo = context.read<SrsRepository>();
    var savedCount = 0;
    for (final card in _previewCards) {
      final res = await repo.addCard(card);
      if (res.isSuccess) savedCount++;
    }
    if (!mounted) return;
    context.read<SrsBloc>().add(const LoadDueCardsEvent());
    reportSparkyActivity(
      context,
      activityType: SparkyActivityType.taskCompleted,
      xpEarned: (savedCount * 5).clamp(5, 40),
      studyMinutes: 2,
    );
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('✅ Добавлено карточек в SRS: $savedCount')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('Импорт слов в SRS', 'Import SRS Cards')),
          actions: const [
            HomeNavButton(),
            ImmersionModeToggleButton(),
            SizedBox(width: 8),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(
                        'Вставь слова построчно или JSON-массивом:',
                        'Paste words line-by-line or as a JSON array:',
                      ),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tr(
                        'Формат строки: слово ; перевод ; /ipa/ ; B1 ; Пример предложения\nТакже поддерживаются разделители Tab и " - ".',
                        'Line format: word ; translation ; /ipa/ ; B1 ; Example sentence\nTab and " - " separators are also supported.',
                      ),
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      icon: const Icon(Icons.auto_fix_high, size: 16),
                      label: Text(tr('Подставить пример', 'Insert sample')),
                      onPressed: () {
                        _inputController.text = _sampleTemplate;
                        _parseInput();
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _categoryController,
              decoration: InputDecoration(
                labelText: tr('Категория / Тег', 'Category / Tag'),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _inputController,
              maxLines: 8,
              onChanged: (_) => _parseInput(),
              decoration: const InputDecoration(
                hintText: 'curious ; любознательный ; /ˈkjʊə.ri.əs/ ; B1 ; Stay curious!',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            if (_parseError != null) ...[
              const SizedBox(height: 10),
              Text(
                _parseError!,
                style: const TextStyle(color: AppTheme.errorColor, fontSize: 13),
              ),
            ],
            const SizedBox(height: 16),
            if (_previewCards.isNotEmpty) ...[
              Text(
                tr(
                  'Предпросмотр (${_previewCards.length}):',
                  'Preview (${_previewCards.length}):',
                ),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ..._previewCards.take(8).map(
                    (c) => ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 14,
                        child: Text(c.level, style: const TextStyle(fontSize: 10)),
                      ),
                      title: Text('${c.frontEnglish} — ${c.backRussian}'),
                      subtitle: c.exampleSentence != null
                          ? Text(c.exampleSentence!, maxLines: 1, overflow: TextOverflow.ellipsis)
                          : null,
                    ),
                  ),
              const SizedBox(height: 16),
              FilledButton.icon(
                icon: const Icon(Icons.playlist_add_check_rounded),
                label: Text(
                  _isSaving
                      ? tr('Сохраняю...', 'Saving...')
                      : tr(
                          'Добавить ${_previewCards.length} карт. в SRS',
                          'Save ${_previewCards.length} Cards to SRS',
                        ),
                ),
                onPressed: _isSaving ? null : _saveCards,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

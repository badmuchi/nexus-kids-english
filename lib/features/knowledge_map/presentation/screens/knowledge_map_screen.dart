import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/home_nav_button.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../mistakes/presentation/mistakes_bloc.dart';
import '../../../mistakes/presentation/mistakes_state.dart';
import '../../../oge_trainer/presentation/oge_bloc.dart';
import '../../../oge_trainer/presentation/oge_event.dart';
import '../../../oge_trainer/presentation/screens/oge_grammar_screen.dart';
import '../../../oge_trainer/presentation/screens/oge_word_formation_screen.dart';
import '../../../srs/presentation/srs_bloc.dart';
import '../../../srs/presentation/srs_event.dart';
import '../../../srs/presentation/srs_screen.dart';
import '../../domain/entities/knowledge_node_entity.dart';
import '../knowledge_map_bloc.dart';
import '../knowledge_map_event.dart';
import '../knowledge_map_state.dart';

class KnowledgeMapScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const KnowledgeMapScreen({super.key, required this.audioService});

  @override
  State<KnowledgeMapScreen> createState() => _KnowledgeMapScreenState();
}

class _KnowledgeMapScreenState extends State<KnowledgeMapScreen> {
  @override
  void initState() {
    super.initState();
    _syncMap();
  }

  void _syncMap() {
    final mistakesState = context.read<MistakesBloc>().state;
    final activeMistakes = mistakesState is MistakesLoaded ? mistakesState.allMistakes : null;
    context.read<KnowledgeMapBloc>().add(
          LoadKnowledgeMapEvent(activeMistakes: activeMistakes),
        );
  }

  void _openTrainer(KnowledgeNodeEntity node) {
    switch (node.targetScreenRoute) {
      case 'WORD_FORMATION':
        context.read<OgeBloc>().add(const LoadOgeWordFormationTasksEvent());
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OgeWordFormationScreen(audioService: widget.audioService),
          ),
        );
      case 'SRS':
        context.read<SrsBloc>().add(const LoadDueCardsEvent());
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => SrsScreen(audioService: widget.audioService),
          ),
        );
      default:
        context.read<OgeBloc>().add(const LoadOgeGrammarTasksEvent());
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OgeGrammarScreen(audioService: widget.audioService),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('🗺️ Карта знаний', '🗺️ Knowledge Map')),
          actions: const [
            HomeNavButton(),
            ImmersionModeToggleButton(),
            SizedBox(width: 8),
          ],
        ),
        body: BlocBuilder<KnowledgeMapBloc, KnowledgeMapState>(
          builder: (context, state) {
            return switch (state) {
              KnowledgeMapInitial() || KnowledgeMapLoading() =>
                const Center(child: CircularProgressIndicator()),
              KnowledgeMapError(message: final m) => Center(child: Text(m)),
              KnowledgeMapLoaded() => Column(
                  children: [
                    _buildSummaryHeader(context, state, tr),
                    _buildCategoryFilterBar(context, state, tr),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.filteredNodes.length,
                        itemBuilder: (context, idx) =>
                            _buildNodeCard(context, state.filteredNodes[idx], englishOnly, tr),
                      ),
                    ),
                  ],
                ),
              _ => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }

  Widget _buildSummaryHeader(
    BuildContext context,
    KnowledgeMapLoaded state,
    String Function(String, String) tr,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF312E81), Color(0xFF0F766E)]),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white24,
            child: Text(
              '${state.overallMasteryPercent}%',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('Мастерство по темам ОГЭ + IB', 'OGE + IB Topic Mastery'),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  tr(
                    'Освоено: ${state.masteredCount} • На повторение: ${state.needsReviewCount}',
                    'Mastered: ${state.masteredCount} • Needs Review: ${state.needsReviewCount}',
                  ),
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterBar(
    BuildContext context,
    KnowledgeMapLoaded state,
    String Function(String, String) tr,
  ) {
    final categories = <String, String>{
      'ALL': tr('Все', 'All'),
      'TENSES': tr('Времена', 'Tenses'),
      'PASSIVE': tr('Пассив', 'Passive'),
      'CONDITIONALS': tr('Условные', 'Conditionals'),
      'WORD_FORMATION': tr('Словообр.', 'Word Form.'),
      'LEXIS': tr('Лексика', 'Lexis'),
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: categories.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(entry.value),
              selected: state.activeCategory == entry.key,
              onSelected: (_) {
                context
                    .read<KnowledgeMapBloc>()
                    .add(FilterKnowledgeMapCategoryEvent(entry.key));
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNodeCard(
    BuildContext context,
    KnowledgeNodeEntity node,
    bool englishOnly,
    String Function(String, String) tr,
  ) {
    final (Color badgeColor, String badgeLabel) = switch (node.masteryLevel) {
      NodeMasteryLevel.mastered => (AppTheme.successColor, tr('Освоено', 'Mastered')),
      NodeMasteryLevel.inProgress => (AppTheme.accentColor, tr('В процессе', 'In Progress')),
      NodeMasteryLevel.needsReview => (AppTheme.errorColor, tr('Нужен разбор!', 'Needs Review!')),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: badgeColor.withValues(alpha: 0.35), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${node.title} (${node.cefrLevel})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$badgeLabel • ${node.masteryPercent}%',
                    style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
            if (!englishOnly) ...[
              const SizedBox(height: 8),
              Text(node.ruleSummary, style: const TextStyle(fontSize: 13, height: 1.35)),
            ],
            if (node.examples.isNotEmpty) ...[
              const SizedBox(height: 8),
              ...node.examples.map(
                (ex) => Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    '• $ex',
                    style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                icon: const Icon(Icons.play_arrow_rounded, size: 18),
                label: Text(tr('Прокачать тему', 'Practice Topic')),
                onPressed: () => _openTrainer(node),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

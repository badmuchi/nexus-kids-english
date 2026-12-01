import '../../global_exam_bridge/presentation/screens/global_exam_bridge_screen.dart';
import '../../speaking_coach/presentation/screens/speaking_coach_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../core/settings/app_settings_storage.dart';
import '../../../core/settings/immersion_mode_controller.dart';
import '../../../core/settings/theme_mode_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../badges/presentation/badges_bloc.dart';
import '../../badges/presentation/badges_event.dart';
import '../../badges/presentation/screens/badges_screen.dart';
import '../../goals/presentation/goals_bloc.dart';
import '../../goals/presentation/goals_event.dart';
import '../../goals/presentation/goals_state.dart';
import '../../goals/presentation/screens/goals_screen.dart';
import '../../ib_myp/presentation/ib_bloc.dart';
import '../../ib_myp/presentation/ib_event.dart';
import '../../ib_myp/presentation/screens/ib_criterion_assessor_screen.dart';
import '../../ib_myp/presentation/screens/ib_units_screen.dart';
import '../../oge_exam/domain/repositories/oge_exam_repository.dart';
import '../../oge_exam/presentation/oge_exam_bloc.dart';
import '../../oge_exam/presentation/oge_exam_event.dart';
import '../../oge_exam/presentation/screens/oge_exam_simulator_screen.dart';
import '../../oge_exam/presentation/screens/oge_listening_screen.dart';
import '../../oge_exam/presentation/screens/oge_reading_screen.dart';
import '../../oge_trainer/presentation/oge_bloc.dart';
import '../../oge_trainer/presentation/oge_event.dart';
import '../../oge_trainer/presentation/screens/oge_email_screen.dart';
import '../../oge_trainer/presentation/screens/oge_grammar_screen.dart';
import '../../oge_trainer/presentation/screens/oge_speaking_screen.dart';
import '../../oge_trainer/presentation/screens/oge_word_formation_screen.dart';
import '../../srs/presentation/srs_bloc.dart';
import '../../srs/presentation/srs_event.dart';
import '../../srs/presentation/srs_screen.dart';
import '../../listening_lab/presentation/screens/minimal_pairs_screen.dart';
import '../../mascot_wardrobe/presentation/mascot_wardrobe_bloc.dart';
import '../../mascot_wardrobe/presentation/mascot_wardrobe_state.dart';
import '../../mascot_wardrobe/presentation/screens/achievements_screen.dart';
import '../../mascot_wardrobe/presentation/screens/mascot_wardrobe_screen.dart';
import '../../sentence_builder/presentation/screens/sentence_builder_screen.dart';
import '../../verbs_arena/presentation/screens/verbs_atlas_screen.dart';
import '../../verbs_arena/presentation/verbs_bloc.dart';
import '../../verbs_arena/presentation/verbs_event.dart';
import '../../vpr/presentation/screens/vpr_simulator_screen.dart';
import '../../vpr/presentation/vpr_bloc.dart';
import '../../vpr/presentation/vpr_event.dart';
import '../../ib_speaking/presentation/screens/ib_speaking_studio_screen.dart';
import '../../ib_writing/presentation/screens/ib_writing_studio_screen.dart';
import '../../reading_lab/presentation/screens/reading_lab_screen.dart';
import '../../mascot_duel/presentation/screens/mascot_duel_screen.dart';
import '../../sparky_progress/presentation/screens/sparky_quests_stats_screen.dart';
import '../../sparky_progress/presentation/sparky_progress_bloc.dart';
import '../../sparky_progress/presentation/sparky_progress_state.dart';
import '../../mistakes/presentation/mistakes_bloc.dart';
import '../../mistakes/presentation/mistakes_event.dart';
import '../../mistakes/presentation/screens/mistakes_screen.dart';
import '../../parent_report/presentation/screens/parent_tutor_report_screen.dart';
import 'screens/exam_readiness_report_screen.dart';

class DashboardScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;
  final AppSettingsStorage settingsStorage;
  final OgeExamRepository examRepository;

  const DashboardScreen({
    super.key,
    required this.audioService,
    required this.settingsStorage,
    required this.examRepository,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _currentAccent = 'en-US';

  @override
  void initState() {
    super.initState();
    _loadAccent();
  }

  Future<void> _loadAccent() async {
    final accent = await widget.settingsStorage.readVoiceAccent();
    setState(() => _currentAccent = accent);
  }

  Future<void> _toggleAccent() async {
    final newAccent = _currentAccent == 'en-US' ? 'en-GB' : 'en-US';
    await widget.settingsStorage.writeVoiceAccent(newAccent);
    await widget.audioService.setVoiceAccent(newAccent);
    setState(() => _currentAccent = newAccent);
  }

  String _tr(bool englishOnly, String ru, String en) => englishOnly ? en : ru;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, englishOnly, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'English Master • 13',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: [
              const ImmersionModeToggleButton(),
              const SizedBox(width: 4),
              ValueListenableBuilder<ThemeMode>(
                valueListenable: ThemeModeController.instance,
                builder: (context, _, __) {
                  final isDark = ThemeModeController.instance.isDarkActive(
                    MediaQuery.platformBrightnessOf(context),
                  );
                  return IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: isDark ? AppTheme.accentColor : AppTheme.primaryColor,
                    ),
                    tooltip: isDark
                        ? _tr(englishOnly, 'Светлая тема', 'Light theme')
                        : _tr(englishOnly, 'Темная молодежная тема', 'Dark theme'),
                    onPressed: () {
                      ThemeModeController.instance.toggle(
                        MediaQuery.platformBrightnessOf(context),
                      );
                    },
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.emoji_events_outlined, color: AppTheme.accentColor),
                tooltip: _tr(englishOnly, 'Мои ачивки', 'My Badges'),
                onPressed: () {
                  context.read<BadgesBloc>().add(const LoadBadgesEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BadgesScreen()),
                  );
                },
              ),
              TextButton.icon(
                style: TextButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                icon: Icon(
                  _currentAccent == 'en-US' ? Icons.flag : Icons.flag_outlined,
                  size: 18,
                  color: AppTheme.primaryColor,
                ),
                label: Text(
                  _currentAccent == 'en-US' ? 'US Accent' : 'UK Accent',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                ),
                onPressed: _toggleAccent,
              ),
              const SizedBox(width: 16),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildMascotCard(context, englishOnly),
                const SizedBox(height: 16),
                _buildKidsArenaSection(context, englishOnly),
                const SizedBox(height: 20),
                _buildHeroBanner(englishOnly),
                const SizedBox(height: 16),
                _buildFullExamBanner(context, englishOnly),
                const SizedBox(height: 16),
                _buildReadinessCard(context, englishOnly),
                const SizedBox(height: 24),
                Text(
                  _tr(
                    englishOnly,
                    'Тренировочные разделы ОГЭ (7–9 класс):',
                    'OGE Practice Modules (Grades 7–9):',
                  ),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildOgeGrid(context, englishOnly),
                const SizedBox(height: 24),
                Text(
                  _tr(
                    englishOnly,
                    'Международный бакалавриат (IB MYP Phase 3/4):',
                    'International Baccalaureate (IB MYP Phase 3/4):',
                  ),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildIbGrid(context, englishOnly),
                const SizedBox(height: 24),
                Text(
                  _tr(
                    englishOnly,
                    'Международные экзамены (TOEFL & IELTS Bridge):',
                    'Global Exam Bridge (TOEFL & IELTS):',
                  ),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildGlobalExamBridgeCard(context),
                const SizedBox(height: 12),
                _buildSpeakingCoachCard(context, englishOnly),
                const SizedBox(height: 24),
                Text(
                  _tr(
                    englishOnly,
                    'Словарь и системные цели:',
                    'Vocabulary & Study Systems:',
                  ),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildSystemGrid(context, englishOnly),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMascotCard(BuildContext context, bool englishOnly) {
    String tr(String ru, String en) => _tr(englishOnly, ru, en);
    return BlocBuilder<MascotWardrobeBloc, MascotWardrobeState>(
          builder: (context, wardrobeState) {
            final equippedEmoji =
                wardrobeState is MascotWardrobeLoaded && wardrobeState.equippedItem != null
                    ? wardrobeState.equippedItem!.emoji
                    : '🎧';

            return BlocBuilder<SparkyProgressBloc, SparkyProgressState>(
              builder: (context, sparkyState) {
                final bundle = sparkyState is SparkyProgressLoaded ? sparkyState.bundle : null;
                final stats = bundle?.stats;
                final claimable = bundle?.claimableQuestsCount ?? 0;

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.15)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    widget.audioService.speakText(
                                      'Hello! Keep exploring, listening and speaking every day!',
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(30),
                                  child: Container(
                                    width: 58,
                                    height: 58,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFFFF8A00), Color(0xFFE52E71)],
                                      ),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFFF8A00).withValues(alpha: 0.3),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: const Center(
                                      child: Text('🦊', style: TextStyle(fontSize: 32)),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Text(equippedEmoji, style: const TextStyle(fontSize: 16)),
                                ),
                              ],
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        tr('Лисёнок Спарки', 'Sparky the Fox'),
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                      ),
                                      const SizedBox(width: 6),
                                      if (stats != null)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppTheme.primaryColor.withValues(alpha: 0.12),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            'Lv.${stats.level} • ${stats.xp} XP',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.primaryColor,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    stats != null
                                        ? (englishOnly
                                            ? '${stats.rankTitleEn} • 🔥 ${stats.streakDays}d • ${stats.moodLabelEn}'
                                            : '${stats.rankTitle} • 🔥 ${stats.streakDays} дн. • ${stats.moodLabel}')
                                        : tr(
                                            'Привет! Готов к тренировке глаголов или новому пазлу предложений?',
                                            'Hey! Ready to practice speaking, grammar, or daily quests?',
                                          ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                      height: 1.3,
                                    ),
                                  ),
                                  if (!englishOnly) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      'Подсказка: выполняй задания или записывай голос — опыт сохраняется в Спарки!',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
                                      ),
                                    ),
                                  ],
                                  if (stats != null) ...[
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: stats.levelProgress,
                                        minHeight: 6,
                                        backgroundColor: Colors.black12,
                                        valueColor: const AlwaysStoppedAnimation<Color>(
                                          AppTheme.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.tonalIcon(
                                icon: Icon(
                                  claimable > 0 ? Icons.card_giftcard : Icons.auto_awesome,
                                  size: 16,
                                ),
                                label: Text(
                                  claimable > 0
                                      ? tr('Квесты ($claimable награды!)', 'Quests ($claimable ready!)')
                                      : tr('Квесты и статы', 'Quests & Stats'),
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => SparkyQuestsStatsScreen(
                                        audioService: widget.audioService,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              icon: const Icon(Icons.checkroom_rounded, size: 16),
                              label: Text(
                                tr('Гардероб', 'Wardrobe'),
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const MascotWardrobeScreen()),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
  }

  Widget _buildKidsArenaSection(BuildContext context, bool englishOnly) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _tr(
                englishOnly,
                '🎮 Интерактивная Арена (5–7 класс):',
                '🎮 Interactive Arena (Grades 5–7):',
              ),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              icon: const Icon(Icons.military_tech, size: 16, color: AppTheme.accentColor),
              label: Text(
                _tr(englishOnly, 'Бейджи', 'Badges'),
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.accentColor),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AchievementsScreen()),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '⚡ Арена глаголов\n(V1 → V2 → V3)',
                  '⚡ Verbs Arena\n(V1 → V2 → V3)',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Атлас рифмовок и блиц-квиз',
                  'Rhyme atlas & blitz quiz',
                ),
                icon: Icons.flash_on,
                color: const Color(0xFFD97706),
                onTap: () {
                  context.read<VerbsBloc>().add(const LoadAllVerbsEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => VerbsAtlasScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '🧩 Пазл фраз\nSentence Builder',
                  '🧩 Sentence Builder\nWord Order Lab',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Порядок слов без ошибок',
                  'Master syntax & word order',
                ),
                icon: Icons.extension,
                color: const Color(0xFF4F46E5),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SentenceBuilderScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '🎯 Minimal Pairs\nСлуховая лаба',
                  '🎯 Minimal Pairs\nListening Lab',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Sheep / Ship и звуки',
                  'Sheep / Ship & ear training',
                ),
                icon: Icons.hearing,
                color: const Color(0xFF059669),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MinimalPairsScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '🎒 Симулятор ВПР\n5, 6, 7 классы',
                  '🎒 VPR Simulator\nGrades 5, 6, 7',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Все 4 задания ВПР РФ',
                  'All 4 national test parts',
                ),
                icon: Icons.school,
                color: const Color(0xFF0284C7),
                onTap: () {
                  context.read<VprBloc>().add(const LoadVprTasksEvent(grade: 5));
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => VprSimulatorScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: '🎙️ IB Speaking\nStudio (Crit. C)',
                subtitle: _tr(
                  englishOnly,
                  'Таймер и банк речевых клише',
                  'Timer & speaking phrase bank',
                ),
                icon: Icons.mic,
                color: const Color(0xFF9333EA),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => IbSpeakingStudioScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: '✍️ IB Writing\nStudio (Crit. D)',
                subtitle: _tr(
                  englishOnly,
                  'Трекер связующих слов',
                  'Cohesive linkers tracker',
                ),
                icon: Icons.draw,
                color: const Color(0xFFEA580C),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const IbWritingStudioScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '📚 Reading Lab\nСмысловое чтение',
                  '📚 Reading Lab\nStories & Quiz',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Рассказы, аудио и квиз',
                  'Graded stories, audio & quiz',
                ),
                icon: Icons.auto_stories,
                color: const Color(0xFF0D9488),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ReadingLabScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  '⚔️ Дуэль со Спарки\nБлиц 60 сек',
                  '⚔️ Sparky Duel\n60-sec Blitz',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Битва на скорость реакции',
                  'Fast-paced quiz battle',
                ),
                icon: Icons.sports_esports,
                color: const Color(0xFFDC2626),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MascotDuelScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroBanner(bool englishOnly) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF06B6D4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tr(
                    englishOnly,
                    'Привет! Готовимся к максимуму 🚀',
                    'Hey! Aiming for top scores 🚀',
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _tr(
                    englishOnly,
                    'ОГЭ 7–9 класс + Международный бакалавриат (IB MYP).',
                    'OGE Grades 7–9 + International Baccalaureate (IB MYP).',
                  ),
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildPill(
                      _tr(englishOnly, '🔥 5 дней подряд', '🔥 5-day streak'),
                      Colors.white.withValues(alpha: 0.2),
                    ),
                    const SizedBox(width: 8),
                    _buildPill(
                      _tr(englishOnly, '🎯 15 мин/день', '🎯 15 min/day'),
                      Colors.white.withValues(alpha: 0.2),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.school, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildFullExamBanner(BuildContext context, bool englishOnly) {
    return Card(
      color: const Color(0xFF0F172A),
      child: InkWell(
        onTap: () {
          context.read<OgeExamBloc>().add(const StartFullExamEvent());
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const OgeExamSimulatorScreen()),
          );
        },
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.accentColor.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.timer_outlined, color: AppTheme.accentColor, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _tr(
                        englishOnly,
                        'Полный симулятор экзамена ОГЭ',
                        'Full OGE Exam Simulator',
                      ),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _tr(
                        englishOnly,
                        '120 минут • 68 баллов • Перевод в оценку 2–5',
                        '120 mins • 68 points • Grade conversion 2–5',
                      ),
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.play_circle_fill, color: AppTheme.accentColor, size: 36),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPill(String text, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }

  Widget _buildReadinessCard(BuildContext context, bool englishOnly) {
    return BlocBuilder<GoalsBloc, GoalsState>(
      builder: (context, state) {
        int percent = 62;
        if (state is GoalsLoaded && state.primaryGoal != null) {
          percent = state.primaryGoal!.progressPercent;
        }

        return Card(
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ExamReadinessReportScreen()),
              );
            },
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: CircularProgressIndicator(
                          value: percent / 100,
                          strokeWidth: 6,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _tr(
                            englishOnly,
                            'Готовность к ОГЭ: 68/68 баллов',
                            'OGE Readiness: 68/68 points',
                          ),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _tr(
                            englishOnly,
                            'Нажми, чтобы открыть детальный аналитический отчет.',
                            'Tap to open detailed analytics & readiness report.',
                          ),
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOgeGrid(BuildContext context, bool englishOnly) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Аудирование\nОГЭ (1–11)',
                  'Listening\nOGE (1–11)',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Диалоги и таблица фактов',
                  'Dialogues & fact table',
                ),
                icon: Icons.headphones,
                color: const Color(0xFF2563EB),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeListeningScreen(
                        audioService: widget.audioService,
                        examRepository: widget.examRepository,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Чтение текстов\nОГЭ (12–19)',
                  'Reading Texts\nOGE (12–19)',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Заголовки и True/False',
                  'Headings & True/False',
                ),
                icon: Icons.menu_book,
                color: const Color(0xFF0D9488),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeReadingScreen(
                        examRepository: widget.examRepository,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Грамматика\nОГЭ (20–28)',
                  'Grammar\nOGE (20–28)',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Времена, пассив, условные',
                  'Tenses, passive, conditionals',
                ),
                icon: Icons.edit_note,
                color: AppTheme.primaryColor,
                onTap: () {
                  context.read<OgeBloc>().add(const LoadOgeGrammarTasksEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeGrammarScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Словообразование\nОГЭ (29–34)',
                  'Word Formation\nOGE (29–34)',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Суффиксы и приставки',
                  'Prefixes & suffixes',
                ),
                icon: Icons.build_outlined,
                color: AppTheme.secondaryColor,
                onTap: () {
                  context.read<OgeBloc>().add(const LoadOgeWordFormationTasksEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeWordFormationScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Email Другу\nЗадание 35',
                  'Friend Email\nTask 35',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Счетчик 100-120 слов',
                  '100–120 word counter',
                ),
                icon: Icons.mark_email_read_outlined,
                color: const Color(0xFF8B5CF6),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const OgeEmailScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Устная часть\nГоворение 1–3',
                  'Speaking Exam\nParts 1–3',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Чтение, диалог, монолог',
                  'Read aloud, Q&A, monologue',
                ),
                icon: Icons.record_voice_over_outlined,
                color: AppTheme.accentColor,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeSpeakingScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIbGrid(BuildContext context, bool englishOnly) {
    return Row(
      children: [
        Expanded(
          child: _buildActionTile(
            context,
            title: 'IB MYP Units\nPhase 3/4',
            subtitle: _tr(
              englishOnly,
              'Исследовательские темы',
              'Global inquiry units',
            ),
            icon: Icons.public,
            color: const Color(0xFF059669),
            onTap: () {
              context.read<IbBloc>().add(const LoadIbUnitsEvent());
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const IbUnitsScreen()),
              );
            },
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _buildActionTile(
            context,
            title: _tr(
              englishOnly,
              'Критериальный\nАсессор (1–8)',
              'Criterion\nAssessor (1–8)',
            ),
            subtitle: _tr(
              englishOnly,
              'Рубрики & Анализ связок',
              'Rubrics & cohesion check',
            ),
            icon: Icons.rule,
            color: const Color(0xFFD97706),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const IbCriterionAssessorScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSpeakingCoachCard(BuildContext context, bool englishOnly) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => SpeakingCoachScreen(audioService: widget.audioService),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF0F766E), Color(0xFF0284C7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.record_voice_over_rounded, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _tr(
                        englishOnly,
                        'Разговор по уровням (A2 → C1)',
                        'Speaking Coach (A2 → C1)',
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _tr(
                        englishOnly,
                        'Живые диалоги (US/UK) • Запись речи • RU/EN',
                        'Natural dialogues (US/UK) • Mic shadowing • EN Only',
                      ),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlobalExamBridgeCard(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => GlobalExamBridgeScreen(audioService: widget.audioService),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF1E3A8A), Color(0xFF0F766E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.public, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOEFL & IELTS Bridge (13+)',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Reading (MCQ + T/F/NG) • US/UK Listening • Timed Speaking • Academic Writing',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSystemGrid(BuildContext context, bool englishOnly) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'SRS Карточки\nЛексика & Аудио',
                  'SRS Flashcards\nVocab & Audio',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Интервалы FSRS',
                  'FSRS spaced repetition',
                ),
                icon: Icons.view_carousel_outlined,
                color: const Color(0xFFEC4899),
                onTap: () {
                  context.read<SrsBloc>().add(const LoadDueCardsEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SrsScreen(audioService: widget.audioService),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Мои цели\nи привычки',
                  'My Goals\n& Habits',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Рубеж 68/68 баллов',
                  'Target: 68/68 score',
                ),
                icon: Icons.track_changes,
                color: const Color(0xFF3B82F6),
                onTap: () {
                  context.read<GoalsBloc>().add(const LoadGoalsEvent());
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const GoalsScreen()),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Кабинет\nрепетитора',
                  'Tutor &\nParent Report',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Табель, PDF и экспорт',
                  'Progress card & PDF export',
                ),
                icon: Icons.assignment_ind_rounded,
                color: const Color(0xFF7C3AED),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ParentTutorReportScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildActionTile(
                context,
                title: _tr(
                  englishOnly,
                  'Тетрадь\nошибок',
                  'Mistake\nNotebook',
                ),
                subtitle: _tr(
                  englishOnly,
                  'Блиц-закрепление правил',
                  'Quick rule reinforcement',
                ),
                icon: Icons.fact_check_outlined,
                color: const Color(0xFFE11D48),
                onTap: () {
                  context.read<MistakesBloc>().add(const LoadMistakes());
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MistakesScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.25),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

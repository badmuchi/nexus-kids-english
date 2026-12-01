import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../core/content/ota_content_sync_service.dart';
import '../../../core/navigation/app_shell_controller.dart';
import '../../../core/settings/app_settings_storage.dart';
import '../../../core/settings/immersion_mode_controller.dart';
import '../../../core/settings/theme_mode_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/update/web_update_checker.dart';
import '../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../core/widgets/web_update_banner.dart';
import '../../badges/presentation/badges_bloc.dart';
import '../../badges/presentation/badges_event.dart';
import '../../badges/presentation/screens/badges_screen.dart';
import '../../goals/presentation/goals_bloc.dart';
import '../../goals/presentation/goals_event.dart';
import '../../goals/presentation/screens/goals_screen.dart';
import '../../ib_myp/presentation/ib_bloc.dart';
import '../../ib_myp/presentation/ib_event.dart';
import '../../ib_myp/presentation/screens/ib_criterion_assessor_screen.dart';
import '../../ib_myp/presentation/screens/ib_units_screen.dart';
import '../../ib_portfolio/presentation/ib_portfolio_bloc.dart';
import '../../ib_portfolio/presentation/ib_portfolio_event.dart';
import '../../ib_portfolio/presentation/screens/ib_portfolio_screen.dart';
import '../../ib_speaking/presentation/screens/ib_speaking_studio_screen.dart';
import '../../ib_writing/presentation/screens/ib_writing_studio_screen.dart';
import '../../knowledge_map/presentation/screens/knowledge_map_screen.dart';
import '../../listening_lab/presentation/screens/minimal_pairs_screen.dart';
import '../../mascot_duel/presentation/screens/mascot_duel_screen.dart';
import '../../mascot_wardrobe/presentation/screens/achievements_screen.dart';
import '../../mascot_wardrobe/presentation/screens/mascot_wardrobe_screen.dart';
import '../../mistakes/presentation/mistakes_bloc.dart';
import '../../mistakes/presentation/mistakes_event.dart';
import '../../mistakes/presentation/mistakes_state.dart';
import '../../mistakes/presentation/screens/mistakes_blitz_screen.dart';
import '../../mistakes/presentation/screens/mistakes_screen.dart';
import '../../oge_exam/domain/repositories/oge_exam_repository.dart';
import '../../oge_exam/presentation/screens/oge_listening_screen.dart';
import '../../oge_exam/presentation/screens/oge_reading_screen.dart';
import '../../oge_trainer/presentation/oge_bloc.dart';
import '../../oge_trainer/presentation/oge_event.dart';
import '../../oge_trainer/presentation/screens/oge_email_screen.dart';
import '../../oge_trainer/presentation/screens/oge_grammar_screen.dart';
import '../../oge_trainer/presentation/screens/oge_speaking_screen.dart';
import '../../oge_trainer/presentation/screens/oge_word_formation_screen.dart';
import '../../parent_report/presentation/screens/parent_tutor_report_screen.dart';
import '../../reading_lab/presentation/screens/reading_lab_screen.dart';
import '../../sentence_builder/presentation/screens/sentence_builder_screen.dart';
import '../../srs/presentation/srs_bloc.dart';
import '../../srs/presentation/srs_event.dart';
import '../../srs/presentation/srs_screen.dart';
import '../../srs/presentation/screens/vocab_import_screen.dart';
import '../../verbs_arena/presentation/screens/verbs_atlas_screen.dart';
import '../../verbs_arena/presentation/verbs_bloc.dart';
import '../../verbs_arena/presentation/verbs_event.dart';
import '../../vpr/presentation/screens/vpr_simulator_screen.dart';
import '../../vpr/presentation/vpr_bloc.dart';
import '../../vpr/presentation/vpr_event.dart';
import 'dashboard_shared_widgets.dart';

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WebUpdateChecker.instance.checkForUpdates();
    });
  }

  Future<void> _loadAccent() async {
    final accent = await widget.settingsStorage.readVoiceAccent();
    if (mounted) {
      setState(() => _currentAccent = accent);
    }
  }

  Future<void> _toggleAccent() async {
    final newAccent = _currentAccent == 'en-US' ? 'en-GB' : 'en-US';
    await widget.settingsStorage.writeVoiceAccent(newAccent);
    await widget.audioService.setVoiceAccent(newAccent);
    if (mounted) {
      setState(() => _currentAccent = newAccent);
    }
  }

  String _tr(bool englishOnly, String ru, String en) => englishOnly ? en : ru;

  @override
  Widget build(BuildContext context) {
    final shell = AppShellController.instance;
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, englishOnly, _) {
        return ListenableBuilder(
          listenable: shell,
          builder: (context, _) {
            final currentTab = shell.currentTabIndex;
            final tabTitles = [
              _tr(englishOnly, 'English Master • 13', 'English Master • 13'),
              _tr(englishOnly, 'Практика и Арена', 'Practice & Arena'),
              _tr(englishOnly, 'Экзамены и IB', 'Exams & IB'),
              _tr(englishOnly, 'Слова и Ошибки', 'Vocab & Mistakes'),
              _tr(englishOnly, 'Профиль и Прогресс', 'Profile & Stats'),
            ];

            final tabs = <Widget>[
              _buildHomeTab(context, englishOnly),
              _buildPracticeTab(context, englishOnly),
              _buildExamsTab(context, englishOnly, shell.examsFilterIndex),
              _buildVocabTab(context, englishOnly),
              _buildProfileTab(context, englishOnly),
            ];

            return LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 800;
                return Scaffold(
                  drawer: AppNavigationDrawer(
                    audioService: widget.audioService,
                    examRepository: widget.examRepository,
                    currentAccent: _currentAccent,
                    onToggleAccent: _toggleAccent,
                    englishOnly: englishOnly,
                  ),
                  appBar: AppBar(
                    title: Text(
                      tabTitles[currentTab],
                      style: const TextStyle(fontWeight: FontWeight.w800),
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
                      if (constraints.maxWidth >= 460)
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: TextButton.icon(
                            style: TextButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            icon: Icon(
                              _currentAccent == 'en-US' ? Icons.flag : Icons.flag_outlined,
                              size: 16,
                              color: AppTheme.primaryColor,
                            ),
                            label: Text(
                              _currentAccent == 'en-US' ? 'US' : 'UK',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            onPressed: _toggleAccent,
                          ),
                        ),
                    ],
                  ),
                  body: Row(
                    children: [
                      if (isWide) ...[
                        NavigationRail(
                          selectedIndex: currentTab,
                          onDestinationSelected: (idx) => shell.setTab(idx),
                          labelType: NavigationRailLabelType.all,
                          destinations: [
                            NavigationRailDestination(
                              icon: const Icon(Icons.home_outlined),
                              selectedIcon: const Icon(Icons.home_rounded),
                              label: Text(_tr(englishOnly, 'Главная', 'Home')),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.sports_esports_outlined),
                              selectedIcon: const Icon(Icons.sports_esports_rounded),
                              label: Text(_tr(englishOnly, 'Практика', 'Practice')),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.school_outlined),
                              selectedIcon: const Icon(Icons.school_rounded),
                              label: Text(_tr(englishOnly, 'Экзамены', 'Exams')),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.style_outlined),
                              selectedIcon: const Icon(Icons.style_rounded),
                              label: Text(_tr(englishOnly, 'Слова', 'Vocab')),
                            ),
                            NavigationRailDestination(
                              icon: const Icon(Icons.insights_outlined),
                              selectedIcon: const Icon(Icons.insights_rounded),
                              label: Text(_tr(englishOnly, 'Профиль', 'Profile')),
                            ),
                          ],
                        ),
                        const VerticalDivider(width: 1),
                      ],
                      Expanded(
                        child: IndexedStack(
                          index: currentTab,
                          children: tabs,
                        ),
                      ),
                    ],
                  ),
                  bottomNavigationBar: isWide
                      ? null
                      : NavigationBar(
                          selectedIndex: currentTab,
                          onDestinationSelected: (idx) => shell.setTab(idx),
                          destinations: [
                            NavigationDestination(
                              icon: const Icon(Icons.home_outlined),
                              selectedIcon: const Icon(Icons.home_rounded),
                              label: _tr(englishOnly, 'Главная', 'Home'),
                            ),
                            NavigationDestination(
                              icon: const Icon(Icons.sports_esports_outlined),
                              selectedIcon: const Icon(Icons.sports_esports_rounded),
                              label: _tr(englishOnly, 'Практика', 'Practice'),
                            ),
                            NavigationDestination(
                              icon: const Icon(Icons.school_outlined),
                              selectedIcon: const Icon(Icons.school_rounded),
                              label: _tr(englishOnly, 'Экзамены', 'Exams'),
                            ),
                            NavigationDestination(
                              icon: const Icon(Icons.style_outlined),
                              selectedIcon: const Icon(Icons.style_rounded),
                              label: _tr(englishOnly, 'Слова', 'Vocab'),
                            ),
                            NavigationDestination(
                              icon: const Icon(Icons.insights_outlined),
                              selectedIcon: const Icon(Icons.insights_rounded),
                              label: _tr(englishOnly, 'Профиль', 'Profile'),
                            ),
                          ],
                        ),
                );
              },
            );
          },
        );
      },
    );
  }

  // ---------------- TAB 0: HOME ----------------
  Widget _buildHomeTab(BuildContext context, bool englishOnly) {
    final shell = AppShellController.instance;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const WebUpdateBanner(),
          DashboardHeroBanner(englishOnly: englishOnly),
          const SizedBox(height: 16),
          DashboardMascotCard(
            audioService: widget.audioService,
            englishOnly: englishOnly,
          ),
          const SizedBox(height: 16),
          _buildQuickLaunchSection(context, englishOnly, shell),
          const SizedBox(height: 16),
          DashboardFullExamBanner(englishOnly: englishOnly),
          const SizedBox(height: 16),
          DashboardReadinessCard(englishOnly: englishOnly),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildQuickLaunchSection(
    BuildContext context,
    bool englishOnly,
    AppShellController shell,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _tr(englishOnly, '⚡ Быстрый старт дня:', '⚡ Quick Daily Start:'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Карточки SRS', 'SRS Vocab'),
                subtitle: _tr(englishOnly, 'Повторить слова FSRS', 'Review due words'),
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
            const SizedBox(width: 12),
            Expanded(
              child: BlocBuilder<MistakesBloc, MistakesState>(
                builder: (context, mState) {
                  final activeCount =
                      mState is MistakesLoaded ? mState.activeCount : 0;
                  return DashboardActionTile(
                    title: _tr(englishOnly, 'Разбор ошибок', 'Mistake Blitz'),
                    subtitle: activeCount > 0
                        ? _tr(
                            englishOnly,
                            '$activeCount активных на реванш',
                            '$activeCount active to fix',
                          )
                        : _tr(englishOnly, 'Все ошибки разобраны!', 'All mistakes resolved!'),
                    icon: Icons.fact_check_outlined,
                    color: const Color(0xFFE11D48),
                    onTap: () {
                      context.read<MistakesBloc>().add(const LoadMistakes());
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const MistakesScreen()),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Игры и Речь', 'Practice & Speech'),
                subtitle: _tr(englishOnly, 'Глаголы, чтение, коуч', 'Verbs, reading, AI coach'),
                icon: Icons.sports_esports_rounded,
                color: const Color(0xFFD97706),
                onTap: () => shell.setTab(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DashboardActionTile(
                title: _tr(englishOnly, 'ОГЭ, ВПР и IB', 'OGE, VPR & IB'),
                subtitle: _tr(englishOnly, 'Все экзамены и портфолио', 'All exam trainers'),
                icon: Icons.school_rounded,
                color: const Color(0xFF2563EB),
                onTap: () => shell.setTab(2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------- TAB 1: PRACTICE ----------------
  Widget _buildPracticeTab(BuildContext context, bool englishOnly) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardSpeakingCoachCard(
            audioService: widget.audioService,
            englishOnly: englishOnly,
          ),
          const SizedBox(height: 20),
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
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.accentColor,
                  ),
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
                child: DashboardActionTile(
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
                child: DashboardActionTile(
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
                child: DashboardActionTile(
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
                child: DashboardActionTile(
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
            ],
          ),
          const SizedBox(height: 14),
          DashboardActionTile(
            title: _tr(
              englishOnly,
              '⚔️ Дуэль со Спарки — Блиц 60 сек',
              '⚔️ Sparky Duel — 60-sec Blitz',
            ),
            subtitle: _tr(
              englishOnly,
              'Битва на скорость реакции и серия ответов',
              'Fast-paced quiz battle & answer streak',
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
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ---------------- TAB 2: EXAMS & IB ----------------
  Widget _buildExamsTab(BuildContext context, bool englishOnly, int filterIdx) {
    final shell = AppShellController.instance;
    final showOge = filterIdx == 0 || filterIdx == 1;
    final showVpr = filterIdx == 0 || filterIdx == 2;
    final showIb = filterIdx == 0 || filterIdx == 3;
    final showGlobal = filterIdx == 0 || filterIdx == 4;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _filterChip(0, _tr(englishOnly, 'Все', 'All'), filterIdx, shell),
                const SizedBox(width: 8),
                _filterChip(1, _tr(englishOnly, 'ОГЭ 7–9', 'OGE 7–9'), filterIdx, shell),
                const SizedBox(width: 8),
                _filterChip(2, _tr(englishOnly, 'ВПР 5–7', 'VPR 5–7'), filterIdx, shell),
                const SizedBox(width: 8),
                _filterChip(3, 'IB MYP', filterIdx, shell),
                const SizedBox(width: 8),
                _filterChip(4, 'TOEFL / IELTS', filterIdx, shell),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (showOge) ...[
            DashboardFullExamBanner(englishOnly: englishOnly),
            const SizedBox(height: 16),
            Text(
              _tr(
                englishOnly,
                'Тренировочные разделы ОГЭ (7–9 класс):',
                'OGE Practice Modules (Grades 7–9):',
              ),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildOgeGrid(context, englishOnly),
            const SizedBox(height: 22),
          ],
          if (showVpr) ...[
            Text(
              _tr(englishOnly, 'ВПР по английскому (5–7 классы):', 'VPR National Test (Grades 5–7):'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DashboardActionTile(
              title: _tr(
                englishOnly,
                '🎒 Симулятор ВПР (5, 6, 7 классы)',
                '🎒 VPR Simulator (Grades 5, 6, 7)',
              ),
              subtitle: _tr(
                englishOnly,
                'Все 4 задания ВПР РФ: аудирование, чтение вслух, описание фото, грамматика',
                'All 4 national test sections: listening, read aloud, photo talk, grammar',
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
            const SizedBox(height: 22),
          ],
          if (showIb) ...[
            Text(
              _tr(
                englishOnly,
                'Международный бакалавриат (IB MYP Phase 3/4):',
                'International Baccalaureate (IB MYP Phase 3/4):',
              ),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildIbSection(context, englishOnly),
            const SizedBox(height: 22),
          ],
          if (showGlobal) ...[
            Text(
              _tr(
                englishOnly,
                'Международные экзамены (TOEFL & IELTS Bridge):',
                'Global Exam Bridge (TOEFL & IELTS):',
              ),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DashboardGlobalExamBridgeCard(audioService: widget.audioService),
            const SizedBox(height: 20),
          ],
        ],
      ),
    );
  }

  Widget _filterChip(int index, String label, int selected, AppShellController shell) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      selected: selected == index,
      onSelected: (_) => shell.setExamsFilter(index),
    );
  }

  Widget _buildOgeGrid(BuildContext context, bool englishOnly) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Аудирование\nОГЭ (1–11)', 'Listening\nOGE (1–11)'),
                subtitle: _tr(englishOnly, 'Диалоги и таблица фактов', 'Dialogues & fact table'),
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
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Чтение текстов\nОГЭ (12–19)', 'Reading Texts\nOGE (12–19)'),
                subtitle: _tr(englishOnly, 'Заголовки и True/False', 'Headings & True/False'),
                icon: Icons.menu_book,
                color: const Color(0xFF0D9488),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OgeReadingScreen(examRepository: widget.examRepository),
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
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Грамматика\nОГЭ (20–28)', 'Grammar\nOGE (20–28)'),
                subtitle: _tr(englishOnly, 'Времена, пассив, условные', 'Tenses, passive, conditionals'),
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
              child: DashboardActionTile(
                title: _tr(
                  englishOnly,
                  'Словообразование\nОГЭ (29–34)',
                  'Word Formation\nOGE (29–34)',
                ),
                subtitle: _tr(englishOnly, 'Суффиксы и приставки', 'Prefixes & suffixes'),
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
              child: DashboardActionTile(
                title: _tr(englishOnly, 'Email Другу\nЗадание 35', 'Friend Email\nTask 35'),
                subtitle: _tr(englishOnly, 'Счетчик 100-120 слов', '100–120 word counter'),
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
              child: DashboardActionTile(
                title: _tr(
                  englishOnly,
                  'Устная часть\nГоворение 1–3',
                  'Speaking Exam\nParts 1–3',
                ),
                subtitle: _tr(englishOnly, 'Чтение, диалог, монолог', 'Read aloud, Q&A, monologue'),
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

  Widget _buildIbSection(BuildContext context, bool englishOnly) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: DashboardActionTile(
                title: 'IB MYP Units\nPhase 3/4',
                subtitle: _tr(englishOnly, 'Исследовательские темы', 'Global inquiry units'),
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
              child: DashboardActionTile(
                title: _tr(
                  englishOnly,
                  'Критериальный\nАсессор (1–8)',
                  'Criterion\nAssessor (1–8)',
                ),
                subtitle: _tr(englishOnly, 'Рубрики & Анализ связок', 'Rubrics & cohesion check'),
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
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: DashboardActionTile(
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
              child: DashboardActionTile(
                title: '✍️ IB Writing\nStudio (Crit. D)',
                subtitle: _tr(englishOnly, 'Трекер связующих слов', 'Cohesive linkers tracker'),
                icon: Icons.draw,
                color: const Color(0xFFEA580C),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const IbWritingStudioScreen()),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        DashboardActionTile(
          title: _tr(englishOnly, '📁 IB Portfolio — Мои работы', '📁 IB Portfolio — Saved Work'),
          subtitle: _tr(
            englishOnly,
            'Сохранённые эссе, аудиозаписи и оценки по критериям A–D',
            'Saved essays, voice takes & rubric scores A–D',
          ),
          icon: Icons.folder_special_rounded,
          color: const Color(0xFF0F766E),
          onTap: () {
            context.read<IbPortfolioBloc>().add(const LoadIbPortfolio());
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const IbPortfolioScreen()),
            );
          },
        ),
      ],
    );
  }

  // ---------------- TAB 3: VOCAB & MISTAKES ----------------
  Widget _buildVocabTab(BuildContext context, bool englishOnly) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: AppTheme.primaryColor.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: Color(0xFFEC4899),
                    child: Icon(Icons.view_carousel_rounded, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _tr(englishOnly, 'Интервальные карточки SRS', 'SRS Spaced Repetition'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _tr(
                            englishOnly,
                            'Алгоритм FSRS: слова + транскрипция IPA + примеры и озвучка.',
                            'FSRS scheduler: words, IPA, real examples & US/UK audio.',
                          ),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: () {
                      context.read<SrsBloc>().add(const LoadDueCardsEvent());
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SrsScreen(audioService: widget.audioService),
                        ),
                      );
                    },
                    child: Text(_tr(englishOnly, 'Учить', 'Study')),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          BlocBuilder<MistakesBloc, MistakesState>(
            builder: (context, mState) {
              final unresolved =
                  mState is MistakesLoaded ? mState.unresolvedMistakes : const <Never>[];
              final activeCount = mState is MistakesLoaded ? mState.activeCount : 0;
              return Row(
                children: [
                  Expanded(
                    child: DashboardActionTile(
                      title: _tr(englishOnly, 'Тетрадь ошибок', 'Mistake Notebook'),
                      subtitle: _tr(
                        englishOnly,
                        '$activeCount ошибок ждёт разбора',
                        '$activeCount items waiting review',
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
                  const SizedBox(width: 14),
                  Expanded(
                    child: DashboardActionTile(
                      title: _tr(englishOnly, 'Блиц-реванш', 'Mistake Blitz'),
                      subtitle: _tr(
                        englishOnly,
                        'Исправь и получи бонус XP',
                        'Fix mistakes for bonus XP',
                      ),
                      icon: Icons.bolt_rounded,
                      color: const Color(0xFFF59E0B),
                      onTap: () {
                        if (mState is MistakesLoaded && unresolved.isNotEmpty) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => MistakesBlitzScreen(
                                mistakesToPractice: mState.unresolvedMistakes,
                              ),
                            ),
                          );
                        } else {
                          context.read<MistakesBloc>().add(const LoadMistakes());
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const MistakesScreen()),
                          );
                        }
                      },
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          DashboardActionTile(
            title: _tr(englishOnly, '➕ Быстрый импорт слов в SRS', '➕ Quick Import SRS Words'),
            subtitle: _tr(
              englishOnly,
              'Вставь свой список слов или JSON и добавь в колоду за секунду',
              'Paste custom word lists or JSON to expand your deck instantly',
            ),
            icon: Icons.playlist_add_rounded,
            color: const Color(0xFF0D9488),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const VocabImportScreen()),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ---------------- TAB 4: PROFILE & HUB ----------------
  Widget _buildProfileTab(BuildContext context, bool englishOnly) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardReadinessCard(englishOnly: englishOnly),
          const SizedBox(height: 14),
          DashboardActionTile(
            title: _tr(englishOnly, '🗺️ Карта знаний ОГЭ + IB', '🗺️ OGE + IB Knowledge Map'),
            subtitle: _tr(
              englishOnly,
              'Живой граф тем с подсветкой слабых мест из твоих ошибок',
              'Live topic map highlighting review spots from your mistakes',
            ),
            icon: Icons.hub_rounded,
            color: const Color(0xFF4F46E5),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => KnowledgeMapScreen(audioService: widget.audioService),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: DashboardActionTile(
                  title: _tr(englishOnly, 'Мои цели\nи привычки', 'My Goals\n& Habits'),
                  subtitle: _tr(englishOnly, 'Рубеж 68/68 баллов', 'Target: 68/68 score'),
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
              const SizedBox(width: 14),
              Expanded(
                child: DashboardActionTile(
                  title: _tr(englishOnly, 'Кабинет\nрепетитора', 'Tutor &\nParent Report'),
                  subtitle: _tr(englishOnly, 'Табель и PDF экспорт', 'Progress card & PDF'),
                  icon: Icons.assignment_ind_rounded,
                  color: const Color(0xFF7C3AED),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ParentTutorReportScreen()),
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
                child: DashboardActionTile(
                  title: _tr(englishOnly, 'Гардероб Спарки', 'Sparky Wardrobe'),
                  subtitle: _tr(englishOnly, 'Аксессуары и стиль', 'Gear & fox outfits'),
                  icon: Icons.checkroom_rounded,
                  color: const Color(0xFFFF8A00),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MascotWardrobeScreen()),
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: DashboardActionTile(
                  title: _tr(englishOnly, 'Бейджи и награды', 'Badges & Awards'),
                  subtitle: _tr(englishOnly, 'Трофеи за серию', 'Milestone trophies'),
                  icon: Icons.emoji_events_outlined,
                  color: AppTheme.accentColor,
                  onTap: () {
                    context.read<BadgesBloc>().add(const LoadBadgesEvent());
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const BadgesScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.flag_rounded),
                  title: Text(_tr(englishOnly, 'Акцент озвучки', 'Voice Accent')),
                  subtitle: Text(
                    _currentAccent == 'en-US'
                        ? _tr(englishOnly, 'Американский (US)', 'American English (US)')
                        : _tr(englishOnly, 'Британский (UK)', 'British English (UK)'),
                  ),
                  trailing: Switch(
                    value: _currentAccent == 'en-GB',
                    onChanged: (_) => _toggleAccent(),
                  ),
                ),
                const Divider(height: 1),
                ValueListenableBuilder<WebUpdateState>(
                  valueListenable: WebUpdateChecker.instance,
                  builder: (context, webState, _) {
                    return ListTile(
                      leading: const Icon(Icons.system_update_alt_rounded),
                      title: Text(_tr(englishOnly, 'Версия приложения', 'App Build Version')),
                      subtitle: Text(
                        webState.updateAvailable
                            ? _tr(
                                englishOnly,
                                'Доступно обновление! Нажми справа.',
                                'Update available! Tap to reload.',
                              )
                            : 'Build: ${webState.currentSha == 'local' ? 'local' : webState.currentSha.substring(0, webState.currentSha.length.clamp(0, 7))}',
                      ),
                      trailing: TextButton(
                        onPressed: webState.updateAvailable
                            ? () => WebUpdateChecker.instance.applyUpdateNow()
                            : () => WebUpdateChecker.instance.checkForUpdates(),
                        child: Text(
                          webState.updateAvailable
                              ? _tr(englishOnly, 'Обновить', 'Update')
                              : _tr(englishOnly, 'Проверить', 'Check'),
                        ),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                Builder(
                  builder: (context) {
                    OtaContentSyncService? syncService;
                    try {
                      syncService = context.read<OtaContentSyncService>();
                    } catch (_) {}
                    if (syncService == null) return const SizedBox.shrink();
                    final svc = syncService;
                    return ValueListenableBuilder<OtaSyncState>(
                      valueListenable: svc,
                      builder: (context, syncState, _) {
                        return ListTile(
                          leading: const Icon(Icons.cloud_sync_rounded),
                          title: Text(
                            _tr(englishOnly, 'База материалов (OTA)', 'Content Packs (OTA)'),
                          ),
                          subtitle: Text(
                            syncState.isSyncing
                                ? _tr(englishOnly, 'Синхронизация...', 'Syncing packs...')
                                : syncState.updatedPacksCount > 0
                                    ? _tr(
                                        englishOnly,
                                        'Обновлено паков: ${syncState.updatedPacksCount}',
                                        'Updated packs: ${syncState.updatedPacksCount}',
                                      )
                                    : _tr(
                                        englishOnly,
                                        'Локальные и облачные паки актуальны',
                                        'All seed packs are up to date',
                                      ),
                          ),
                          trailing: TextButton(
                            onPressed: syncState.isSyncing
                                ? null
                                : () async {
                                    final count = await svc.syncNow();
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          count > 0
                                              ? _tr(
                                                  englishOnly,
                                                  '✅ Загружено новых паков: $count',
                                                  '✅ Synced $count updated packs',
                                                )
                                              : _tr(
                                                  englishOnly,
                                                  'Материалы уже актуальны',
                                                  'Content packs already up to date',
                                                ),
                                        ),
                                      ),
                                    );
                                  },
                            child: Text(_tr(englishOnly, 'Синхр.', 'Sync')),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

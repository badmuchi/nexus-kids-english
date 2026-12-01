import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../core/navigation/app_shell_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../global_exam_bridge/presentation/screens/global_exam_bridge_screen.dart';
import '../../goals/presentation/goals_bloc.dart';
import '../../goals/presentation/goals_state.dart';
import '../../knowledge_map/presentation/screens/knowledge_map_screen.dart';
import '../../mascot_wardrobe/presentation/mascot_wardrobe_bloc.dart';
import '../../mascot_wardrobe/presentation/mascot_wardrobe_state.dart';
import '../../mascot_wardrobe/presentation/screens/mascot_wardrobe_screen.dart';
import '../../oge_exam/domain/repositories/oge_exam_repository.dart';
import '../../oge_exam/presentation/oge_exam_bloc.dart';
import '../../oge_exam/presentation/oge_exam_event.dart';
import '../../oge_exam/presentation/screens/oge_exam_simulator_screen.dart';
import '../../sparky_progress/presentation/screens/sparky_quests_stats_screen.dart';
import '../../sparky_progress/presentation/sparky_progress_bloc.dart';
import '../../sparky_progress/presentation/sparky_progress_state.dart';
import '../../speaking_coach/presentation/screens/speaking_coach_screen.dart';
import 'screens/exam_readiness_report_screen.dart';

class DashboardActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardActionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 12),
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

class DashboardMascotCard extends StatelessWidget {
  final HybridAudioPlaybackService audioService;
  final bool englishOnly;

  const DashboardMascotCard({
    super.key,
    required this.audioService,
    required this.englishOnly,
  });

  String _tr(String ru, String en) => englishOnly ? en : ru;

  @override
  Widget build(BuildContext context) {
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
                                audioService.speakText(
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
                                    _tr('Лисёнок Спарки', 'Sparky the Fox'),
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
                                    : _tr(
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
                                  ? _tr('Квесты ($claimable награды!)', 'Quests ($claimable ready!)')
                                  : _tr('Квесты и статы', 'Quests & Stats'),
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => SparkyQuestsStatsScreen(audioService: audioService),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.checkroom_rounded, size: 16),
                          label: Text(
                            _tr('Гардероб', 'Wardrobe'),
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
}

class DashboardHeroBanner extends StatelessWidget {
  final bool englishOnly;

  const DashboardHeroBanner({super.key, required this.englishOnly});

  @override
  Widget build(BuildContext context) {
    String tr(String ru, String en) => englishOnly ? en : ru;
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
                  tr('Привет! Готовимся к максимуму 🚀', 'Hey! Aiming for top scores 🚀'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  tr(
                    'ОГЭ 7–9 класс + Международный бакалавриат (IB MYP).',
                    'OGE Grades 7–9 + International Baccalaureate (IB MYP).',
                  ),
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Pill(
                      text: tr('🔥 5 дней подряд', '🔥 5-day streak'),
                      bg: Colors.white.withValues(alpha: 0.2),
                    ),
                    _Pill(
                      text: tr('🎯 15 мин/день', '🎯 15 min/day'),
                      bg: Colors.white.withValues(alpha: 0.2),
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
}

class _Pill extends StatelessWidget {
  final String text;
  final Color bg;

  const _Pill({required this.text, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }
}

class DashboardFullExamBanner extends StatelessWidget {
  final bool englishOnly;

  const DashboardFullExamBanner({super.key, required this.englishOnly});

  @override
  Widget build(BuildContext context) {
    String tr(String ru, String en) => englishOnly ? en : ru;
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
                      tr('Полный симулятор экзамена ОГЭ', 'Full OGE Exam Simulator'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tr(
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
}

class DashboardReadinessCard extends StatelessWidget {
  final bool englishOnly;

  const DashboardReadinessCard({super.key, required this.englishOnly});

  @override
  Widget build(BuildContext context) {
    String tr(String ru, String en) => englishOnly ? en : ru;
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
                          tr('Готовность к ОГЭ: 68/68 баллов', 'OGE Readiness: 68/68 points'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tr(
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
}

class DashboardSpeakingCoachCard extends StatelessWidget {
  final HybridAudioPlaybackService audioService;
  final bool englishOnly;

  const DashboardSpeakingCoachCard({
    super.key,
    required this.audioService,
    required this.englishOnly,
  });

  @override
  Widget build(BuildContext context) {
    String tr(String ru, String en) => englishOnly ? en : ru;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => SpeakingCoachScreen(audioService: audioService),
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
                      tr('Разговор по уровням (A2 → C1)', 'Speaking Coach (A2 → C1)'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tr(
                        'Живые диалоги (US/UK) • Запись речи • RU/EN',
                        'Natural dialogues (US/UK) • Mic shadowing • EN Only',
                      ),
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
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
}

class DashboardGlobalExamBridgeCard extends StatelessWidget {
  final HybridAudioPlaybackService audioService;

  const DashboardGlobalExamBridgeCard({super.key, required this.audioService});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => GlobalExamBridgeScreen(audioService: audioService),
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
                      style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.35),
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
}

class AppNavigationDrawer extends StatelessWidget {
  final HybridAudioPlaybackService audioService;
  final OgeExamRepository examRepository;
  final String currentAccent;
  final VoidCallback onToggleAccent;
  final bool englishOnly;

  const AppNavigationDrawer({
    super.key,
    required this.audioService,
    required this.examRepository,
    required this.currentAccent,
    required this.onToggleAccent,
    required this.englishOnly,
  });

  String _tr(String ru, String en) => englishOnly ? en : ru;

  @override
  Widget build(BuildContext context) {
    final shell = AppShellController.instance;
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF06B6D4)],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Text('🦊', style: TextStyle(fontSize: 30)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'English Master • 13',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          _tr('Быстрая навигация по модулям', 'Quick Navigation Menu'),
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_rounded),
              title: Text(_tr('Главная', 'Home')),
              selected: shell.currentTabIndex == 0,
              onTap: () {
                Navigator.of(context).pop();
                shell.setTab(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_esports_rounded),
              title: Text(_tr('Практика и Арена', 'Practice & Arena')),
              selected: shell.currentTabIndex == 1,
              onTap: () {
                Navigator.of(context).pop();
                shell.setTab(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.school_rounded),
              title: Text(_tr('Экзамены и IB MYP', 'Exams & IB MYP')),
              selected: shell.currentTabIndex == 2,
              onTap: () {
                Navigator.of(context).pop();
                shell.setTab(2);
              },
            ),
            ListTile(
              leading: const Icon(Icons.style_rounded),
              title: Text(_tr('Слова и Ошибки', 'Vocab & Mistakes')),
              selected: shell.currentTabIndex == 3,
              onTap: () {
                Navigator.of(context).pop();
                shell.setTab(3);
              },
            ),
            ListTile(
              leading: const Icon(Icons.insights_rounded),
              title: Text(_tr('Профиль и База', 'Profile & Hub')),
              selected: shell.currentTabIndex == 4,
              onTap: () {
                Navigator.of(context).pop();
                shell.setTab(4);
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                _tr('Прямые переходы', 'Direct Shortcuts'),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.timer_outlined, color: AppTheme.accentColor),
              title: Text(_tr('Полный симулятор ОГЭ', 'Full OGE Simulator')),
              onTap: () {
                Navigator.of(context).pop();
                context.read<OgeExamBloc>().add(const StartFullExamEvent());
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const OgeExamSimulatorScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.record_voice_over_rounded, color: Color(0xFF0F766E)),
              title: Text(_tr('Speaking Coach A2→C1', 'Speaking Coach A2→C1')),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SpeakingCoachScreen(audioService: audioService),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.public, color: Color(0xFF1E3A8A)),
              title: const Text('TOEFL & IELTS Bridge'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => GlobalExamBridgeScreen(audioService: audioService),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.hub_rounded, color: Color(0xFF4F46E5)),
              title: Text(_tr('Карта знаний', 'Knowledge Map')),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => KnowledgeMapScreen(audioService: audioService),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: Icon(currentAccent == 'en-US' ? Icons.flag : Icons.flag_outlined),
              title: Text(
                _tr(
                  'Акцент озвучки: ${currentAccent == 'en-US' ? 'US' : 'UK'}',
                  'Voice Accent: ${currentAccent == 'en-US' ? 'US' : 'UK'}',
                ),
              ),
              onTap: onToggleAccent,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/settings/immersion_mode_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/confetti_overlay.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../mascot_wardrobe/presentation/mascot_wardrobe_bloc.dart';
import '../../../mascot_wardrobe/presentation/mascot_wardrobe_state.dart';
import '../../../mascot_wardrobe/presentation/screens/mascot_wardrobe_screen.dart';
import '../../domain/entities/sparky_progress_entity.dart';
import '../sparky_progress_bloc.dart';
import '../sparky_progress_event.dart';
import '../sparky_progress_state.dart';

class SparkyQuestsStatsScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const SparkyQuestsStatsScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<SparkyQuestsStatsScreen> createState() => _SparkyQuestsStatsScreenState();
}

class _SparkyQuestsStatsScreenState extends State<SparkyQuestsStatsScreen> {
  bool _isConfettiPlaying = false;

  @override
  void initState() {
    super.initState();
    context.read<SparkyProgressBloc>().add(const LoadSparkyProgressEvent());
  }

  void _triggerConfetti() {
    setState(() => _isConfettiPlaying = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _isConfettiPlaying = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, englishOnly, _) {
        String tr(String ru, String en) => englishOnly ? en : ru;

        return ConfettiOverlay(
          isPlaying: _isConfettiPlaying,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                tr('🦊 Спарки: Квесты и Статистика', '🦊 Sparky: Quests & Stats'),
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              actions: [
                const ImmersionModeToggleButton(),
                IconButton(
                  icon: const Icon(Icons.checkroom_rounded),
                  tooltip: tr('Гардероб Спарки', 'Sparky Wardrobe'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MascotWardrobeScreen()),
                    );
                  },
                ),
              ],
            ),
            body: BlocConsumer<SparkyProgressBloc, SparkyProgressState>(
              listener: (context, state) {
                if (state is SparkyProgressLoaded && state.toastMessage != null) {
                  if (state.leveledUp || (state.lastXpDelta ?? 0) >= 25) {
                    _triggerConfetti();
                  }
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(state.toastMessage!),
                        backgroundColor: AppTheme.successColor,
                      ),
                    );
                }
              },
              builder: (context, state) {
                return switch (state) {
                  SparkyProgressInitial() || SparkyProgressLoading() =>
                    const Center(child: CircularProgressIndicator()),
                  SparkyProgressError(message: final msg) =>
                    Center(child: Text('${tr('Ошибка', 'Error')}: $msg')),
                  SparkyProgressLoaded(bundle: final bundle) => SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _SparkyCompanionCard(
                            stats: bundle.stats,
                            englishOnly: englishOnly,
                            audioService: widget.audioService,
                            onFeed: () {
                              context.read<SparkyProgressBloc>().add(const FeedSparkyEvent());
                              widget.audioService.speakText(
                                'Yummy! Thanks for the treat! Let us crush English today!',
                              );
                            },
                          ),
                          const SizedBox(height: 22),
                          _DailyQuestsSection(
                            quests: bundle.dailyQuests,
                            englishOnly: englishOnly,
                            onClaim: (id) {
                              context.read<SparkyProgressBloc>().add(ClaimDailyQuestEvent(id));
                            },
                          ),
                          const SizedBox(height: 22),
                          _WeeklyActivityChart(
                            history: bundle.weeklyHistory,
                            englishOnly: englishOnly,
                          ),
                          const SizedBox(height: 22),
                          _StatsMetricsGrid(
                            stats: bundle.stats,
                            englishOnly: englishOnly,
                          ),
                        ],
                      ),
                    ),
                };
              },
            ),
          ),
        );
      },
    );
  }
}

class _SparkyCompanionCard extends StatelessWidget {
  final SparkyStatsEntity stats;
  final bool englishOnly;
  final HybridAudioPlaybackService audioService;
  final VoidCallback onFeed;

  const _SparkyCompanionCard({
    required this.stats,
    required this.englishOnly,
    required this.audioService,
    required this.onFeed,
  });

  String _tr(String ru, String en) => englishOnly ? en : ru;

  @override
  Widget build(BuildContext context) {
    final wardrobeState = context.watch<MascotWardrobeBloc>().state;
    final equippedEmoji = wardrobeState is MascotWardrobeLoaded &&
            wardrobeState.equippedItem != null
        ? wardrobeState.equippedItem!.emoji
        : '🎧';

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withValues(alpha: 0.14),
              AppTheme.secondaryColor.withValues(alpha: 0.08),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 78,
                      height: 78,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFFF8A00), Color(0xFFE52E71)],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('🦊', style: TextStyle(fontSize: 42)),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Text(equippedEmoji, style: const TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Lv.${stats.level} • ${englishOnly ? stats.rankTitleEn : stats.rankTitle}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Chip(
                            avatar: const Icon(Icons.bolt, color: Colors.amber, size: 16),
                            label: Text(
                              '${stats.xp} XP',
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        englishOnly ? stats.moodLabelEn : stats.moodLabel,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: stats.levelProgress,
                                minHeight: 8,
                                backgroundColor: Colors.black12,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppTheme.primaryColor,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${stats.xp}/${stats.nextLevelTargetXp}',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.battery_charging_full, color: AppTheme.successColor, size: 18),
                const SizedBox(width: 6),
                Text(
                  '${_tr('Энергия Спарки', 'Sparky Energy')}: ${stats.energy}%',
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: stats.energy / 100.0,
                      minHeight: 7,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.successColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (!englishOnly) ...[
              const SizedBox(height: 8),
              Text(
                'Подсказка: нажми «Угостить», чтобы поднять настроение Спарки, или «Голос Спарки», чтобы услышать поддержку на английском.',
                style: TextStyle(
                  fontSize: 11,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onFeed,
                    icon: const Text('🍓', style: TextStyle(fontSize: 16)),
                    label: Text(_tr('Угостить (+15%)', 'Treat (+15%)')),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      audioService.speakText(
                        'Hey friend! You are on a ${stats.streakDays} day streak! Keep going!',
                      );
                    },
                    icon: const Icon(Icons.volume_up_rounded),
                    label: Text(_tr('Голос Спарки', 'Sparky Voice')),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyQuestsSection extends StatelessWidget {
  final List<DailyQuestEntity> quests;
  final bool englishOnly;
  final ValueChanged<String> onClaim;

  const _DailyQuestsSection({
    required this.quests,
    required this.englishOnly,
    required this.onClaim,
  });

  (String, String) _localizedQuest(DailyQuestEntity q) {
    if (!englishOnly) return (q.title, q.description);
    return switch (q.questType) {
      'voice' => ('Voice of the Day', 'Record 1 voice answer and play it back'),
      'tasks' => ('Grammar Ace', 'Complete 3 OGE, VPR, or grammar exercises'),
      'srs' => ('Fox Memory', 'Review 5 flashcards in SRS deck'),
      'duel' => ('Blitz Duel', 'Finish 1 quiz duel against Sparky'),
      _ => (q.title, q.description),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          englishOnly ? '🎯 Daily Quests from Sparky' : '🎯 Квесты дня от Спарки',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          englishOnly
              ? 'Complete tasks in any trainer to unlock bonus XP.'
              : 'Пояснение: прогресс засчитывается сам во время тренировок; когда шкала заполнится, нажми «Забрать».',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 10),
        ...quests.map(
          (q) {
            final (qTitle, qDesc) = _localizedQuest(q);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: q.canClaim
                      ? AppTheme.accentColor
                      : q.isClaimed
                          ? AppTheme.successColor.withValues(alpha: 0.4)
                          : Colors.grey.withValues(alpha: 0.2),
                  width: q.canClaim ? 1.8 : 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.12),
                      child: Text(q.emoji, style: const TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  qTitle,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                '+${q.xpReward} XP',
                                style: const TextStyle(
                                  color: AppTheme.accentColor,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            qDesc,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: LinearProgressIndicator(
                                    value: q.progress,
                                    minHeight: 6,
                                    backgroundColor: Colors.black12,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      q.isCompleted
                                          ? AppTheme.successColor
                                          : AppTheme.primaryColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${q.currentCount.clamp(0, q.targetCount)}/${q.targetCount}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (q.isClaimed)
                      Chip(
                        label: Text(
                          englishOnly ? 'Done ✅' : 'Готово ✅',
                          style: const TextStyle(fontSize: 11),
                        ),
                        visualDensity: VisualDensity.compact,
                      )
                    else if (q.canClaim)
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.accentColor,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        onPressed: () => onClaim(q.id),
                        child: Text(
                          englishOnly ? 'Claim' : 'Забрать',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _WeeklyActivityChart extends StatelessWidget {
  final List<DailyActivityStatEntity> history;
  final bool englishOnly;

  const _WeeklyActivityChart({
    required this.history,
    required this.englishOnly,
  });

  String _shortDayLabel(String dateKey) {
    final parsed = DateTime.tryParse(dateKey);
    if (parsed == null) return dateKey.substring(dateKey.length - 2);
    const namesRu = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
    const namesEn = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final list = englishOnly ? namesEn : namesRu;
    return list[(parsed.weekday - 1).clamp(0, 6)];
  }

  @override
  Widget build(BuildContext context) {
    final maxXp = history.fold<int>(
      40,
      (prev, e) => e.xpEarned > prev ? e.xpEarned : prev,
    );

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              englishOnly
                  ? '📊 7-Day Activity (XP saved in Drift)'
                  : '📊 Активность за 7 дней (XP в Drift)',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 130,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: history.map((day) {
                  final ratio = (day.xpEarned / maxXp).clamp(0.06, 1.0);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${day.xpEarned}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Flexible(
                            child: FractionallySizedBox(
                              heightFactor: ratio,
                              child: Container(
                                width: 22,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: day.xpEarned > 0
                                        ? const [AppTheme.primaryColor, AppTheme.secondaryColor]
                                        : [Colors.grey.shade400, Colors.grey.shade500],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _shortDayLabel(day.dateKey),
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsMetricsGrid extends StatelessWidget {
  final SparkyStatsEntity stats;
  final bool englishOnly;

  const _StatsMetricsGrid({
    required this.stats,
    required this.englishOnly,
  });

  @override
  Widget build(BuildContext context) {
    final items = englishOnly
        ? [
            ('🔥 Streak', '${stats.streakDays}d'),
            ('🎙️ Voice takes', '${stats.voiceRecordingsCount}'),
            ('⚔️ Duel wins', '${stats.duelsWon}/${stats.duelsPlayed}'),
            ('🏆 Quests done', '${stats.questsCompletedCount}'),
          ]
        : [
            ('🔥 Стрик', '${stats.streakDays} дн.'),
            ('🎙️ Записей голоса', '${stats.voiceRecordingsCount}'),
            ('⚔️ Побед в дуэлях', '${stats.duelsWon}/${stats.duelsPlayed}'),
            ('🏆 Квестов закрыто', '${stats.questsCompletedCount}'),
          ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) {
        final (label, value) = items[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/audio/hybrid_audio_playback_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/confetti_overlay.dart';
import '../../../../core/widgets/immersion_mode_toggle_button.dart';
import '../../../sparky_progress/domain/entities/sparky_progress_entity.dart';
import '../../../sparky_progress/presentation/sparky_activity_reporter.dart';
import '../mascot_duel_bloc.dart';
import '../mascot_duel_event.dart';
import '../mascot_duel_state.dart';

class MascotDuelScreen extends StatefulWidget {
  final HybridAudioPlaybackService audioService;

  const MascotDuelScreen({
    super.key,
    required this.audioService,
  });

  @override
  State<MascotDuelScreen> createState() => _MascotDuelScreenState();
}

class _MascotDuelScreenState extends State<MascotDuelScreen> {
  Timer? _gameTimer;
  final Random _random = Random();
  int _sparkyCounter = 0;

  @override
  void initState() {
    super.initState();
    _startDuel();
  }

  void _startDuel() {
    _gameTimer?.cancel();
    context.read<MascotDuelBloc>().add(const StartDuelEvent());
    _sparkyCounter = 0;

    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      final bloc = context.read<MascotDuelBloc>();
      if (bloc.state is MascotDuelInProgress) {
        bloc.add(const TickDuelTimerEvent());

        _sparkyCounter++;
        // Sparky attempts to answer every 3 seconds
        if (_sparkyCounter % 3 == 0) {
          final sparkyIsCorrect = _random.nextDouble() < 0.75;
          bloc.add(SparkyAnswerEvent(sparkyIsCorrect));
        }
      } else if (bloc.state is MascotDuelFinished) {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, englishOnly, tr) => Scaffold(
        appBar: AppBar(
          title: Text(tr('⚔️ Блиц-дуэль со Спарки (60с)', '⚔️ Sparky Blitz Duel (60s)')),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: ImmersionModeToggleButton(),
            ),
          ],
        ),
        body: BlocConsumer<MascotDuelBloc, MascotDuelState>(
          listener: (context, state) {
            if (state is MascotDuelFinished) {
              _gameTimer?.cancel();
              reportSparkyActivity(
                context,
                activityType: state.isUserWinner
                    ? SparkyActivityType.duelWon
                    : SparkyActivityType.duelPlayed,
                xpEarned: state.xpEarned,
                studyMinutes: 2,
              );
              if (state.isUserWinner) {
                widget.audioService.playVictorySound();
              }
            }
          },
          builder: (context, state) {
            return switch (state) {
              MascotDuelInitial() || MascotDuelLoading() =>
                const Center(child: CircularProgressIndicator()),
              MascotDuelErrorState(message: final m) => Center(child: Text('${tr('Ошибка', 'Error')}: $m')),
              MascotDuelInProgress() => _buildActiveDuel(context, state, tr),
              MascotDuelFinished() => _buildFinishedDuel(context, state, tr),
            };
          },
        ),
      ),
    );
  }

  Widget _buildActiveDuel(
    BuildContext context,
    MascotDuelInProgress state,
    String Function(String, String) tr,
  ) {
    final q = state.currentQuestion;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(tr('👤 Ты', '👤 You'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(
                        '${state.userScore}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: state.secondsRemaining <= 10 ? const Color(0xFFFEE2E2) : const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '⏱️ ${state.secondsRemaining} ${tr('сек', 'sec')}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: state.secondsRemaining <= 10 ? AppTheme.errorColor : AppTheme.primaryColor,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(tr('🦊 Спарки', '🦊 Sparky'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(
                        '${state.sparkyScore}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.accentColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${tr('Вопрос', 'Question')} ${state.currentQuestionIndex + 1} • ${q.type}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      q.prompt,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    for (int i = 0; i < q.options.length; i++) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _getOptionColor(state, i),
                            foregroundColor: _getOptionTextColor(state, i),
                            minimumSize: const Size.fromHeight(50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ),
                          onPressed: state.lastChosenIndex == null
                              ? () {
                                  context.read<MascotDuelBloc>().add(
                                        AnswerDuelQuestionEvent(i),
                                      );
                                }
                              : null,
                          child: Text(
                            q.options[i],
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getOptionColor(MascotDuelInProgress state, int index) {
    if (state.lastChosenIndex == null) {
      return Colors.white;
    }
    if (index == state.currentQuestion.correctIndex) {
      return const Color(0xFFDCFCE7);
    }
    if (index == state.lastChosenIndex && state.lastIsCorrect == false) {
      return const Color(0xFFFEE2E2);
    }
    return Colors.white;
  }

  Color _getOptionTextColor(MascotDuelInProgress state, int index) {
    if (state.lastChosenIndex == null) {
      return Colors.black87;
    }
    if (index == state.currentQuestion.correctIndex) {
      return AppTheme.successColor;
    }
    if (index == state.lastChosenIndex && state.lastIsCorrect == false) {
      return AppTheme.errorColor;
    }
    return Colors.black54;
  }

  Widget _buildFinishedDuel(
    BuildContext context,
    MascotDuelFinished state,
    String Function(String, String) tr,
  ) {
    final title = state.isUserWinner
        ? tr('🏆 Ты победил Спарки!', '🏆 You beat Sparky!')
        : (state.isDraw
            ? tr('🤝 Боевая ничья!', '🤝 Close Draw!')
            : tr('🦊 Спарки победил!', '🦊 Sparky Won!'));

    final subtitle = state.isUserWinner
        ? tr(
            'Невероятная скорость и точность! Спарки аплодирует стоя.',
            'Amazing speed and accuracy! Sparky is cheering for you.',
          )
        : (state.isDraw
            ? tr(
                'Вы шли ноздря в ноздрю! Отличный результат!',
                'Neck and neck! Great match!',
              )
            : tr(
                'Лисёнок сегодня был быстрее. Потренируйся и возьми реванш!',
                'Sparky was faster this round. Practice and go for a rematch!',
              ));

    return ConfettiOverlay(
      isPlaying: state.isUserWinner,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    state.isUserWinner ? '🎉🦊🥇' : (state.isDraw ? '🤝✨' : '🦊💪'),
                    style: const TextStyle(fontSize: 54),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text('${tr('Ты', 'You')}:', style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            '${state.userScore}',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppTheme.primaryColor),
                          ),
                        ],
                      ),
                      const Text('VS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey)),
                      Column(
                        children: [
                          Text('${tr('Спарки', 'Sparky')}:', style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            '${state.sparkyScore}',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppTheme.accentColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Chip(
                    backgroundColor: AppTheme.accentColor.withAlpha(40),
                    avatar: const Icon(Icons.star, color: AppTheme.accentColor),
                    label: Text(
                      '+${state.xpEarned} XP ${tr('получено!', 'earned!')}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: _startDuel,
                    icon: const Icon(Icons.replay),
                    label: Text(tr('Сыграть реванш (60с)', 'Play Rematch (60s)')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

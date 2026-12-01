import 'package:flutter/material.dart';
import '../audio/hybrid_audio_playback_service.dart';
import '../theme/app_theme.dart';

class GlobalAudioSeekDock extends StatelessWidget {
  final HybridAudioPlaybackService audioService;

  const GlobalAudioSeekDock({
    super.key,
    required this.audioService,
  });

  String _fmt(Duration d) {
    final mins = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: audioService.hasActiveAudioNotifier,
      builder: (context, active, _) {
        if (!active) return const SizedBox.shrink();

        return Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(18),
                color: Theme.of(context).colorScheme.surfaceContainerHigh,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppTheme.primaryColor.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.graphic_eq_rounded, size: 18, color: AppTheme.primaryColor),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ValueListenableBuilder<String?>(
                              valueListenable: audioService.activeTitleNotifier,
                              builder: (_, title, __) => Text(
                                title ?? 'Audio Playback',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          ValueListenableBuilder<double>(
                            valueListenable: audioService.speedNotifier,
                            builder: (_, spd, __) {
                              final nextSpd = spd < 0.95
                                  ? 1.0
                                  : (spd < 1.15 ? 1.2 : 0.8);
                              return InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () => audioService.setPlaybackSpeed(nextSpd),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${spd.toStringAsFixed(1)}x',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            visualDensity: VisualDensity.compact,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                            onPressed: () => audioService.stop(),
                          ),
                        ],
                      ),
                      if (audioService.supportsSeek)
                        StreamBuilder<Duration?>(
                          stream: audioService.durationStream,
                          builder: (context, durSnap) {
                            final total = durSnap.data ?? Duration.zero;
                            return StreamBuilder<Duration>(
                              stream: audioService.positionStream,
                              builder: (context, posSnap) {
                                final pos = posSnap.data ?? Duration.zero;
                                final maxMs = total.inMilliseconds > 0
                                    ? total.inMilliseconds.toDouble()
                                    : 1.0;
                                final curMs = pos.inMilliseconds
                                    .clamp(0, total.inMilliseconds > 0 ? total.inMilliseconds : 1)
                                    .toDouble();

                                return Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.replay_5_rounded, size: 20),
                                      visualDensity: VisualDensity.compact,
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                                      onPressed: () => audioService.seekRelative(const Duration(seconds: -5)),
                                    ),
                                    StreamBuilder<bool>(
                                      stream: audioService.isPlayingStream,
                                      initialData: audioService.isPlaying,
                                      builder: (_, playSnap) {
                                        final playing = playSnap.data ?? false;
                                        return IconButton(
                                          icon: Icon(
                                            playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                                            size: 26,
                                            color: AppTheme.primaryColor,
                                          ),
                                          visualDensity: VisualDensity.compact,
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                          onPressed: () => audioService.togglePlayPause(),
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.forward_5_rounded, size: 20),
                                      visualDensity: VisualDensity.compact,
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                                      onPressed: () => audioService.seekRelative(const Duration(seconds: 5)),
                                    ),
                                    Text(_fmt(pos), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
                                    Expanded(
                                      child: SliderTheme(
                                        data: SliderTheme.of(context).copyWith(
                                          trackHeight: 3,
                                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                                          overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                                        ),
                                        child: Slider(
                                          value: curMs,
                                          max: maxMs,
                                          onChanged: (val) => audioService.seek(
                                            Duration(milliseconds: val.round()),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Text(_fmt(total), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

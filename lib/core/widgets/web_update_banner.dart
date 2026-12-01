import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../update/web_update_checker.dart';
import 'immersion_mode_toggle_button.dart';

class WebUpdateBanner extends StatelessWidget {
  const WebUpdateBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<WebUpdateState>(
      valueListenable: WebUpdateChecker.instance,
      builder: (context, updateState, _) {
        if (!updateState.updateAvailable) {
          return const SizedBox.shrink();
        }
        return ImmersionBuilder(
          builder: (context, englishOnly, tr) => Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F766E), Color(0xFF2563EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.system_update_alt_rounded, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    tr(
                      'Вышла свежая версия! Нажми «Обновить», чтобы очистить кэш и загрузить её.',
                      'A new version is live! Tap Update to clear cache and reload.',
                    ),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F766E),
                  ),
                  onPressed: () => WebUpdateChecker.instance.applyUpdateNow(),
                  child: Text(tr('Обновить', 'Update')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

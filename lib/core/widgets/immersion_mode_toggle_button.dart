import 'package:flutter/material.dart';
import '../settings/immersion_mode_controller.dart';
import '../theme/app_theme.dart';

/// Reactive wrapper providing [englishOnly] and a [tr] helper to any screen.
class ImmersionBuilder extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    bool englishOnly,
    String Function(String ru, String en) tr,
  ) builder;

  const ImmersionBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, englishOnly, _) {
        return builder(context, englishOnly, (ru, en) => englishOnly ? en : ru);
      },
    );
  }
}

/// Compact AppBar toggle switching between RU/EN helper mode and pure EN immersion.
class ImmersionModeToggleButton extends StatelessWidget {
  final bool showSnackBarOnToggle;

  const ImmersionModeToggleButton({
    super.key,
    this.showSnackBarOnToggle = true,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ImmersionModeController.instance,
      builder: (context, isEnglishOnly, _) {
        return Tooltip(
          message: isEnglishOnly
              ? 'EN Only: полное погружение. Нажми, чтобы включить пояснения на русском.'
              : 'RU/EN: английский с подсказками на русском. Нажми для режима EN Only.',
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () async {
              await ImmersionModeController.instance.toggle();
              if (!showSnackBarOnToggle || !context.mounted) return;
              final nowEnglishOnly = ImmersionModeController.instance.isEnglishOnly;
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    duration: const Duration(seconds: 2),
                    content: Text(
                      nowEnglishOnly
                          ? '🇬🇧 EN Only: полное погружение без русских подсказок'
                          : '🇷🇺/🇬🇧 RU/EN: добавлены пояснения и подсказки на русском',
                    ),
                  ),
                );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isEnglishOnly
                    ? const Color(0xFF0F766E)
                    : AppTheme.primaryColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isEnglishOnly
                      ? const Color(0xFF0F766E)
                      : AppTheme.primaryColor.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isEnglishOnly ? Icons.language : Icons.translate,
                    size: 15,
                    color: isEnglishOnly ? Colors.white : AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    isEnglishOnly ? 'EN Only' : 'RU/EN',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: isEnglishOnly ? Colors.white : AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

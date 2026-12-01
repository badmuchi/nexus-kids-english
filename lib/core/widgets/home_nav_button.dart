import 'package:flutter/material.dart';
import '../navigation/app_shell_controller.dart';
import '../widgets/immersion_mode_toggle_button.dart';

/// Compact AppBar button to jump directly back to the Home tab from nested screens.
class HomeNavButton extends StatelessWidget {
  const HomeNavButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ImmersionBuilder(
      builder: (context, _, tr) => IconButton(
        icon: const Icon(Icons.home_outlined),
        tooltip: tr('На главную', 'Back to Home'),
        onPressed: () => AppShellController.instance.goHome(context),
      ),
    );
  }
}

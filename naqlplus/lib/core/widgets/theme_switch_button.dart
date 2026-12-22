import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../formatting.dart';
import '../theme/theme_mode.dart';

class ThemeSwitchButton extends ConsumerWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      onPressed: () => ref
          .read(themeModeProvider.notifier)
          .choose(isDark ? ThemeMode.light : ThemeMode.dark),
      tooltip: isDark ? context.l10n.switchToLight : context.l10n.switchToDark,
      icon: Icon(isDark ? LucideIcons.sun : LucideIcons.moon),
    );
  }
}

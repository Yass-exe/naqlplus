import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// A place or a time that opens a choice when tapped.
class StopField extends StatelessWidget {
  const StopField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    this.trailing,
    super.key,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  /// Replaces the small arrow.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Material(
      color: colors.surfaceContainerLowest.withValues(alpha: 0.7),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: text.bodyMedium),
                    Text(value, style: text.titleLarge),
                  ],
                ),
              ),
              trailing ?? const Icon(LucideIcons.chevronDown, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

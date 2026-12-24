import 'package:material_ui/material_ui.dart';

/// One choice among a few, such as a day or a language.
class PickChip extends StatelessWidget {
  const PickChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: isSelected ? colors.onPrimary : colors.onSurface,
      ),
      showCheckmark: false,
      selected: isSelected,
      onSelected: (_) => onTap(),
    );
  }
}

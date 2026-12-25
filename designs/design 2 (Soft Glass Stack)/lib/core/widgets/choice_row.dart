import 'package:material_ui/material_ui.dart';

/// One way to travel, with its price. The chosen one is filled.
class ChoiceRow extends StatelessWidget {
  const ChoiceRow({
    required this.icon,
    required this.title,
    required this.body,
    required this.isSelected,
    required this.onTap,
    this.price,
    super.key,
  });

  final IconData icon;
  final String title;
  final String body;

  /// Null while it is not known.
  final String? price;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Semantics(
        selected: isSelected,
        child: Material(
          color: isSelected
              ? colors.surfaceContainerLowest.withValues(alpha: 0.85)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 28,
                    color: isSelected ? colors.primary : colors.onSurface,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            spacing: 12,
                            children: [
                              Text(title, style: text.titleMedium),
                              if (price case final price?)
                                Text(price, style: text.titleMedium),
                            ],
                          ),
                        ),
                        Text(body, style: text.bodyMedium),
                      ],
                    ),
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

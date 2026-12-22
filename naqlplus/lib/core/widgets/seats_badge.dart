import 'package:material_ui/material_ui.dart';

import '../formatting.dart';

/// Seats left, in words. Highlighted when only a few remain.
class SeatsBadge extends StatelessWidget {
  const SeatsBadge(this.seatsLeft, {super.key});

  final int seatsLeft;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final fewLeft = seatsLeft > 0 && seatsLeft <= 3;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fewLeft ? colors.tertiaryContainer : colors.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Text(
          context.l10n.seatsLeft(seatsLeft),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: fewLeft ? colors.onTertiaryContainer : colors.onSurface,
          ),
        ),
      ),
    );
  }
}

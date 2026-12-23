import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/// A frosted panel. The fill stays strong enough for text to be readable
/// over any background.
class Glass extends StatelessWidget {
  const Glass({
    required this.child,
    this.radius = 26,
    this.fill,
    this.edge,
    super.key,
  });

  final Widget child;
  final double radius;
  final Color? fill;

  /// Edge colour, for panels that lie on other panels.
  final Color? edge;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final borderRadius = BorderRadius.circular(radius);
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color:
                fill ??
                colors.surfaceContainerLowest.withValues(
                  alpha: isLight ? 0.68 : 0.66,
                ),
            borderRadius: borderRadius,
            border: Border.all(
              color:
                  edge ?? Colors.white.withValues(alpha: isLight ? 0.7 : 0.14),
            ),
          ),
          child: Material(type: MaterialType.transparency, child: child),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

/// The mountain photo behind the glass, left clear: all text sits on glass.
class PhotoBackground extends StatelessWidget {
  const PhotoBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/djurdjura.jpg',
          fit: BoxFit.cover,
          alignment: const Alignment(-0.35, 0),
          excludeFromSemantics: true,
        ),
        if (!isLight) ColoredBox(color: surface.withValues(alpha: 0.5)),
        child,
      ],
    );
  }
}

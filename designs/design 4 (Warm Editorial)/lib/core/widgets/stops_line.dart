import 'package:material_ui/material_ui.dart';

/// Departure above destination, joined by a line like the one on the map.
class StopsLine extends StatelessWidget {
  const StopsLine({
    required this.from,
    required this.to,
    this.style,
    this.gap = 14,
    super.key,
  });

  final String from;
  final String to;
  final TextStyle? style;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final textStyle = style ?? Theme.of(context).textTheme.titleMedium;
    Widget row(String name, {required bool filled}) => Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled ? color : null,
            border: Border.all(color: color, width: 3),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: Text(name, style: textStyle)),
      ],
    );
    // Half a line of text: where the centre of each dot sits.
    final dotCentre =
        MediaQuery.textScalerOf(context).scale(textStyle?.fontSize ?? 16) *
        (textStyle?.height ?? 1.2) /
        2;
    return Stack(
      children: [
        PositionedDirectional(
          start: 5.5,
          top: dotCentre + 6,
          bottom: dotCentre + 6,
          child: Container(width: 3, color: color),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            row(from, filled: false),
            SizedBox(height: gap),
            row(to, filled: true),
          ],
        ),
      ],
    );
  }
}

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A full-width picture with the title set on paper that cuts into it.
class CutInTitle extends StatelessWidget {
  const CutInTitle({
    required this.picture,
    required this.height,
    required this.title,
    this.cut = 62,
    super.key,
  });

  final Widget picture;
  final double height;
  final Widget title;

  /// How far the paper reaches up into the picture.
  final double cut;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      SizedBox(height: height, width: double.infinity, child: picture),
      Padding(
        padding: EdgeInsetsDirectional.only(
          // Android can report a screen height of zero for the first frame.
          top: math.max(0, height - cut),
          end: 56,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadiusDirectional.only(
              topEnd: Radius.circular(28),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: SizedBox(width: double.infinity, child: title),
          ),
        ),
      ),
    ],
  );
}

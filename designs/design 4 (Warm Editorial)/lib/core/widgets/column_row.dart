import 'package:material_ui/material_ui.dart';

/// The magazine grid: a narrow left column for times and labels, and a wide
/// one for everything else. Every section hangs on the same line.
class ColumnRow extends StatelessWidget {
  const ColumnRow({required this.child, this.label, super.key});

  static const margin = 20.0;
  static const labelWidth = 84.0;

  final Widget? label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(width: margin),
      SizedBox(
        width: labelWidth,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(end: 10),
          child: label == null
              ? null
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.topStart,
                  child: label,
                ),
        ),
      ),
      Expanded(child: child),
      const SizedBox(width: margin),
    ],
  );
}

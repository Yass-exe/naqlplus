import 'package:material_ui/material_ui.dart';

/// A main button that shows it is working and can't be pressed twice.
class BusyButton extends StatelessWidget {
  const BusyButton({
    required this.label,
    required this.isBusy,
    required this.onPressed,
    super.key,
  });

  final String label;
  final bool isBusy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: isBusy ? null : onPressed,
    child: isBusy
        ? const SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          )
        : Text(label, textAlign: TextAlign.center),
  );
}

import 'package:material_ui/material_ui.dart';

/// A sentence with the passenger's name in the accent colour.
class NameText extends StatelessWidget {
  const NameText(this.sentence, {required this.name, this.style, super.key});

  /// A translation that takes the name, such as `l10n.goodMorning`.
  final String Function(String name) sentence;
  final String name;
  final TextStyle? style;

  // Marks where the translation puts the name. Never shown.
  static const _marker = '\u0001';

  @override
  Widget build(BuildContext context) {
    final parts = sentence(_marker).split(_marker);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: parts.first),
          TextSpan(
            text: name,
            style: TextStyle(color: Theme.of(context).colorScheme.tertiary),
          ),
          TextSpan(text: parts.last),
        ],
      ),
      style: style ?? Theme.of(context).textTheme.headlineMedium,
      textAlign: TextAlign.center,
    );
  }
}

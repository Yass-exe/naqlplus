import 'package:material_ui/material_ui.dart';

import 'glass_page.dart';

/// The title of a page, with one line that says what it holds.
class PageTitle extends StatelessWidget {
  const PageTitle(this.title, {this.body, super.key});

  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return GlassPanel(
      child: Column(
        children: [
          Text(title, style: text.headlineMedium, textAlign: TextAlign.center),
          if (body case final body?) ...[
            const SizedBox(height: 6),
            Text(body, style: text.bodyLarge, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}

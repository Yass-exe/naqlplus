import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_sheet.dart';

/// Emergency numbers in Algeria. A tap opens the phone with the number
/// already typed; the passenger still presses the call button.
Future<void> showSafety(BuildContext context) =>
    showGlassSheet(context, child: const _Safety());

class _Safety extends StatelessWidget {
  const _Safety();

  Future<void> _dial(BuildContext context, String number) async {
    var isOpen = false;
    try {
      isOpen = await launchUrl(Uri(scheme: 'tel', path: number));
    } on Exception {
      // No phone app, as on most computers.
    }
    if (!isOpen && context.mounted) {
      Navigator.of(context).pop();
      context.showMessage(context.l10n.dialFailed(number));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(l10n.safety, style: text.headlineMedium),
        const SizedBox(height: 6),
        Text(
          l10n.safetyBody,
          style: text.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        for (final (name, number) in [
          (l10n.police, '17'),
          (l10n.gendarmerie, '1055'),
          (l10n.civilProtection, '1021'),
        ])
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            leading: const Icon(LucideIcons.phone, size: 20),
            title: Text(name, style: text.titleMedium),
            trailing: Text(number, style: text.titleLarge),
            onTap: () => _dial(context, number),
          ),
        const SizedBox(height: 10),
        Text(
          l10n.safetyTips,
          style: text.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

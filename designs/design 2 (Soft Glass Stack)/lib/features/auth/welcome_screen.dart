import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/name_text.dart';
import '../../core/widgets/photo_background.dart';
import '../../data/providers.dart';

/// Shown once after logging in: the passenger's name, large, over the view.
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final name = ref.watch(sessionProvider)?.name ?? '';
    final panel = GlassPanel(
      child: Column(
        children: [
          NameText(
            l10n.welcomeName,
            name: name,
            style: text.displaySmall?.copyWith(fontSize: 42),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.welcomeBody,
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => context.go('/'),
              child: Text(l10n.letsGo),
            ),
          ),
        ],
      ),
    );
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: pageInset(context, width: 460),
                vertical: 20,
              ),
              child: MediaQuery.disableAnimationsOf(context)
                  ? panel
                  : panel.animate().slideY(
                      begin: 0.12,
                      duration: 420.ms,
                      curve: Curves.easeOutCubic,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

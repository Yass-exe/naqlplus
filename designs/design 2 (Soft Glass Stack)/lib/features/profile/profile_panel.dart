import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass.dart';
import '../../data/models/booking.dart';
import '../../data/providers.dart';

/// Slides in from the side when the passenger swipes, or taps their icon.
class ProfilePanel extends ConsumerWidget {
  const ProfilePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passenger = ref.watch(sessionProvider);
    // For one moment after logging out, before the login screen shows.
    if (passenger == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final taken = (ref.watch(historyProvider).value ?? const [])
        .where((booking) => booking.status != BookingStatus.canceled)
        .length;
    final phone = passenger.phone.replaceFirstMapped(
      RegExp(r'^(\d{4})(\d{2})(\d{2})(\d{2})$'),
      (match) => '${match[1]} ${match[2]} ${match[3]} ${match[4]}',
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 0, 12),
        child: SizedBox(
          width: (MediaQuery.sizeOf(context).width * 0.84).clamp(0, 360),
          child: Glass(
            radius: 36,
            fill: colors.surfaceContainerLowest.withValues(alpha: 0.86),
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                tooltip: l10n.closeProfile,
                                icon: const Icon(LucideIcons.x),
                              ),
                            ),
                            CircleAvatar(
                              radius: 42,
                              backgroundColor: colors.primaryContainer,
                              foregroundColor: colors.onPrimaryContainer,
                              child: const Icon(LucideIcons.user, size: 38),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              passenger.name,
                              textAlign: TextAlign.center,
                              style: text.headlineMedium?.copyWith(
                                color: colors.tertiary,
                              ),
                            ),
                            const SizedBox(height: 24),
                            FactRow(
                              l10n.usernameField,
                              '@${passenger.username}',
                            ),
                            FactRow(l10n.phoneField, phone),
                            FactRow(l10n.tripsTaken, '$taken'),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 32),
                          child: SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  ref.read(sessionProvider.notifier).logOut(),
                              icon: const Icon(LucideIcons.logOut, size: 20),
                              label: Text(l10n.logOut),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/l10n/locale.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/pick_chip.dart';
import '../../data/models/booking.dart';
import '../../data/models/driver_work.dart';
import '../../data/providers.dart';

/// Slides over Home when the passenger swipes, or taps their icon. Every line
/// already says what is behind it.
class SideBar extends ConsumerWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passenger = ref.watch(sessionProvider);
    if (passenger == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final history = ref.watch(historyProvider).value;
    final favorites = ref.watch(favoritesProvider).value;
    final destinations = ref.watch(frequentDestinationsProvider).value;
    final trips = (history ?? <Booking>[])
        .where((booking) => booking.status != BookingStatus.canceled)
        .length;
    final places = ref.watch(savedPlacesProvider).value;
    final wallet = ref.watch(walletProvider).value;
    final work = ref.watch(driverWorkProvider).value;
    final language = Localizations.localeOf(context).languageCode;

    void open(String path) {
      final router = GoRouter.of(context);
      Navigator.of(context).pop();
      router.go(path);
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 0, 12),
        child: SizedBox(
          width: (MediaQuery.sizeOf(context).width * 0.82).clamp(0, 350),
          child: Glass(
            radius: 36,
            fill: colors.surfaceContainerLowest.withValues(alpha: 0.88),
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          24,
                          14,
                          10,
                          14,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                passenger.name,
                                style: text.displaySmall?.copyWith(
                                  color: colors.tertiary,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              tooltip: l10n.closeMenu,
                              icon: const Icon(LucideIcons.x),
                            ),
                          ],
                        ),
                      ),
                      _MenuRow(
                        icon: LucideIcons.user,
                        title: l10n.menuProfile,
                        detail: '@${passenger.username}',
                        isLatin: true,
                        onTap: () => open('/profile'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.history,
                        title: l10n.menuHistory,
                        detail: switch (history) {
                          null => '',
                          _ when trips == 0 => l10n.noTravelYet,
                          _ => l10n.travelTrips(trips),
                        },
                        onTap: () => open('/history'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.heart,
                        title: l10n.menuFavorites,
                        detail: favorites == null
                            ? ''
                            : l10n.savedCount(favorites.length),
                        onTap: () => open('/favorites'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.mapPin,
                        title: l10n.menuFrequent,
                        detail: switch (destinations) {
                          null => '',
                          [] => l10n.noTravelYet,
                          [final first, ...] => l10n.mostly(
                            context.stopName(first.to),
                          ),
                        },
                        onTap: () => open('/destinations'),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 14, 24, 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  LucideIcons.languages,
                                  size: 20,
                                  color: colors.primary,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    l10n.language,
                                    style: text.titleMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              children: [
                                for (final MapEntry(:key, :value)
                                    in LocaleNotifier.languages.entries)
                                  PickChip(
                                    label: value,
                                    isSelected: key == language,
                                    onTap: () => ref
                                        .read(localeProvider.notifier)
                                        .choose(key),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      _MenuRow(
                        icon: LucideIcons.star,
                        title: l10n.savedPlaces,
                        detail: places == null
                            ? ''
                            : l10n.placesCount(places.length),
                        onTap: () => open('/places'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.wallet,
                        title: l10n.wallet,
                        detail: l10n.price(wallet?.balance ?? 0),
                        onTap: () => open('/wallet'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.bell,
                        title: l10n.notices,
                        detail: l10n.unread(ref.watch(unreadProvider)),
                        onTap: () => open('/notices'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.users,
                        title: l10n.groups,
                        detail: l10n.groupDetail,
                        onTap: () => open('/groups'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.steeringWheel,
                        title: l10n.drive,
                        detail: switch (work?.approval) {
                          DriverApproval.approved =>
                            work!.isOnline ? l10n.online : l10n.offline,
                          DriverApproval.pending => l10n.drivePending,
                          _ => l10n.driveOff,
                        },
                        onTap: () => open('/drive'),
                      ),
                      _MenuRow(
                        icon: LucideIcons.lifeBuoy,
                        title: l10n.help,
                        detail: l10n.helpShort,
                        onTap: () => open('/help'),
                      ),
                    ],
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

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.title,
    required this.detail,
    required this.onTap,
    this.isLatin = false,
  });

  final IconData icon;
  final String title;
  final String detail;
  final VoidCallback onTap;

  /// Keeps "@name" in order inside an Arabic page.
  final bool isLatin;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
        child: Row(
          children: [
            Icon(icon, size: 24, color: colors.primary),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(title, style: text.titleMedium),
                  Text(
                    detail,
                    textDirection: isLatin ? TextDirection.ltr : null,
                    textAlign: isRtl ? TextAlign.right : TextAlign.left,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const ForwardIcon(),
          ],
        ),
      ),
    );
  }
}

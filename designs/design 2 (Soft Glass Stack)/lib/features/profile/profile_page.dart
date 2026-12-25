import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/photo_background.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/booking.dart';
import '../../data/models/passenger.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

/// The passenger, told by their travels: every route they took, seen through
/// the window.
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passenger = ref.watch(sessionProvider);
    // For one moment after logging out, before the login screen shows.
    if (passenger == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final now = ref.watch(clockProvider)();
    final travelled = [
      for (final booking in ref.watch(historyProvider).value ?? <Booking>[])
        if (booking.status != BookingStatus.canceled) booking.trip,
    ];
    final upcoming =
        (ref.watch(bookingsProvider).value ?? <Booking>[])
            .where((booking) => booking.isUpcoming(now))
            .toList()
          ..sort((a, b) => a.trip.departure.compareTo(b.trip.departure));
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
          minimum: const EdgeInsets.only(bottom: 12),
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    pageInset(context),
                    8,
                    pageInset(context),
                    8,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Glass(
                            child: IconButton(
                              onPressed: () => Navigator.of(context).maybePop(),
                              tooltip: MaterialLocalizations.of(context)
                                  .backButtonTooltip,
                              icon: const BackButtonIcon(),
                            ),
                          ),
                          Row(
                            children: [
                              Glass(
                                child: IconButton(
                                  onPressed: () =>
                                      context.push('/profile/edit'),
                                  tooltip: l10n.editProfile,
                                  icon: const Icon(LucideIcons.pencil),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Glass(child: ThemeSwitchButton()),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Column(
                        children: [
                          _Travels(passenger: passenger, trips: travelled),
                          const SizedBox(height: 16),
                          _NextTrip(upcoming.firstOrNull),
                          const SizedBox(height: 16),
                          Glass(
                            child: TextButton.icon(
                              onPressed: () =>
                                  ref.read(sessionProvider.notifier).logOut(),
                              icon: const Icon(LucideIcons.logOut, size: 18),
                              label: Text(l10n.logOut),
                            ),
                          ),
                        ],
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

class _Travels extends StatelessWidget {
  const _Travels({required this.passenger, required this.trips});

  final Passenger passenger;
  final List<Trip> trips;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final towns = {
      for (final trip in trips) ...[trip.from.id, trip.to.id],
    };
    final time = trips.fold(Duration.zero, (sum, trip) => sum + trip.duration);
    final phone = passenger.phone.replaceFirstMapped(
      RegExp(r'^(\d{4})(\d{2})(\d{2})(\d{2})$'),
      (match) => '${match[1]} ${match[2]} ${match[3]} ${match[4]}',
    );
    final quiet = text.bodyLarge?.copyWith(color: colors.onSurfaceVariant);
    return Glass(
      radius: 36,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 26),
        child: Column(
          children: [
            WindowMap.paths(
              // The map only frames its routes once, so a new trip needs a
              // new map.
              key: ValueKey(trips.length),
              paths: [for (final trip in trips) trip.path],
              label: l10n.travelMap,
              height: 230,
            ),
            const SizedBox(height: 22),
            Text(
              passenger.name,
              textAlign: TextAlign.center,
              style: text.displaySmall?.copyWith(
                fontSize: 44,
                color: colors.tertiary,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 18,
              children: [
                Text(
                  '@${passenger.username}',
                  textDirection: TextDirection.ltr,
                  style: quiet,
                ),
                Text(phone, textDirection: TextDirection.ltr, style: quiet),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              trips.isEmpty
                  ? l10n.travelEmpty
                  : l10n.travelSummary(
                      l10n.travelTrips(trips.length),
                      l10n.travelTowns(towns.length),
                      time.inHours,
                      time.inMinutes % 60,
                    ),
              style: text.titleMedium?.copyWith(height: 1.4),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the next booking, or the search when nothing is booked.
class _NextTrip extends StatelessWidget {
  const _NextTrip(this.booking);

  final Booking? booking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final booking = this.booking;
    final trip = booking?.trip;
    return Glass(
      radius: 30,
      child: InkWell(
        onTap: () => context.push(
          booking == null ? '/search' : '/bookings/${booking.code}',
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip == null ? l10n.noNextTrip : l10n.nextTrip,
                      style: text.bodyMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      trip == null
                          ? l10n.findTrip
                          : '${context.formatDay(trip.departure)}${context.comma}'
                                '${context.formatTime(trip.departure)}',
                      style: text.titleLarge,
                    ),
                    if (trip != null)
                      Text(
                        context.routeName(trip.from, trip.to),
                        style: text.bodyLarge,
                      ),
                  ],
                ),
              ),
              const ForwardIcon(),
            ],
          ),
        ),
      ),
    );
  }
}

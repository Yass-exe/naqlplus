import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/page_title.dart';
import '../../core/widgets/pick_chip.dart';
import '../../data/models/booking.dart';
import '../../data/models/ride.dart';
import '../../data/providers.dart';
import '../rides/ride_words.dart';

/// Every finished and canceled trip, by bus or by car, latest first. Rides
/// that are planned or happening now are on top of theirs.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  var _showRides = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final AsyncValue<List<Widget>> rows = _showRides
        ? ref
              .watch(ridesProvider)
              .whenData((rides) => [for (final ride in rides) RideRow(ride)])
        : ref
              .watch(historyProvider)
              .whenData(
                (bookings) => [
                  for (final booking in bookings) HistoryRow(booking),
                ],
              );
    return GlassPage(
      children: [
        PageTitle(l10n.history),
        const SizedBox(height: 14),
        Glass(
          radius: 30,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                PickChip(
                  label: l10n.segmentBuses,
                  isSelected: !_showRides,
                  onTap: () => setState(() => _showRides = false),
                ),
                PickChip(
                  label: l10n.segmentRides,
                  isSelected: _showRides,
                  onTap: () => setState(() => _showRides = true),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        switch (rows) {
          AsyncValue(value: []) => GlassPanel(
            child: Text(
              _showRides ? l10n.ridesEmpty : l10n.historyEmpty,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          AsyncValue(value: final rows?) => Glass(
            radius: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(children: rows),
            ),
          ),
          AsyncError() => GlassPanel(
            child: LoadError(
              onRetry: () =>
                  ref.invalidate(_showRides ? ridesProvider : bookingsProvider),
            ),
          ),
          _ => const GlassPanel(
            child: Center(child: CircularProgressIndicator()),
          ),
        },
      ],
    );
  }
}

/// One past trip, on Home and in the history.
class HistoryRow extends StatelessWidget {
  const HistoryRow(this.booking, {super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final isCanceled = booking.status == BookingStatus.canceled;
    return _Row(
      icon: isCanceled ? LucideIcons.circleX : LucideIcons.circleCheck,
      title: context.routeName(booking.trip.from, booking.trip.to),
      detail:
          '${context.formatDay(booking.trip.departure)}${context.comma}'
          '${isCanceled ? context.l10n.canceled : context.l10n.price(booking.total)}',
      onTap: () => context.push('/bookings/${booking.code}'),
    );
  }
}

class RideRow extends StatelessWidget {
  const RideRow(this.ride, {super.key});

  final Ride ride;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = switch (ride.status) {
      RideStatus.canceled => l10n.canceled,
      RideStatus.scheduled => l10n.statusScheduled,
      RideStatus.completed => l10n.price(ride.total),
      _ => l10n.statusLive,
    };
    return _Row(
      icon: kindWords(l10n, ride.request.kind).$1,
      title: context.rideRoute(ride),
      detail: '${context.formatMoment(ride.leavesAt)}${context.comma}$status',
      onTap: () => context.push('/rides/${ride.id}'),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.title,
    required this.detail,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Icon(icon, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: text.titleMedium),
                  Text(detail, style: text.bodyMedium),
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

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/stops_line.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

class TripDetailsScreen extends ConsumerWidget {
  const TripDetailsScreen({required this.tripId, super.key});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(tripProvider(tripId))) {
        AsyncData(value: final trip?) => _TripDetails(trip),
        AsyncData() => _Message(
          child: Text(
            context.l10n.tripNotFound,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        AsyncError() => _Message(
          child: LoadError(onRetry: () => ref.invalidate(tripProvider(tripId))),
        ),
        _ => const _Message(child: CircularProgressIndicator()),
      };
}

class _Message extends StatelessWidget {
  const _Message({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Center(
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    ),
  );
}

class _TripDetails extends StatelessWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final mapHeight = MediaQuery.sizeOf(context).height * 0.38;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: mapHeight,
            child: Stack(
              children: [
                Positioned.fill(
                  child: RouteMap(
                    trip: trip,
                    padding: const EdgeInsets.fromLTRB(44, 110, 44, 56),
                  ),
                ),
                PositionedDirectional(
                  start: 16,
                  top: MediaQuery.paddingOf(context).top + 8,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: theme.colorScheme.surfaceContainerLowest,
                      foregroundColor: theme.colorScheme.onSurface,
                      minimumSize: const Size.square(48),
                    ),
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    icon: const BackButtonIcon(),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StopsLine(
                  from: trip.from.name,
                  to: trip.to.name,
                  style: theme.textTheme.headlineMedium,
                  gap: 16,
                ),
                const SizedBox(height: 24),
                Text(
                  '${context.formatDay(trip.departure)}, '
                  '${context.formatTime(trip.departure)}'
                  ' – ${context.formatTime(trip.arrival)}',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(l10n.duration(trip.duration.inMinutes), style: muted),
                const SizedBox(height: 14),
                SeatsBadge(trip.seatsLeft),
                const SizedBox(height: 24),
                const Divider(height: 1),
                _Fact(
                  icon: LucideIcons.badgeCheck,
                  title: trip.operatorName,
                  detail: l10n.approvedOperator,
                ),
                _Fact(
                  icon: LucideIcons.bus,
                  title: l10n.vehicleSeats(trip.vehicle, trip.capacity),
                ),
                _Fact(
                  icon: LucideIcons.banknote,
                  title: l10n.paymentTitle,
                  detail: l10n.cancelRule(
                    '${context.formatDay(trip.cancelUntil)}, '
                    '${context.formatTime(trip.cancelUntil)}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Material(
        color: theme.colorScheme.surfaceContainerLowest,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.price(trip.price),
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(l10n.perSeat, style: muted),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  flex: 2,
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: trip.isFull ? null : context.showNotReady,
                      child: Text(
                        trip.isFull ? l10n.tripFull : l10n.bookSeat,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.title, this.detail});

  final IconData icon;
  final String title;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: theme.colorScheme.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                if (detail case final detail?)
                  Text(
                    detail,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/column_row.dart';
import '../../core/widgets/cut_in_title.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/seats_badge.dart';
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

/// The journey as a magazine page: the map as the picture, the two places
/// as the headline.
class _TripDetails extends StatelessWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final muted = text.bodyLarge?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Widget place(String name) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(name, style: text.displaySmall),
    );
    Widget icon(IconData data) =>
        Icon(data, size: 26, color: theme.colorScheme.primary);
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Stack(
            children: [
              CutInTitle(
                height: MediaQuery.sizeOf(context).height * 0.36,
                cut: 40,
                picture: IgnorePointer(
                  child: RouteMap(
                    trip: trip,
                    creditAtTop: true,
                    padding: const EdgeInsets.fromLTRB(44, 110, 44, 76),
                  ),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    place(trip.from.name),
                    Text(l10n.to, style: muted),
                    place(trip.to.name),
                  ],
                ),
              ),
              PositionedDirectional(
                start: 16,
                top: MediaQuery.paddingOf(context).top + 8,
                child: Material(
                  color: theme.colorScheme.surface,
                  shape: const CircleBorder(),
                  child: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    icon: const BackButtonIcon(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 36),
          ColumnRow(
            label: Text(
              context.formatTime(trip.departure),
              style: text.titleLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.formatDay(trip.departure), style: text.titleLarge),
                const SizedBox(height: 4),
                Text(
                  '${context.formatTime(trip.departure)}'
                  ' – ${context.formatTime(trip.arrival)}, '
                  '${l10n.duration(trip.duration.inMinutes)}',
                  style: muted,
                ),
                const SizedBox(height: 14),
                SeatsBadge(trip.seatsLeft),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ColumnRow(
            label: icon(LucideIcons.badgeCheck),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(trip.operatorName, style: text.titleMedium),
                const SizedBox(height: 4),
                Text(l10n.approvedOperator, style: muted),
                Text(
                  l10n.vehicleSeats(trip.vehicle, trip.capacity),
                  style: muted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          ColumnRow(
            label: icon(LucideIcons.banknote),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.paymentTitle, style: text.titleMedium),
                const SizedBox(height: 4),
                Text(
                  l10n.cancelRule(
                    '${context.formatDay(trip.cancelUntil)}, '
                    '${context.formatTime(trip.cancelUntil)}',
                  ),
                  style: muted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
      bottomNavigationBar: ColoredBox(
        color: theme.colorScheme.surfaceContainer,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: ColumnRow(
              label: Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(l10n.price(trip.price), style: text.titleLarge),
              ),
              child: FilledButton(
                onPressed: trip.isFull ? null : context.showNotReady,
                child: Text(
                  trip.isFull ? l10n.tripFull : l10n.bookSeat,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

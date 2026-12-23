import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/stops_line.dart';
import '../../core/widgets/ticket_paper.dart';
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

/// The whole ticket unfolded: map, journey, and a stub to book from.
class _TripDetails extends StatelessWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(backgroundColor: theme.colorScheme.surface),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final mapHeight = (constraints.maxHeight * 0.36).clamp(
                      150.0,
                      280.0,
                    );
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          TicketPaper(
                            tornBottom: true,
                            child: SizedBox(
                              height: mapHeight,
                              child: IgnorePointer(
                                child: RouteMap(
                                  trip: trip,
                                  padding: const EdgeInsets.all(40),
                                ),
                              ),
                            ),
                          ),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight - mapHeight,
                            ),
                            child: TicketPaper(
                              tornTop: true,
                              tornBottom: true,
                              child: _Journey(trip),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              TicketPaper(
                tornTop: true,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 20, 20, 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.price(trip.price),
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: FilledButton(
                          onPressed: trip.isFull ? null : context.showNotReady,
                          child: Text(
                            trip.isFull ? l10n.tripFull : l10n.bookSeat,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Journey extends StatelessWidget {
  const _Journey(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 16,
                  children: [
                    Text(
                      context.formatDay(trip.departure),
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      l10n.seatsLeft(trip.seatsLeft),
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${context.formatTime(trip.departure)}'
                  ' – ${context.formatTime(trip.arrival)}',
                  style: theme.textTheme.displaySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          StopsLine(
            from: trip.from.name,
            to: trip.to.name,
            gap: 18,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          Column(
            spacing: 10,
            children: [
              _Line(LucideIcons.badgeCheck, trip.operatorName),
              _Line(
                LucideIcons.bus,
                l10n.vehicleSeats(trip.vehicle, trip.capacity),
              ),
              _Line(LucideIcons.banknote, l10n.paymentTitle),
              _Line(
                LucideIcons.calendarX,
                l10n.cancelRule(
                  '${context.formatDay(trip.cancelUntil)}, '
                  '${context.formatTime(trip.cancelUntil)}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Icon(icon, size: 18),
      ),
      const SizedBox(width: 12),
      Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyLarge)),
    ],
  );
}

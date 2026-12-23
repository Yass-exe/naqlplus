import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/photo_background.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/window_map.dart';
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

/// One sheet of glass over the view, everything centred on it.
class _TripDetails extends StatelessWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final height = MediaQuery.sizeOf(context).height;
    Widget centred(String value, TextStyle? style) =>
        Text(value, style: style, textAlign: TextAlign.center);
    return Scaffold(
      extendBody: true,
      body: PhotoBackground(
        child: Builder(
          builder: (context) => ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 8,
              20,
              MediaQuery.paddingOf(context).bottom + 20,
            ),
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Glass(
                  child: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    icon: const BackButtonIcon(),
                  ),
                ),
              ),
              SizedBox(height: height * 0.11),
              Glass(
                radius: 36,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                  child: Column(
                    children: [
                      WindowMap(trip: trip, height: 200),
                      const SizedBox(height: 26),
                      centred(trip.from.name, text.headlineMedium),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 6),
                        child: Icon(LucideIcons.arrowDown, size: 22),
                      ),
                      centred(trip.to.name, text.headlineMedium),
                      const SizedBox(height: 18),
                      centred(
                        '${context.formatDay(trip.departure)}, '
                        '${context.formatTime(trip.departure)}'
                        ' – ${context.formatTime(trip.arrival)}',
                        text.titleMedium,
                      ),
                      const SizedBox(height: 14),
                      SeatsBadge(trip.seatsLeft),
                      const SizedBox(height: 30),
                      centred(trip.operatorName, text.titleMedium),
                      centred(l10n.approvedOperator, text.bodyLarge),
                      centred(
                        l10n.vehicleSeats(trip.vehicle, trip.capacity),
                        text.bodyLarge,
                      ),
                      const SizedBox(height: 20),
                      centred(l10n.paymentTitle, text.titleMedium),
                      centred(
                        l10n.cancelRule(
                          '${context.formatDay(trip.cancelUntil)}, '
                          '${context.formatTime(trip.cancelUntil)}',
                        ),
                        text.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Glass(
            radius: 38,
            fill: Theme.of(context).colorScheme.surfaceContainerLowest
                .withValues(alpha: 0.85),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(26, 10, 10, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(l10n.price(trip.price), style: text.titleLarge),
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
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

const _gap = 6.0;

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

/// The map, with one compact block of tiles at the bottom.
class _TripDetails extends StatelessWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final height = MediaQuery.sizeOf(context).height;
    final safe = MediaQuery.paddingOf(context);
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: RouteMap(
                trip: trip,
                creditAtTop: true,
                padding: EdgeInsets.fromLTRB(
                  48,
                  safe.top + 90,
                  48,
                  (safe.bottom + 390).clamp(0, height * 0.62),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: 8,
            top: safe.top + 6,
            child: Glass(
              radius: 16,
              child: IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: const BackButtonIcon(),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: height * 0.66),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(8, 0, 8, 8 + safe.bottom),
                child: Column(
                  spacing: _gap,
                  children: [
                    _TileRow(
                      children: [
                        Expanded(
                          flex: 3,
                          child: _Tile(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.formatDay(trip.departure),
                                  style: text.bodyLarge,
                                ),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '${context.formatTime(trip.departure)}'
                                    ' – ${context.formatTime(trip.arrival)}',
                                    style: text.displaySmall,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(trip.from.name, style: text.titleLarge),
                                Text(trip.to.name, style: text.titleLarge),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: _Tile(
                            // Few seats left: the tile turns solid.
                            strong: !trip.isFull && trip.seatsLeft <= 3,
                            child: _Fact(
                              LucideIcons.armchair,
                              l10n.seatsLeft(trip.seatsLeft),
                            ),
                          ),
                        ),
                      ],
                    ),
                    _TileRow(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _Tile(
                            child: _Fact(
                              LucideIcons.bus,
                              l10n.vehicleSeats(trip.vehicle, trip.capacity),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: _Tile(
                            child: _Fact(
                              LucideIcons.badgeCheck,
                              trip.operatorName,
                              detail: l10n.approvedOperator,
                            ),
                          ),
                        ),
                      ],
                    ),
                    _Tile(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.price(trip.price),
                                  style: text.headlineMedium,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Flexible(
                                flex: 2,
                                child: SizedBox(
                                  width: double.infinity,
                                  child: FilledButton(
                                    onPressed: trip.isFull
                                        ? null
                                        : context.showNotReady,
                                    child: Text(
                                      trip.isFull
                                          ? l10n.tripFull
                                          : l10n.bookSeat,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${l10n.paymentTitle}. ${l10n.cancelRule(context.formatTime(trip.cancelUntil))}',
                            style: text.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TileRow extends StatelessWidget {
  const _TileRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _gap,
      children: children,
    ),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({required this.child, this.strong = false});

  final Widget child;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final ink = strong ? colors.onTertiaryContainer : colors.onSurface;
    return Glass(
      radius: 16,
      fill: strong ? colors.tertiaryContainer : null,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: ink),
        child: IconTheme.merge(
          data: IconThemeData(color: ink),
          child: SizedBox(
            width: double.infinity,
            child: Padding(padding: const EdgeInsets.all(14), child: child),
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.icon, this.title, {this.detail});

  final IconData icon;
  final String title;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = DefaultTextStyle.of(context).style.color;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, size: 20),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: text.titleMedium?.copyWith(color: color)),
            if (detail case final detail?)
              Text(detail, style: text.bodyMedium?.copyWith(color: color)),
          ],
        ),
      ],
    );
  }
}

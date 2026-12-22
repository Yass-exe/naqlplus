import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/stops_line.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

const _side = EdgeInsets.symmetric(horizontal: 20);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final name = ref.watch(passengerNameProvider);
    final greeting = switch (DateTime.now().hour) {
      >= 5 && < 12 => l10n.goodMorning(name),
      >= 12 && < 18 => l10n.goodAfternoon(name),
      _ => l10n.goodEvening(name),
    };
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(top: 12),
          children: [
            Padding(
              padding: _side,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      greeting,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const ThemeSwitchButton(),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: _side,
              child: Text(l10n.whereTo, style: theme.textTheme.displaySmall),
            ),
            const SizedBox(height: 20),
            const Padding(padding: _side, child: _SearchCard()),
            const SizedBox(height: 36),
            const _NextTrip(),
            Padding(
              padding: _side,
              child: Text(
                l10n.leavingTomorrow,
                style: theme.textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 4),
            const Padding(padding: _side, child: _TomorrowTrips()),
            const SizedBox(height: 36),
            const _GroupTripFeature(),
          ],
        ),
      ),
    );
  }
}

class _SearchCard extends StatefulWidget {
  const _SearchCard();

  @override
  State<_SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<_SearchCard> {
  var _from = 'Boumerdès';
  var _to = 'Algiers';

  void _swap() => setState(() {
    final previousFrom = _from;
    _from = _to;
    _to = previousFrom;
  });

  @override
  Widget build(BuildContext context) => _Panel(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: StopsLine(from: _from, to: _to, gap: 20),
              ),
              IconButton.filledTonal(
                onPressed: _swap,
                tooltip: context.l10n.swapStops,
                icon: const Icon(LucideIcons.arrowUpDown),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: context.showNotReady,
              child: Text(context.l10n.findTrip),
            ),
          ),
        ],
      ),
    ),
  );
}

class _NextTrip extends ConsumerWidget {
  const _NextTrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(nextTripProvider);
    final trip = next.value;
    // No booking: the section disappears instead of showing an empty box.
    if (trip == null && !next.isLoading) return const SizedBox.shrink();
    return Padding(
      padding: _side.copyWith(bottom: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.yourNextTrip,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (trip == null)
            const Skeletonizer.zone(
              child: Bone(height: 260, borderRadius: _Panel.radius),
            )
          else
            _NextTripCard(trip),
        ],
      ),
    );
  }
}

class _NextTripCard extends StatelessWidget {
  const _NextTripCard(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return _Panel(
      child: InkWell(
        onTap: () => context.go('/trips/${trip.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 130,
              child: IgnorePointer(
                child: RouteMap(trip: trip, padding: const EdgeInsets.all(28)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${context.formatDay(trip.departure)}, '
                    '${context.formatTime(trip.departure)}',
                    style: text.headlineMedium,
                  ),
                  const SizedBox(height: 14),
                  StopsLine(from: trip.from.name, to: trip.to.name),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        LucideIcons.circleCheck,
                        size: 20,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          context.l10n.seatBooked,
                          style: text.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TomorrowTrips extends ConsumerWidget {
  const _TomorrowTrips();

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(tomorrowTripsProvider)) {
        AsyncData(:final value) => Column(
          children: [
            for (final (index, trip) in value.indexed) ...[
              if (index > 0) const Divider(height: 1),
              _TripRow(trip),
            ],
          ],
        ),
        AsyncError() => LoadError(
          onRetry: () => ref.invalidate(tomorrowTripsProvider),
        ),
        _ => Skeletonizer.zone(
          child: Column(
            children: [
              for (var i = 0; i < 3; i++)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Bone(height: 64, borderRadius: _Panel.radius),
                ),
            ],
          ),
        ),
      };
}

class _TripRow extends StatelessWidget {
  const _TripRow(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: () => context.go('/trips/${trip.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  // Keeps the stops aligned from one row to the next.
                  constraints: const BoxConstraints(minWidth: 76),
                  child: Text(
                    context.formatTime(trip.departure),
                    style: text.titleLarge,
                  ),
                ),
                Expanded(
                  child: StopsLine(
                    from: trip.from.name,
                    to: trip.to.name,
                    gap: 8,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 6,
                children: [
                  SeatsBadge(trip.seatsLeft),
                  Text(context.l10n.price(trip.price), style: text.titleMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The editorial moment of the screen: one big photo, one big idea.
class _GroupTripFeature extends StatelessWidget {
  const _GroupTripFeature();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final credit = l10n.photoCredit('Djurdjura', 'Farid Ait Chaalal');
    return ColoredBox(
      color: theme.colorScheme.surfaceContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/djurdjura.jpg',
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
            semanticLabel: 'Djurdjura',
          ),
          Padding(
            padding: _side.copyWith(top: 8),
            child: Text(
              credit,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              32 + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.groupTitle, style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(l10n.groupBody, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: context.showNotReady,
                  child: Text(l10n.groupAction),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A light, flat container with rounded corners.
class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  static const radius = BorderRadius.all(Radius.circular(22));

  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainerLowest,
    borderRadius: radius,
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

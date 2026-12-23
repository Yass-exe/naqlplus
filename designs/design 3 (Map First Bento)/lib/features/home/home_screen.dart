import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/swipe_deck.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';
import 'trips_map.dart';

const _gap = 6.0;

/// A control board: the map takes the room, and a tight block of unequal
/// tiles follows whichever trip is on top of the stack.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  var _selected = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final safe = MediaQuery.paddingOf(context);
    final trips = ref.watch(tomorrowTripsProvider);
    final list = trips.value ?? const <Trip>[];
    final selected = list.isEmpty ? null : list[_selected];
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ExcludeSemantics(
              child: TripsMap(
                trips: list,
                selected: selected,
                padding: EdgeInsets.fromLTRB(
                  48,
                  safe.top + 120,
                  48,
                  (safe.bottom + 390).clamp(0, size.height * 0.6),
                ),
              ),
            ),
          ),
          Positioned(
            left: 8,
            right: 8,
            top: safe.top + 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const _TopBar(),
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Text(
                    '© OpenStreetMap contributors',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: size.height * 0.62),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(8, 0, 8, 8 + safe.bottom),
                child: Column(
                  spacing: _gap,
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: _gap,
                        children: [
                          Expanded(
                            flex: 3,
                            child: _TripDeck(
                              trips: trips,
                              onChanged: (index) =>
                                  setState(() => _selected = index),
                            ),
                          ),
                          const Expanded(
                            flex: 2,
                            child: Column(
                              spacing: _gap,
                              children: [
                                _NextTripTile(),
                                Expanded(child: _GroupTile()),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _SelectedTiles(selected),
                    Text(
                      context.l10n.photoCredit(
                        'Djurdjura',
                        'Farid Ait Chaalal',
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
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

class _TopBar extends StatefulWidget {
  const _TopBar();

  @override
  State<_TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<_TopBar> {
  var _from = 'Boumerdès';
  var _to = 'Algiers';

  void _swap() => setState(() {
    final previousFrom = _from;
    _from = _to;
    _to = previousFrom;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Glass(
      radius: 16,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.whereTo, style: text.bodyMedium),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      Text(_from, style: text.titleMedium),
                      const Icon(LucideIcons.arrowRight, size: 16),
                      Text(_to, style: text.titleMedium),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: _swap,
              tooltip: l10n.swapStops,
              icon: const Icon(LucideIcons.arrowLeftRight, size: 20),
            ),
            IconButton.filled(
              onPressed: context.showNotReady,
              tooltip: l10n.findTrip,
              icon: const Icon(LucideIcons.search, size: 20),
            ),
            const ThemeSwitchButton(),
          ],
        ),
      ),
    );
  }
}

class _TripDeck extends ConsumerWidget {
  const _TripDeck({required this.trips, required this.onChanged});

  final AsyncValue<List<Trip>> trips;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (trips) {
    AsyncData(:final value) => SwipeDeck(
      count: value.length,
      onChanged: onChanged,
      itemBuilder: (context, index) => _TripCard(value[index]),
    ),
    AsyncError() => Glass(
      radius: 16,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: LoadError(onRetry: () => ref.invalidate(tomorrowTripsProvider)),
      ),
    ),
    _ => Skeletonizer.zone(
      child: Bone(height: 230, borderRadius: BorderRadius.circular(16)),
    ),
  };
}

class _TripCard extends StatelessWidget {
  const _TripCard(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Glass(
      radius: 16,
      // Nearly solid, so the cards behind don't show through the text.
      fill: theme.colorScheme.surfaceContainerLowest.withValues(alpha: 0.92),
      edge: theme.colorScheme.outline,
      child: InkWell(
        onTap: () => context.go('/trips/${trip.id}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.formatDay(trip.departure),
                style: theme.textTheme.bodyLarge,
              ),
              Text(
                context.formatTime(trip.departure),
                style: theme.textTheme.displaySmall?.copyWith(fontSize: 42),
              ),
              const SizedBox(height: 18),
              Text(trip.from.name, style: theme.textTheme.titleLarge),
              Text(trip.to.name, style: theme.textTheme.titleLarge),
            ],
          ),
        ),
      ),
    );
  }
}

/// The one solid tile: the trip you already booked.
class _NextTripTile extends ConsumerWidget {
  const _NextTripTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(nextTripProvider).value;
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    return Glass(
      radius: 16,
      fill: theme.colorScheme.primaryContainer,
      child: InkWell(
        onTap: trip == null ? null : () => context.go('/trips/${trip.id}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.yourNextTrip,
                  style: theme.textTheme.bodyMedium?.copyWith(color: color),
                ),
                Text(
                  trip == null ? '' : context.formatTime(trip.departure),
                  style: theme.textTheme.headlineMedium?.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupTile extends StatelessWidget {
  const _GroupTile();

  @override
  Widget build(BuildContext context) => Glass(
    radius: 16,
    child: InkWell(
      onTap: context.showNotReady,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Image.asset(
                'assets/images/djurdjura.jpg',
                width: double.infinity,
                fit: BoxFit.cover,
                semanticLabel: 'Djurdjura',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Text(
              context.l10n.groupAction,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Price and seats of the trip on top of the stack.
class _SelectedTiles extends StatelessWidget {
  const _SelectedTiles(this.trip);

  final Trip? trip;

  @override
  Widget build(BuildContext context) {
    final trip = this.trip;
    if (trip == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final fewLeft = !trip.isFull && trip.seatsLeft <= 3;
    Widget tile(String value, {bool strong = false}) => Expanded(
      child: Glass(
        radius: 16,
        fill: strong ? colors.tertiaryContainer : null,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: strong ? colors.onTertiaryContainer : null),
            ),
          ),
        ),
      ),
    );
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _gap,
        children: [
          tile(l10n.price(trip.price)),
          tile(l10n.seatsLeft(trip.seatsLeft), strong: fewLeft),
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              onPressed: () => context.go('/trips/${trip.id}'),
              child: Text(l10n.seeTrip, textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}

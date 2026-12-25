import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/trip_stack.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

enum _Sort { time, price }

/// The departures found, as a stack of glass cards.
class ResultsScreen extends ConsumerStatefulWidget {
  const ResultsScreen({super.key});

  @override
  ConsumerState<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends ConsumerState<ResultsScreen> {
  var _sort = _Sort.time;

  List<Trip> _sorted(List<Trip> trips) => [...trips]
    ..sort((a, b) {
      final byPrice = _sort == _Sort.price ? a.price.compareTo(b.price) : 0;
      return byPrice != 0 ? byPrice : a.departure.compareTo(b.departure);
    });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final search = ref.watch(searchProvider).value;
    final results = ref.watch(searchResultsProvider);
    final trips = results.value;
    return GlassPage(
      viewShare: 0.06,
      children: [
        if (search != null)
          GlassPanel(
            child: Column(
              children: [
                Text(
                  context.routeName(search.from, search.to),
                  style: text.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  travelWords(l10n, search.kind).$2,
                  style: text.titleMedium,
                  textAlign: TextAlign.center,
                ),
                Text(
                  trips == null
                      ? context.formatDay(search.day)
                      : '${context.formatDay(search.day)}${context.comma}'
                            '${l10n.departureCount(trips.length)}',
                  style: text.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                if (trips != null && trips.length > 1) ...[
                  const SizedBox(height: 16),
                  SegmentedButton<_Sort>(
                    segments: [
                      ButtonSegment(
                        value: _Sort.time,
                        label: Text(l10n.sortTime),
                      ),
                      ButtonSegment(
                        value: _Sort.price,
                        label: Text(l10n.sortPrice),
                      ),
                    ],
                    selected: {_sort},
                    onSelectionChanged: (chosen) =>
                        setState(() => _sort = chosen.single),
                  ),
                ],
              ],
            ),
          ),
        const SizedBox(height: 20),
        switch (results) {
          AsyncValue(value: []) when search != null => _NoTrips(search),
          AsyncValue(value: final trips?) => TripStack(
            // A new order starts again with its first card open.
            key: ValueKey(_sort),
            showPrices: true,
            cards: [
              for (final trip in _sorted(trips)) (trip: trip, booking: null),
            ],
            // Pushed on top, so Back returns to these results.
            onSee: (card) => context.push('/trips/${card.trip.id}'),
          ),
          AsyncError() => GlassPanel(
            child: LoadError(onRetry: () => retrySearch(ref)),
          ),
          _ => Skeletonizer.zone(
            child: Bone(height: 460, borderRadius: BorderRadius.circular(36)),
          ),
        },
      ],
    );
  }
}

class _NoTrips extends StatelessWidget {
  const _NoTrips(this.search);

  final TripSearch search;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return GlassPanel(
      child: Column(
        children: [
          const Icon(LucideIcons.bus, size: 40),
          const SizedBox(height: 16),
          Text(
            l10n.noTripsTitle,
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.noTripsBody(
              context.stopName(search.from),
              context.stopName(search.to),
            ),
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/search'),
            child: Text(l10n.changeSearch, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

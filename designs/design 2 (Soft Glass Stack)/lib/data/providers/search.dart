import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/stop.dart';
import '../models/trip.dart';
import 'session.dart';
import 'sources.dart';

typedef TripSearch = ({Stop from, Stop to, DateTime day, TravelKind kind});

/// What the passenger is looking for. Null until the stops are loaded.
final searchProvider = AsyncNotifierProvider<SearchNotifier, TripSearch>(
  SearchNotifier.new,
);

class SearchNotifier extends AsyncNotifier<TripSearch> {
  @override
  Future<TripSearch> build() async {
    // A new passenger starts with a fresh search.
    ref.watch(usernameProvider);
    final stops = await ref.watch(stopsProvider.future);
    Stop named(String id) => stops.firstWhere((stop) => stop.id == id);
    final now = ref.watch(clockProvider)();
    return (
      from: named('boumerdes'),
      to: named('algiers'),
      day: DateTime(now.year, now.month, now.day + 1),
      kind: TravelKind.communityBus,
    );
  }

  /// Choosing the stop used at the other end swaps the two.
  void change({Stop? from, Stop? to, DateTime? day, TravelKind? kind}) {
    final old = state.requireValue;
    var newFrom = from ?? old.from;
    var newTo = to ?? old.to;
    if (newFrom.id == newTo.id) {
      if (from != null) {
        newTo = old.from;
      } else {
        newFrom = old.to;
      }
    }
    state = AsyncData((
      from: newFrom,
      to: newTo,
      day: day ?? old.day,
      kind: kind ?? old.kind,
    ));
  }

  /// Sets both ends at once, for travelling a past route again.
  void choose({required Stop from, required Stop to}) {
    final old = state.requireValue;
    state = AsyncData((from: from, to: to, day: old.day, kind: old.kind));
  }

  void swap() {
    final old = state.requireValue;
    state = AsyncData((
      from: old.to,
      to: old.from,
      day: old.day,
      kind: old.kind,
    ));
  }
}

final stopsProvider = FutureProvider<List<Stop>>(
  (ref) => ref.watch(tripRepositoryProvider).stops(),
);

/// Every departure of the search, of all kinds. Another kind asks nothing new.
final _departuresProvider = FutureProvider<List<Trip>>((ref) async {
  final (from, to, day) = await ref.watch(
    searchProvider.selectAsync(
      (search) => (search.from, search.to, search.day),
    ),
  );
  return ref
      .watch(tripRepositoryProvider)
      .search(fromId: from.id, toId: to.id, day: day);
});

/// The departures of the chosen kind.
final searchResultsProvider = FutureProvider<List<Trip>>((ref) async {
  final kind = await ref.watch(
    searchProvider.selectAsync((search) => search.kind),
  );
  final trips = await ref.watch(_departuresProvider.future);
  return [
    for (final trip in trips)
      if (trip.kind == kind) trip,
  ];
});

/// The cheapest seat of each kind that runs on the chosen day.
final lowestPricesProvider = FutureProvider<Map<TravelKind, int>>((ref) async {
  final prices = <TravelKind, int>{};
  for (final trip in await ref.watch(_departuresProvider.future)) {
    prices.update(
      trip.kind,
      (lowest) => min(lowest, trip.price),
      ifAbsent: () => trip.price,
    );
  }
  return prices;
});

/// Asks for the departures again, after a failure.
void retrySearch(WidgetRef ref) => ref.invalidate(_departuresProvider);

final tripProvider = FutureProvider.family<Trip?, String>(
  (ref, id) => ref.watch(tripRepositoryProvider).tripById(id),
);

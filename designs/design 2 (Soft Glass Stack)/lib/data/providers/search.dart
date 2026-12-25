import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/stop.dart';
import '../models/trip.dart';
import 'session.dart';
import 'sources.dart';

typedef TripSearch = ({Stop from, Stop to, DateTime day});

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
    );
  }

  /// Choosing the stop used at the other end swaps the two.
  void change({Stop? from, Stop? to, DateTime? day}) {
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
    state = AsyncData((from: newFrom, to: newTo, day: day ?? old.day));
  }

  /// Sets both ends at once, for travelling a past route again.
  void choose({required Stop from, required Stop to}) =>
      state = AsyncData((from: from, to: to, day: state.requireValue.day));

  void swap() {
    final old = state.requireValue;
    state = AsyncData((from: old.to, to: old.from, day: old.day));
  }
}

final stopsProvider = FutureProvider<List<Stop>>(
  (ref) => ref.watch(tripRepositoryProvider).stops(),
);

final searchResultsProvider = FutureProvider<List<Trip>>((ref) async {
  final search = await ref.watch(searchProvider.future);
  return ref
      .watch(tripRepositoryProvider)
      .search(fromId: search.from.id, toId: search.to.id, day: search.day);
});

final tripProvider = FutureProvider.family<Trip?, String>(
  (ref, id) => ref.watch(tripRepositoryProvider).tripById(id),
);

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/trip.dart';
import 'session.dart';
import 'sources.dart';

final favoritesProvider = AsyncNotifierProvider<FavoritesNotifier, List<Trip>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends AsyncNotifier<List<Trip>> {
  @override
  Future<List<Trip>> build() async {
    final username = ref.watch(usernameProvider);
    if (username == null) return const [];
    return ref.watch(favoriteRepositoryProvider).favoritesOf(username);
  }

  Future<void> toggle(Trip trip) async {
    final username = ref.read(sessionProvider)!.username;
    final repository = ref.read(favoriteRepositoryProvider);
    final isSaved = (await future).any((saved) => saved.lineId == trip.lineId);
    if (isSaved) {
      await repository.remove(username, trip.lineId);
    } else {
      await repository.add(username, trip);
    }
    state = AsyncData(await repository.favoritesOf(username));
  }
}

/// The next departure of every favorite bus.
final favoriteTripsProvider = FutureProvider<List<Trip>>((ref) async {
  final favorites = await ref.watch(favoritesProvider.future);
  final repository = ref.watch(tripRepositoryProvider);
  final now = ref.watch(clockProvider)();

  Future<Trip?> next(Trip favorite) async {
    for (var days = 0; days < 7; days++) {
      final trips = await repository.search(
        fromId: favorite.from.id,
        toId: favorite.to.id,
        day: DateTime(now.year, now.month, now.day + days),
      );
      for (final trip in trips) {
        if (trip.lineId == favorite.lineId) return trip;
      }
    }
    return null;
  }

  return (await favorites.map(next).wait).nonNulls.toList();
});

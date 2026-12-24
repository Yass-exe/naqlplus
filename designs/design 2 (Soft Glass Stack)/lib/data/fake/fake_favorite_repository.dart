import '../models/trip.dart';
import '../repositories/favorite_repository.dart';
import 'fake_auth_repository.dart';
import 'fake_trip_repository.dart';

/// Favorites kept in memory until the app closes. The demo passenger starts
/// with two; a new account starts with none.
class FakeFavoriteRepository implements FavoriteRepository {
  FakeFavoriteRepository(
    FakeTripRepository trips, {
    this.delay = const Duration(milliseconds: 500),
  }) {
    final today = trips.now();
    _favorites[FakeAuthRepository.demoPassenger.username] = [
      trips.tripsOn(today, 'boumerdes', 'algiers')[1],
      trips.tripsOn(today, 'algiers', 'boumerdes')[4],
    ];
  }

  final Duration delay;
  final _favorites = <String, List<Trip>>{};

  @override
  Future<List<Trip>> favoritesOf(String username) async {
    await Future<void>.delayed(delay);
    return [...?_favorites[username]];
  }

  @override
  Future<void> add(String username, Trip trip) async {
    await remove(username, trip.lineId);
    _favorites.putIfAbsent(username, () => []).insert(0, trip);
  }

  @override
  Future<void> remove(String username, String lineId) async =>
      _favorites[username]?.removeWhere((trip) => trip.lineId == lineId);
}

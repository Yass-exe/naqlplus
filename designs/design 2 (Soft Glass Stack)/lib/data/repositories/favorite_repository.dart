import '../models/trip.dart';

/// Buses a passenger wants to find again.
abstract interface class FavoriteRepository {
  /// One trip of each saved bus, latest saved first. See [Trip.lineId].
  Future<List<Trip>> favoritesOf(String username);

  Future<void> add(String username, Trip trip);

  Future<void> remove(String username, String lineId);
}

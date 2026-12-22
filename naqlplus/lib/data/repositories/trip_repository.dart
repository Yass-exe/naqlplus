import '../models/trip.dart';

/// What the screens can ask about trips. The fake version answers today,
/// and the real backend will answer later without changing any screen.
abstract interface class TripRepository {
  /// The passenger's next booked trip, or null if they have none.
  Future<Trip?> nextBookedTrip();

  /// Trips leaving tomorrow, earliest first.
  Future<List<Trip>> tomorrowTrips();

  /// One trip, or null if it no longer exists.
  Future<Trip?> tripById(String id);
}

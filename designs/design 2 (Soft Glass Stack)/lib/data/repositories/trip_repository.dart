import '../models/stop.dart';
import '../models/trip.dart';

/// What the screens can ask about trips. The fake version answers today,
/// and the real backend will answer later without changing any screen.
abstract interface class TripRepository {
  /// Every place where passengers can get on or off.
  Future<List<Stop>> stops();

  /// Trips between two stops on one day that have not left yet, earliest
  /// first.
  Future<List<Trip>> search({
    required String fromId,
    required String toId,
    required DateTime day,
  });

  /// One trip, or null if it no longer exists.
  Future<Trip?> tripById(String id);
}

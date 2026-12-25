import 'package:latlong2/latlong.dart';

import '../models/ride.dart';
import '../models/stop.dart';

/// Another ride is already happening.
class RideInProgress implements Exception {
  const RideInProgress();
}

/// The van already left with the passenger.
class RideStarted implements Exception {
  const RideStarted();
}

abstract interface class RideRepository {
  /// Well-known places, for searching by name.
  Future<List<Stop>> places();

  /// Turns a point on the map into a place such as "Near Hydra".
  Stop pinAt(LatLng position);

  Future<RidePlan> plan({required Stop from, Stop? via, required Stop to});

  /// Every ride of one passenger, latest first. Sends a new list after each
  /// change, as a backend would over a WebSocket.
  Stream<List<Ride>> ridesOf(String username);

  /// Throws [RideInProgress], and the errors of the wallet.
  Future<Ride> request(String username, RideRequest request);

  /// Skips the wait of a planned ride. Only for the demo.
  Future<void> startNow(String id);

  /// Throws [RideStarted] once the passenger is in the van.
  Future<void> cancel(String id);

  Future<void> sendMessage(String id, String text);

  Future<void> rate(String id, {required int stars, required int tip});
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake/fake_trip_repository.dart';
import 'models/trip.dart';
import 'repositories/trip_repository.dart';

/// The only place that chooses fake data. The backend version goes here later.
final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => FakeTripRepository(),
);

final nextTripProvider = FutureProvider<Trip?>(
  (ref) => ref.watch(tripRepositoryProvider).nextBookedTrip(),
);

final tomorrowTripsProvider = FutureProvider<List<Trip>>(
  (ref) => ref.watch(tripRepositoryProvider).tomorrowTrips(),
);

final tripProvider = FutureProvider.family<Trip?, String>(
  (ref, id) => ref.watch(tripRepositoryProvider).tripById(id),
);

/// Replaced by the logged-in user in stage 1.
final passengerNameProvider = Provider<String>((ref) => 'Amina');

/// Tests turn this off so they never contact the map server.
final mapTilesEnabledProvider = Provider<bool>((ref) => true);

/// Every card in the stack: the booked trip first, then tomorrow's trips.
final stackTripsProvider = FutureProvider<List<Trip>>((ref) async {
  final (booked, others) = await (
    ref.watch(nextTripProvider.future),
    ref.watch(tomorrowTripsProvider.future),
  ).wait;
  return [?booked, ...others];
});

/// Where the data comes from. Only this file changes for the backend.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fake/demo_pace.dart';
import '../fake/fake_auth_repository.dart';
import '../fake/fake_booking_repository.dart';
import '../fake/fake_driver_repository.dart';
import '../fake/fake_favorite_repository.dart';
import '../fake/fake_group_repository.dart';
import '../fake/fake_help_repository.dart';
import '../fake/fake_place_repository.dart';
import '../fake/fake_ride_repository.dart';
import '../fake/fake_trip_repository.dart';
import '../fake/fake_wallet_repository.dart';
import '../repositories/auth_repository.dart';
import '../repositories/booking_repository.dart';
import '../repositories/driver_repository.dart';
import '../repositories/favorite_repository.dart';
import '../repositories/group_repository.dart';
import '../repositories/help_repository.dart';
import '../repositories/place_repository.dart';
import '../repositories/ride_repository.dart';
import '../repositories/trip_repository.dart';
import '../repositories/wallet_repository.dart';

/// Tests replace this to stand just before or after a deadline.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// Tests set this to zero.
final fakeDelayProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 500),
);

final _fakeTripsProvider = Provider<FakeTripRepository>(
  (ref) => FakeTripRepository(
    now: ref.watch(clockProvider),
    delay: ref.watch(fakeDelayProvider),
  ),
);

final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => ref.watch(_fakeTripsProvider),
);

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => FakeBookingRepository(
    ref.watch(_fakeTripsProvider),
    delay: ref.watch(fakeDelayProvider),
  ),
);

final favoriteRepositoryProvider = Provider<FavoriteRepository>(
  (ref) => FakeFavoriteRepository(
    ref.watch(_fakeTripsProvider),
    delay: ref.watch(fakeDelayProvider),
  ),
);

/// How fast rides, offers and answers happen in the demo.
final demoPaceProvider = Provider<DemoPace>((ref) => const DemoPace());

final _fakeWalletsProvider = Provider<FakeWalletRepository>((ref) {
  final wallets = FakeWalletRepository(
    now: ref.watch(clockProvider),
    delay: ref.watch(fakeDelayProvider),
  );
  ref.onDispose(wallets.dispose);
  return wallets;
});

final walletRepositoryProvider = Provider<WalletRepository>(
  (ref) => ref.watch(_fakeWalletsProvider),
);

final rideRepositoryProvider = Provider<RideRepository>((ref) {
  final rides = FakeRideRepository(
    ref.watch(_fakeWalletsProvider),
    now: ref.watch(clockProvider),
    pace: ref.watch(demoPaceProvider),
    delay: ref.watch(fakeDelayProvider),
  );
  ref.onDispose(rides.dispose);
  return rides;
});

final placeRepositoryProvider = Provider<PlaceRepository>(
  (ref) => FakePlaceRepository(delay: ref.watch(fakeDelayProvider)),
);

final groupRepositoryProvider = Provider<GroupRepository>((ref) {
  final groups = FakeGroupRepository(
    now: ref.watch(clockProvider),
    pace: ref.watch(demoPaceProvider),
    delay: ref.watch(fakeDelayProvider),
  );
  ref.onDispose(groups.dispose);
  return groups;
});

final driverRepositoryProvider = Provider<DriverRepository>((ref) {
  final drivers = FakeDriverRepository(pace: ref.watch(demoPaceProvider));
  ref.onDispose(drivers.dispose);
  return drivers;
});

final helpRepositoryProvider = Provider<HelpRepository>(
  (ref) => FakeHelpRepository(delay: ref.watch(fakeDelayProvider)),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FakeAuthRepository(delay: ref.watch(fakeDelayProvider)),
);

/// Tests turn this off so they never contact the map server.
final mapTilesEnabledProvider = Provider<bool>((ref) => true);

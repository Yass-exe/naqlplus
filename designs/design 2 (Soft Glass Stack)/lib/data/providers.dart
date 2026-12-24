import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake/fake_auth_repository.dart';
import 'fake/fake_booking_repository.dart';
import 'fake/fake_favorite_repository.dart';
import 'fake/fake_trip_repository.dart';
import 'models/booking.dart';
import 'models/passenger.dart';
import 'models/stop.dart';
import 'models/trip.dart';
import 'repositories/auth_repository.dart';
import 'repositories/booking_repository.dart';
import 'repositories/favorite_repository.dart';
import 'repositories/trip_repository.dart';

// ---- Where the data comes from. Only this part changes for the backend. ----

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

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FakeAuthRepository(delay: ref.watch(fakeDelayProvider)),
);

/// Tests turn this off so they never contact the map server.
final mapTilesEnabledProvider = Provider<bool>((ref) => true);

// ---- The logged-in passenger ----

final sessionProvider = NotifierProvider<SessionNotifier, Passenger?>(
  SessionNotifier.new,
);

/// Null when nobody is logged in.
class SessionNotifier extends Notifier<Passenger?> {
  @override
  Passenger? build() => null;

  Future<void> logIn(String login, String password) async {
    state = await ref
        .read(authRepositoryProvider)
        .logIn(login: login, password: password);
  }

  Future<void> register(Passenger passenger, String password) async {
    state = await ref
        .read(authRepositoryProvider)
        .register(passenger: passenger, password: password);
  }

  void logOut() {
    state = null;
    ref.invalidate(searchProvider);
  }
}

// ---- Searching ----

typedef TripSearch = ({Stop from, Stop to, DateTime day});

/// What the passenger is looking for. Null until the stops are loaded.
final searchProvider = AsyncNotifierProvider<SearchNotifier, TripSearch>(
  SearchNotifier.new,
);

class SearchNotifier extends AsyncNotifier<TripSearch> {
  @override
  Future<TripSearch> build() async {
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

// ---- Bookings ----

final bookingsProvider = AsyncNotifierProvider<BookingsNotifier, List<Booking>>(
  BookingsNotifier.new,
);

class BookingsNotifier extends AsyncNotifier<List<Booking>> {
  BookingRepository get _repository => ref.read(bookingRepositoryProvider);

  @override
  Future<List<Booking>> build() async {
    final passenger = ref.watch(sessionProvider);
    if (passenger == null) return const [];
    return ref.watch(bookingRepositoryProvider).bookingsOf(passenger.username);
  }

  Future<Booking> book(String tripId, int places) async {
    try {
      return await _repository.book(
        username: ref.read(sessionProvider)!.username,
        tripId: tripId,
        places: places,
      );
    } finally {
      await _refresh();
    }
  }

  Future<void> cancel(String code) async {
    try {
      await _repository.cancel(code);
    } finally {
      await _refresh();
    }
  }

  Future<void> complete(String code) async {
    await _repository.complete(code);
    await _refresh();
  }

  /// Bookings change the seats left, so trips are loaded again too.
  Future<void> _refresh() async {
    ref.invalidate(tripProvider);
    ref.invalidate(searchResultsProvider);
    ref.invalidate(tomorrowTripsProvider);
    ref.invalidate(favoriteTripsProvider);
    final passenger = ref.read(sessionProvider);
    if (passenger == null) return;
    state = AsyncData(await _repository.bookingsOf(passenger.username));
  }
}

final bookingProvider = Provider.family<AsyncValue<Booking?>, String>(
  (ref, code) => ref.watch(bookingsProvider).whenData((bookings) {
    for (final booking in bookings) {
      if (booking.code == code) return booking;
    }
    return null;
  }),
);

/// Canceled and finished trips, latest first.
final historyProvider = Provider<AsyncValue<List<Booking>>>((ref) {
  final now = ref.watch(clockProvider)();
  return ref
      .watch(bookingsProvider)
      .whenData(
        (bookings) =>
            bookings.where((booking) => !booking.isUpcoming(now)).toList()
              ..sort((a, b) => b.trip.departure.compareTo(a.trip.departure)),
      );
});

/// Where the passenger goes most, with the stop they last left from.
typedef FrequentDestination = ({Stop from, Stop to, int trips});

/// Counted from finished and upcoming trips, most visited first.
final frequentDestinationsProvider =
    Provider<AsyncValue<List<FrequentDestination>>>(
      (ref) => ref.watch(bookingsProvider).whenData((bookings) {
        final latestFirst = [
          for (final booking in bookings)
            if (booking.status != BookingStatus.canceled) booking.trip,
        ]..sort((a, b) => b.departure.compareTo(a.departure));
        final byStop = <String, FrequentDestination>{};
        for (final trip in latestFirst) {
          final known = byStop[trip.to.id];
          byStop[trip.to.id] = (
            from: known?.from ?? trip.from,
            to: trip.to,
            trips: (known?.trips ?? 0) + 1,
          );
        }
        // Dart's sort may reorder equal items, so the name settles ties.
        return byStop.values.toList()..sort((a, b) {
          final byCount = b.trips.compareTo(a.trips);
          return byCount != 0 ? byCount : a.to.id.compareTo(b.to.id);
        });
      }),
    );

// ---- Favorite buses ----

final favoritesProvider = AsyncNotifierProvider<FavoritesNotifier, List<Trip>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends AsyncNotifier<List<Trip>> {
  @override
  Future<List<Trip>> build() async {
    final passenger = ref.watch(sessionProvider);
    if (passenger == null) return const [];
    return ref
        .watch(favoriteRepositoryProvider)
        .favoritesOf(passenger.username);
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

// ---- The stack on the home screen ----

/// A few trips leaving tomorrow from the usual stop.
final tomorrowTripsProvider = FutureProvider<List<Trip>>((ref) async {
  final now = ref.watch(clockProvider)();
  final trips = await ref
      .watch(tripRepositoryProvider)
      .search(
        fromId: 'boumerdes',
        toId: 'algiers',
        day: DateTime(now.year, now.month, now.day + 1),
      );
  return trips.take(4).toList();
});

/// Every card in the stack. [booking] is null for trips not booked yet.
typedef StackCard = ({Trip trip, Booking? booking});

/// Upcoming bookings first, then tomorrow's other trips.
final stackProvider = FutureProvider<List<StackCard>>((ref) async {
  final now = ref.watch(clockProvider)();
  final (bookings, trips) = await (
    ref.watch(bookingsProvider.future),
    ref.watch(tomorrowTripsProvider.future),
  ).wait;
  final upcoming = bookings.where((booking) => booking.isUpcoming(now)).toList()
    ..sort((a, b) => a.trip.departure.compareTo(b.trip.departure));
  final bookedIds = {for (final booking in upcoming) booking.trip.id};
  return [
    for (final booking in upcoming) (trip: booking.trip, booking: booking),
    for (final trip in trips)
      if (!bookedIds.contains(trip.id)) (trip: trip, booking: null),
  ];
});

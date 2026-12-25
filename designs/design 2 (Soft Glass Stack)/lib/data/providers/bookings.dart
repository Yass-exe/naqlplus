import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/booking.dart';
import '../models/notice.dart';
import '../models/stop.dart';
import '../repositories/booking_repository.dart';
import 'favorites.dart';
import 'home.dart';
import 'notices.dart';
import 'search.dart';
import 'session.dart';
import 'sources.dart';

final bookingsProvider = AsyncNotifierProvider<BookingsNotifier, List<Booking>>(
  BookingsNotifier.new,
);

class BookingsNotifier extends AsyncNotifier<List<Booking>> {
  BookingRepository get _repository => ref.read(bookingRepositoryProvider);

  @override
  Future<List<Booking>> build() async {
    final username = ref.watch(usernameProvider);
    if (username == null) return const [];
    return ref.watch(bookingRepositoryProvider).bookingsOf(username);
  }

  Future<Booking> book(String tripId, int places) async {
    try {
      final booking = await _repository.book(
        username: ref.read(usernameProvider)!,
        tripId: tripId,
        places: places,
      );
      _tell(NoticeKind.busBooked, booking);
      return booking;
    } finally {
      await _refresh();
    }
  }

  Future<void> cancel(String code) async {
    try {
      await _repository.cancel(code);
      for (final booking in state.value ?? const <Booking>[]) {
        if (booking.code == code) _tell(NoticeKind.busCanceled, booking);
      }
    } finally {
      await _refresh();
    }
  }

  Future<void> complete(String code) async {
    await _repository.complete(code);
    await _refresh();
  }

  void _tell(NoticeKind kind, Booking booking) => ref
      .read(noticesProvider.notifier)
      .add(
        kind,
        path: '/bookings/${booking.code}',
        place: booking.trip.to,
        detail: booking.code,
      );

  /// Bookings change the seats left, so trips are loaded again too.
  Future<void> _refresh() async {
    ref.invalidate(tripProvider);
    ref.invalidate(searchResultsProvider);
    ref.invalidate(tomorrowTripsProvider);
    ref.invalidate(favoriteTripsProvider);
    final username = ref.read(usernameProvider);
    if (username == null) return;
    state = AsyncData(await _repository.bookingsOf(username));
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

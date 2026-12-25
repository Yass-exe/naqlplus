import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/booking.dart';
import '../models/trip.dart';
import 'bookings.dart';
import 'sources.dart';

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

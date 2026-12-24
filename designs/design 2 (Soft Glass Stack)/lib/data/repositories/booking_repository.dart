import '../models/booking.dart';

/// Someone else took the places first.
class NotEnoughSeats implements Exception {
  const NotEnoughSeats();
}

/// The free cancellation period is over.
class TooLateToCancel implements Exception {
  const TooLateToCancel();
}

abstract interface class BookingRepository {
  /// All bookings of one passenger, past and future.
  Future<List<Booking>> bookingsOf(String username);

  /// Throws [NotEnoughSeats] when fewer than [places] are left.
  Future<Booking> book({
    required String username,
    required String tripId,
    required int places,
  });

  /// Gives the places back. Throws [TooLateToCancel] after the deadline.
  Future<void> cancel(String code);

  /// Marks the trip as travelled.
  Future<void> complete(String code);
}

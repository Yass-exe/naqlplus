import 'trip.dart';

enum BookingStatus { confirmed, completed, canceled }

/// Places held by a passenger on one trip.
class Booking {
  const Booking({
    required this.code,
    required this.trip,
    required this.places,
    this.status = BookingStatus.confirmed,
  });

  /// Shown to the driver when boarding.
  final String code;
  final Trip trip;
  final int places;
  final BookingStatus status;

  /// Paid in cash on board, in Algerian dinars.
  int get total => trip.price * places;

  /// Still to come: not canceled, and the trip has not ended.
  bool isUpcoming(DateTime now) =>
      status == BookingStatus.confirmed && now.isBefore(trip.arrival);

  bool canCancel(DateTime now) =>
      status == BookingStatus.confirmed && now.isBefore(trip.cancelUntil);

  Booking withStatus(BookingStatus status) =>
      Booking(code: code, trip: trip, places: places, status: status);
}

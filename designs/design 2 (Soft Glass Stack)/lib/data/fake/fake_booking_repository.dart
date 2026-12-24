import '../models/booking.dart';
import '../repositories/booking_repository.dart';
import 'fake_auth_repository.dart';
import 'fake_trip_repository.dart';

/// Bookings kept in memory until the app closes. The demo passenger starts
/// with one booking and some past trips; a new account starts empty.
class FakeBookingRepository implements BookingRepository {
  FakeBookingRepository(
    this._trips, {
    this.delay = const Duration(milliseconds: 500),
  }) {
    final today = _trips.now();
    Booking demo(
      String code,
      int days,
      String from,
      String to,
      int slot, {
      int places = 1,
      BookingStatus status = BookingStatus.completed,
    }) => Booking(
      code: code,
      trip: _trips.tripsOn(
        DateTime(today.year, today.month, today.day + days),
        from,
        to,
      )[slot],
      places: places,
      status: status,
    );
    _bookings[FakeAuthRepository.demoPassenger.username] = [
      demo(
        'NQ-4821',
        1,
        'boumerdes',
        'algiers',
        0,
        status: BookingStatus.confirmed,
      ),
      demo('NQ-4790', -3, 'algiers', 'boumerdes', 4),
      demo('NQ-4712', -6, 'boumerdes', 'tizi-ouzou', 1, places: 2),
      demo(
        'NQ-4655',
        -11,
        'tipaza',
        'algiers',
        3,
        status: BookingStatus.canceled,
      ),
      demo('NQ-4603', -17, 'algiers', 'bouira', 0),
      demo('NQ-4588', -19, 'boumerdes', 'algiers', 0),
      demo('NQ-4540', -26, 'boumerdes', 'algiers', 1),
    ];
  }

  final FakeTripRepository _trips;
  final Duration delay;
  final _bookings = <String, List<Booking>>{};
  var _nextCode = 5000;

  @override
  Future<List<Booking>> bookingsOf(String username) async {
    await Future<void>.delayed(delay);
    return [...?_bookings[username]];
  }

  @override
  Future<Booking> book({
    required String username,
    required String tripId,
    required int places,
  }) async {
    final trip = await _trips.tripById(tripId);
    if (trip == null ||
        trip.seatsLeft < places ||
        !_trips.now().isBefore(trip.departure)) {
      throw const NotEnoughSeats();
    }
    _trips.changeSeats(tripId, -places);
    final booking = Booking(
      code: 'NQ-${_nextCode += 7}',
      trip: trip,
      places: places,
    );
    _bookings.putIfAbsent(username, () => []).add(booking);
    return booking;
  }

  @override
  Future<void> cancel(String code) async {
    await Future<void>.delayed(delay);
    _update(code, (booking) {
      if (!booking.canCancel(_trips.now())) throw const TooLateToCancel();
      _trips.changeSeats(booking.trip.id, booking.places);
      return booking.withStatus(BookingStatus.canceled);
    });
  }

  @override
  Future<void> complete(String code) async {
    await Future<void>.delayed(delay);
    _update(code, (booking) => booking.withStatus(BookingStatus.completed));
  }

  void _update(String code, Booking Function(Booking) change) {
    for (final list in _bookings.values) {
      final index = list.indexWhere((booking) => booking.code == code);
      if (index >= 0) list[index] = change(list[index]);
    }
  }
}

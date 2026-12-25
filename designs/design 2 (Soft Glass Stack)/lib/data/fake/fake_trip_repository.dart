import 'package:latlong2/latlong.dart';

import '../models/stop.dart';
import '../models/trip.dart';
import '../repositories/trip_repository.dart';

typedef _Route = ({
  Stop from,
  Stop to,
  int minutes,
  int price,
  List<LatLng> path,
});

typedef _Departure = ({
  TravelKind kind,
  int hour,
  int minute,
  int extraMinutes,
  int extraPrice,
  int capacity,
  int seatsLeft,
  String operatorName,
  String vehicle,
});

/// Demo timetable kept in memory. Operators, times and prices are invented.
class FakeTripRepository implements TripRepository {
  FakeTripRepository({
    this.now = DateTime.now,
    this.delay = const Duration(milliseconds: 500),
  });

  final DateTime Function() now;

  /// Imitates a network wait, so loading states are visible.
  final Duration delay;

  /// Trips already shown once, so their free seats stay the same.
  final _trips = <String, Trip>{};

  @override
  Future<List<Stop>> stops() async {
    await Future<void>.delayed(delay);
    return const [_algiers, _blida, _bouira, _boumerdes, _tipaza, _tiziOuzou];
  }

  @override
  Future<List<Trip>> search({
    required String fromId,
    required String toId,
    required DateTime day,
  }) async {
    await Future<void>.delayed(delay);
    return tripsOn(
        day,
        fromId,
        toId,
      ).where((trip) => trip.departure.isAfter(now())).toList()
      ..sort((a, b) => a.departure.compareTo(b.departure));
  }

  @override
  Future<Trip?> tripById(String id) async {
    await Future<void>.delayed(delay);
    return _trips[id];
  }

  /// The full timetable of one day, including trips that already left.
  List<Trip> tripsOn(DateTime day, String fromId, String toId) {
    for (final (index, route) in _routes.indexed) {
      final isReturn = route.to.id == fromId && route.from.id == toId;
      if (!isReturn && (route.from.id != fromId || route.to.id != toId)) {
        continue;
      }
      return [
        for (final departure in _departures)
          _trip(day, index, departure, isReturn: isReturn),
      ];
    }
    return const [];
  }

  void changeSeats(String tripId, int by) {
    final trip = _trips[tripId]!;
    _trips[tripId] = trip.withSeatsLeft(trip.seatsLeft + by);
  }

  Trip _trip(
    DateTime day,
    int routeIndex,
    _Departure slot, {
    required bool isReturn,
  }) {
    final route = _routes[routeIndex];
    final from = isReturn ? route.to : route.from;
    final to = isReturn ? route.from : route.to;
    final id =
        '${from.id}-${to.id}-${day.year}-${day.month}-${day.day}'
        '-${slot.hour}-${slot.minute}';
    return _trips.putIfAbsent(id, () {
      // Shifts times and seats, so routes don't all look alike.
      final shift = routeIndex * 2 + (isReturn ? 1 : 0);
      final departure = DateTime(
        day.year,
        day.month,
        day.day,
        slot.hour,
        slot.minute + shift * 5,
      );
      return Trip(
        id: id,
        kind: slot.kind,
        from: from,
        to: to,
        departure: departure,
        arrival: departure.add(
          Duration(minutes: route.minutes + slot.extraMinutes),
        ),
        price: _seatPrice(route.price, slot.kind) + slot.extraPrice,
        capacity: slot.capacity,
        seatsLeft: (slot.seatsLeft + shift * 5) % slot.capacity,
        operatorName: slot.operatorName,
        vehicle: slot.vehicle,
        path: isReturn ? route.path.reversed.toList() : route.path,
      );
    });
  }

  /// A van seat costs a bit more than the bus, and comfort a bit more again.
  static int _seatPrice(int busPrice, TravelKind kind) {
    final rate = switch (kind) {
      TravelKind.communityBus => 1.0,
      TravelKind.regularVan => 1.3,
      TravelKind.comfortVan => 1.6,
    };
    return (busPrice * rate / 10).round() * 10;
  }

  // The demo bookings and favorites count on this order.
  static const List<_Departure> _departures = [
    (
      kind: TravelKind.communityBus,
      hour: 7,
      minute: 0,
      extraMinutes: 0,
      extraPrice: 0,
      capacity: 18,
      seatsLeft: 2,
      operatorName: 'Sahel Transport',
      vehicle: 'Minibus',
    ),
    (
      kind: TravelKind.communityBus,
      hour: 7,
      minute: 30,
      extraMinutes: 5,
      extraPrice: -10,
      capacity: 30,
      seatsLeft: 11,
      operatorName: 'El Baraka Voyages',
      vehicle: 'Coach',
    ),
    (
      kind: TravelKind.communityBus,
      hour: 8,
      minute: 0,
      extraMinutes: 5,
      extraPrice: 0,
      capacity: 18,
      seatsLeft: 0,
      operatorName: 'Sahel Transport',
      vehicle: 'Minibus',
    ),
    (
      kind: TravelKind.communityBus,
      hour: 12,
      minute: 30,
      extraMinutes: -5,
      extraPrice: 20,
      capacity: 18,
      seatsLeft: 9,
      operatorName: 'Mitidja Lines',
      vehicle: 'Minibus',
    ),
    (
      kind: TravelKind.communityBus,
      hour: 17,
      minute: 15,
      extraMinutes: 20,
      extraPrice: -20,
      capacity: 30,
      seatsLeft: 6,
      operatorName: 'El Baraka Voyages',
      vehicle: 'Coach',
    ),
    (
      kind: TravelKind.communityBus,
      hour: 19,
      minute: 0,
      extraMinutes: 0,
      extraPrice: 10,
      capacity: 18,
      seatsLeft: 1,
      operatorName: 'Mitidja Lines',
      vehicle: 'Minibus',
    ),
    (
      kind: TravelKind.regularVan,
      hour: 9,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 8,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.regularVan,
      hour: 11,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 4,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.regularVan,
      hour: 14,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 12,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.regularVan,
      hour: 18,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 6,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.comfortVan,
      hour: 10,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 7,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.comfortVan,
      hour: 15,
      minute: 0,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 3,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
    (
      kind: TravelKind.comfortVan,
      hour: 18,
      minute: 30,
      extraMinutes: -10,
      extraPrice: 0,
      capacity: 15,
      seatsLeft: 10,
      operatorName: 'NaqlPlus',
      vehicle: 'Van',
    ),
  ];

  static const _algiers = Stop(
    id: 'algiers',
    names: {'en': 'Algiers', 'fr': 'Alger', 'ar': 'الجزائر'},
    position: LatLng(36.7640, 3.0570),
  );
  static const _blida = Stop(
    id: 'blida',
    names: {'en': 'Blida', 'fr': 'Blida', 'ar': 'البليدة'},
    position: LatLng(36.4720, 2.8330),
  );
  static const _bouira = Stop(
    id: 'bouira',
    names: {'en': 'Bouira', 'fr': 'Bouira', 'ar': 'البويرة'},
    position: LatLng(36.3750, 3.9020),
  );
  static const _boumerdes = Stop(
    id: 'boumerdes',
    names: {'en': 'Boumerdès', 'fr': 'Boumerdès', 'ar': 'بومرداس'},
    position: LatLng(36.7600, 3.4730),
  );
  static const _tipaza = Stop(
    id: 'tipaza',
    names: {'en': 'Tipaza', 'fr': 'Tipaza', 'ar': 'تيبازة'},
    position: LatLng(36.5890, 2.4470),
  );
  static const _tiziOuzou = Stop(
    id: 'tizi-ouzou',
    names: {'en': 'Tizi Ouzou', 'fr': 'Tizi Ouzou', 'ar': 'تيزي وزو'},
    position: LatLng(36.7117, 4.0459),
  );

  // Simplified lines, close to the main roads. Every route also runs in the
  // other direction. Pairs that are missing here have no trips.
  static const List<_Route> _routes = [
    (
      from: _boumerdes,
      to: _algiers,
      minutes: 70,
      price: 150,
      path: [
        LatLng(36.7600, 3.4730),
        LatLng(36.7290, 3.4110),
        LatLng(36.7330, 3.3430),
        LatLng(36.7330, 3.2820),
        LatLng(36.7170, 3.2130),
        LatLng(36.7290, 3.1650),
        LatLng(36.7400, 3.1050),
        LatLng(36.7640, 3.0570),
      ],
    ),
    (
      from: _blida,
      to: _algiers,
      minutes: 65,
      price: 160,
      path: [
        LatLng(36.4720, 2.8330),
        LatLng(36.5180, 2.8780),
        LatLng(36.5760, 2.9150),
        LatLng(36.6560, 2.9290),
        LatLng(36.7070, 2.9850),
        LatLng(36.7350, 3.0500),
        LatLng(36.7640, 3.0570),
      ],
    ),
    (
      from: _tipaza,
      to: _algiers,
      minutes: 80,
      price: 200,
      path: [
        LatLng(36.5890, 2.4470),
        LatLng(36.6100, 2.5900),
        LatLng(36.6370, 2.6900),
        LatLng(36.7050, 2.8400),
        LatLng(36.7450, 2.9500),
        LatLng(36.7640, 3.0570),
      ],
    ),
    (
      from: _boumerdes,
      to: _tiziOuzou,
      minutes: 70,
      price: 180,
      path: [
        LatLng(36.7600, 3.4730),
        LatLng(36.7270, 3.5550),
        LatLng(36.7450, 3.7200),
        LatLng(36.7460, 3.8300),
        LatLng(36.7340, 3.9620),
        LatLng(36.7117, 4.0459),
      ],
    ),
    (
      from: _algiers,
      to: _tiziOuzou,
      minutes: 110,
      price: 300,
      path: [
        LatLng(36.7640, 3.0570),
        LatLng(36.7400, 3.1050),
        LatLng(36.7170, 3.2130),
        LatLng(36.7330, 3.3430),
        LatLng(36.7290, 3.4110),
        LatLng(36.7270, 3.5550),
        LatLng(36.7460, 3.8300),
        LatLng(36.7340, 3.9620),
        LatLng(36.7117, 4.0459),
      ],
    ),
    (
      from: _algiers,
      to: _bouira,
      minutes: 120,
      price: 350,
      path: [
        LatLng(36.7640, 3.0570),
        LatLng(36.7400, 3.1050),
        LatLng(36.7170, 3.2130),
        LatLng(36.6500, 3.3300),
        LatLng(36.5640, 3.5930),
        LatLng(36.4700, 3.7300),
        LatLng(36.3750, 3.9020),
      ],
    ),
  ];
}

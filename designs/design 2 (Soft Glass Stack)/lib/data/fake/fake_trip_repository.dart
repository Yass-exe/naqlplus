import 'package:latlong2/latlong.dart';

import '../models/stop.dart';
import '../models/trip.dart';
import '../repositories/trip_repository.dart';

/// Demo data kept in memory. Operators and prices are invented.
class FakeTripRepository implements TripRepository {
  FakeTripRepository({
    DateTime Function() now = DateTime.now,
    this.delay = const Duration(milliseconds: 500),
  }) : _trips = _buildTrips(now());

  /// Imitates a network wait, so loading states are visible.
  final Duration delay;
  final List<Trip> _trips;

  @override
  Future<Trip?> nextBookedTrip() async {
    await Future<void>.delayed(delay);
    return _trips.first;
  }

  @override
  Future<List<Trip>> tomorrowTrips() async {
    await Future<void>.delayed(delay);
    return _trips.skip(1).toList();
  }

  @override
  Future<Trip?> tripById(String id) async {
    await Future<void>.delayed(delay);
    for (final trip in _trips) {
      if (trip.id == id) return trip;
    }
    return null;
  }

  static const _boumerdes = Stop(
    id: 'boumerdes',
    name: 'Boumerdès',
    position: LatLng(36.7600, 3.4730),
  );
  static const _algiers = Stop(
    id: 'algiers',
    name: 'Algiers',
    position: LatLng(36.7640, 3.0570),
  );
  static const _blida = Stop(
    id: 'blida',
    name: 'Blida',
    position: LatLng(36.4720, 2.8330),
  );

  // Simplified lines, close to the main roads.
  static const _boumerdesToAlgiers = [
    LatLng(36.7600, 3.4730),
    LatLng(36.7290, 3.4110),
    LatLng(36.7330, 3.3430),
    LatLng(36.7330, 3.2820),
    LatLng(36.7170, 3.2130),
    LatLng(36.7290, 3.1650),
    LatLng(36.7400, 3.1050),
    LatLng(36.7640, 3.0570),
  ];
  static const _blidaToAlgiers = [
    LatLng(36.4720, 2.8330),
    LatLng(36.5180, 2.8780),
    LatLng(36.5760, 2.9150),
    LatLng(36.6560, 2.9290),
    LatLng(36.7070, 2.9850),
    LatLng(36.7350, 3.0500),
    LatLng(36.7640, 3.0570),
  ];

  static List<Trip> _buildTrips(DateTime now) {
    DateTime at(int hour, int minute) =>
        DateTime(now.year, now.month, now.day + 1, hour, minute);
    return [
      Trip(
        id: 't1',
        from: _boumerdes,
        to: _algiers,
        departure: at(7, 0),
        arrival: at(8, 10),
        price: 150,
        capacity: 18,
        seatsLeft: 2,
        operatorName: 'Sahel Transport',
        vehicle: 'Minibus',
        path: _boumerdesToAlgiers,
      ),
      Trip(
        id: 't2',
        from: _boumerdes,
        to: _algiers,
        departure: at(7, 30),
        arrival: at(8, 45),
        price: 140,
        capacity: 30,
        seatsLeft: 11,
        operatorName: 'El Baraka Voyages',
        vehicle: 'Coach',
        path: _boumerdesToAlgiers,
      ),
      Trip(
        id: 't3',
        from: _blida,
        to: _algiers,
        departure: at(7, 45),
        arrival: at(8, 50),
        price: 160,
        capacity: 18,
        seatsLeft: 1,
        operatorName: 'Mitidja Lines',
        vehicle: 'Minibus',
        path: _blidaToAlgiers,
      ),
      Trip(
        id: 't4',
        from: _boumerdes,
        to: _algiers,
        departure: at(8, 0),
        arrival: at(9, 15),
        price: 150,
        capacity: 18,
        seatsLeft: 0,
        operatorName: 'Sahel Transport',
        vehicle: 'Minibus',
        path: _boumerdesToAlgiers,
      ),
    ];
  }
}

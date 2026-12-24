import 'package:latlong2/latlong.dart';

import 'stop.dart';

/// One departure of one vehicle, published by an operator.
class Trip {
  const Trip({
    required this.id,
    required this.from,
    required this.to,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.capacity,
    required this.seatsLeft,
    required this.operatorName,
    required this.vehicle,
    required this.path,
  });

  final String id;
  final Stop from;
  final Stop to;
  final DateTime departure;
  final DateTime arrival;

  /// Price of one seat, in Algerian dinars.
  final int price;
  final int capacity;
  final int seatsLeft;
  final String operatorName;
  final String vehicle;

  /// Points of the line drawn on the map, from departure to destination.
  final List<LatLng> path;

  /// Such as "Boumerdès – Tizi Ouzou". Never breaks a line inside a name.
  String get routeName => routeNameOf(from, to);

  static String routeNameOf(Stop from, Stop to) =>
      [from, to].map((stop) => stop.name.replaceAll(' ', '\u00a0')).join(' – ');

  bool get isFull => seatsLeft == 0;
  Duration get duration => arrival.difference(departure);

  /// Daily trips can be cancelled for free until 2 hours before departure.
  DateTime get cancelUntil => departure.subtract(const Duration(hours: 2));

  Trip withSeatsLeft(int seatsLeft) => Trip(
    id: id,
    from: from,
    to: to,
    departure: departure,
    arrival: arrival,
    price: price,
    capacity: capacity,
    seatsLeft: seatsLeft,
    operatorName: operatorName,
    vehicle: vehicle,
    path: path,
  );
}

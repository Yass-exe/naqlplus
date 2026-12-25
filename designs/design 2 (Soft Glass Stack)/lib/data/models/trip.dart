import 'package:latlong2/latlong.dart';

import 'stop.dart';

/// The three ways to travel, from the cheapest seat to the dearest.
enum TravelKind { communityBus, regularVan, comfortVan }

/// One departure of one vehicle, published by an operator.
class Trip {
  const Trip({
    required this.id,
    required this.kind,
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
  final TravelKind kind;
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

  /// The same bus on every day: route, operator and time.
  String get lineId =>
      '${from.id}-${to.id}-$operatorName-${departure.hour}-${departure.minute}';

  bool get isFull => seatsLeft == 0;
  Duration get duration => arrival.difference(departure);

  /// Daily trips can be cancelled for free until 2 hours before departure.
  DateTime get cancelUntil => departure.subtract(const Duration(hours: 2));

  Trip withSeatsLeft(int seatsLeft) => Trip(
    id: id,
    kind: kind,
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

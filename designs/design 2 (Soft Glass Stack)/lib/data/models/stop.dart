import 'package:latlong2/latlong.dart';

/// A place where passengers get on or off.
class Stop {
  const Stop({required this.id, required this.name, required this.position});

  final String id;
  final String name;
  final LatLng position;
}

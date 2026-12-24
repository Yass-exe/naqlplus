import 'package:latlong2/latlong.dart';

/// A place where passengers get on or off.
class Stop {
  const Stop({required this.id, required this.names, required this.position});

  final String id;

  /// By language code. English is always there.
  final Map<String, String> names;

  String nameIn(String language) => names[language] ?? names['en']!;
  final LatLng position;
}

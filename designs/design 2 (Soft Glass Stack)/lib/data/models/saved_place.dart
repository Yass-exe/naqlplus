import 'stop.dart';

enum PlaceLabel { home, work, other }

class SavedPlace {
  const SavedPlace({required this.label, required this.stop});

  final PlaceLabel label;
  final Stop stop;
}

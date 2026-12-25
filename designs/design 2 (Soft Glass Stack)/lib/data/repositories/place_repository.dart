import '../models/saved_place.dart';

abstract interface class PlaceRepository {
  Future<List<SavedPlace>> savedBy(String username);

  /// A passenger has one home and one work, so these replace the old one.
  Future<void> save(String username, SavedPlace place);

  Future<void> remove(String username, SavedPlace place);
}

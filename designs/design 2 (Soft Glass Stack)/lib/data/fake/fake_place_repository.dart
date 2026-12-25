import '../models/saved_place.dart';
import '../repositories/place_repository.dart';
import 'city_map.dart';
import 'fake_auth_repository.dart';

class FakePlaceRepository implements PlaceRepository {
  FakePlaceRepository({this.delay = const Duration(milliseconds: 500)});

  final Duration delay;
  final _places = <String, List<SavedPlace>>{
    FakeAuthRepository.demoPassenger.username: [
      SavedPlace(
        label: PlaceLabel.home,
        stop: CityMap.place('boumerdes-centre'),
      ),
      SavedPlace(label: PlaceLabel.work, stop: CityMap.place('grande-poste')),
    ],
  };

  @override
  Future<List<SavedPlace>> savedBy(String username) async {
    await Future<void>.delayed(delay);
    return [...?_places[username]]
      ..sort((a, b) => a.label.index.compareTo(b.label.index));
  }

  @override
  Future<void> save(String username, SavedPlace place) async {
    _places.putIfAbsent(username, () => [])
      ..removeWhere(
        (old) => old.label == PlaceLabel.other
            ? old.stop.id == place.stop.id && place.label == PlaceLabel.other
            : old.label == place.label,
      )
      ..add(place);
  }

  @override
  Future<void> remove(String username, SavedPlace place) async =>
      _places[username]?.removeWhere(
        (old) => old.label == place.label && old.stop.id == place.stop.id,
      );
}

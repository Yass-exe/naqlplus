import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/saved_place.dart';
import '../models/stop.dart';
import 'session.dart';
import 'sources.dart';

final savedPlacesProvider =
    AsyncNotifierProvider<SavedPlacesNotifier, List<SavedPlace>>(
      SavedPlacesNotifier.new,
    );

class SavedPlacesNotifier extends AsyncNotifier<List<SavedPlace>> {
  @override
  Future<List<SavedPlace>> build() async {
    final username = ref.watch(usernameProvider);
    if (username == null) return const [];
    return ref.watch(placeRepositoryProvider).savedBy(username);
  }

  Future<void> save(SavedPlace place) => _change(
    (username) => ref.read(placeRepositoryProvider).save(username, place),
  );

  Future<void> remove(SavedPlace place) => _change(
    (username) => ref.read(placeRepositoryProvider).remove(username, place),
  );

  Future<void> _change(Future<void> Function(String username) change) async {
    final username = ref.read(usernameProvider)!;
    await change(username);
    state = AsyncData(
      await ref.read(placeRepositoryProvider).savedBy(username),
    );
  }
}

final homePlaceProvider = Provider<Stop?>((ref) {
  for (final place in ref.watch(savedPlacesProvider).value ?? <SavedPlace>[]) {
    if (place.label == PlaceLabel.home) return place.stop;
  }
  return null;
});

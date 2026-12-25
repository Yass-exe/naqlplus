import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/group_request.dart';
import 'session.dart';
import 'sources.dart';

final groupsProvider = StreamProvider<List<GroupRequest>>((ref) {
  final username = ref.watch(usernameProvider);
  if (username == null) return Stream.value(const []);
  return ref.watch(groupRepositoryProvider).requestsOf(username);
});

final groupProvider = Provider.family<AsyncValue<GroupRequest?>, String>(
  (ref, id) => ref.watch(groupsProvider).whenData((requests) {
    for (final request in requests) {
      if (request.id == id) return request;
    }
    return null;
  }),
);

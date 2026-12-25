import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/driver_work.dart';
import 'session.dart';
import 'sources.dart';

final driverWorkProvider = StreamProvider<DriverWork>((ref) {
  final username = ref.watch(usernameProvider);
  if (username == null) return Stream.value(const DriverWork());
  return ref.watch(driverRepositoryProvider).workOf(username);
});

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/passenger.dart';
import 'sources.dart';

final sessionProvider = NotifierProvider<SessionNotifier, Passenger?>(
  SessionNotifier.new,
);

/// Changes only when someone else logs in, not when they edit their profile.
final usernameProvider = Provider<String?>(
  (ref) => ref.watch(sessionProvider.select((user) => user?.username)),
);

/// Null when nobody is logged in.
class SessionNotifier extends Notifier<Passenger?> {
  @override
  Passenger? build() => null;

  Future<void> logIn(String login, String password) async {
    state = await ref
        .read(authRepositoryProvider)
        .logIn(login: login, password: password);
  }

  Future<void> register(Passenger passenger, String password) async {
    state = await ref
        .read(authRepositoryProvider)
        .register(passenger: passenger, password: password);
  }

  Future<void> update(Passenger passenger) async {
    state = await ref.read(authRepositoryProvider).update(passenger);
  }

  void logOut() {
    state = null;
  }
}

import '../models/passenger.dart';

enum AuthProblem { wrongLogin, usernameTaken, phoneTaken }

class AuthException implements Exception {
  const AuthException(this.problem);

  final AuthProblem problem;
}

abstract interface class AuthRepository {
  /// [login] is a phone number or a username. Throws [AuthException].
  Future<Passenger> logIn({required String login, required String password});

  /// Throws [AuthException] when the username or phone is already used.
  Future<Passenger> register({
    required Passenger passenger,
    required String password,
  });

  /// Changes the name or phone of the account with this username. Throws
  /// [AuthException] when the phone belongs to someone else.
  Future<Passenger> update(Passenger passenger);
}

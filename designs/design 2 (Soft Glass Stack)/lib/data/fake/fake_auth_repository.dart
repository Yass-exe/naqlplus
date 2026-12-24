import '../models/passenger.dart';
import '../repositories/auth_repository.dart';

/// Accounts kept in memory until the app closes. The backend will store them
/// for real, with hashed passwords.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.delay = const Duration(milliseconds: 500)});

  static const demoPassenger = Passenger(
    name: 'Amina',
    username: 'amina',
    phone: '0550123456',
  );
  static const demoPassword = 'demo1234';

  final Duration delay;
  final _accounts = [(passenger: demoPassenger, password: demoPassword)];

  @override
  Future<Passenger> logIn({
    required String login,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    for (final account in _accounts) {
      final Passenger(:phone, :username) = account.passenger;
      if ((login == phone || login == username) &&
          password == account.password) {
        return account.passenger;
      }
    }
    // The same answer for both mistakes, so nobody can find out who has an
    // account.
    throw const AuthException(AuthProblem.wrongLogin);
  }

  @override
  Future<Passenger> register({
    required Passenger passenger,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    for (final account in _accounts) {
      if (account.passenger.username == passenger.username) {
        throw const AuthException(AuthProblem.usernameTaken);
      }
      if (account.passenger.phone == passenger.phone) {
        throw const AuthException(AuthProblem.phoneTaken);
      }
    }
    _accounts.add((passenger: passenger, password: password));
    return passenger;
  }
}

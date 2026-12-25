import '../models/driver_work.dart';

/// The passenger's code did not match.
class WrongPin implements Exception {
  const WrongPin();
}

/// Drivers can't work before an administrator approves them.
class NotApproved implements Exception {
  const NotApproved();
}

abstract interface class DriverRepository {
  Stream<DriverWork> workOf(String username);

  Future<void> apply(
    String username, {
    required String vehicle,
    required String plate,
  });

  /// Throws [NotApproved].
  Future<void> setOnline(String username, {required bool isOnline});

  Future<void> accept(String username);
  Future<void> decline(String username);
  Future<void> arrive(String username);

  /// Throws [WrongPin].
  Future<void> start(String username, String pin);
  Future<void> finish(String username);
}

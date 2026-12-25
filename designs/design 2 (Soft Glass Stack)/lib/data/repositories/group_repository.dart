import '../models/group_request.dart';
import '../models/stop.dart';

abstract interface class GroupRepository {
  /// Latest first, sent again whenever an offer arrives.
  Stream<List<GroupRequest>> requestsOf(String username);

  Future<GroupRequest> send(
    String username, {
    required Stop from,
    required Stop to,
    required DateTime departure,
    required int passengers,
  });

  /// Accepting one offer closes the others.
  Future<void> accept(String requestId, String offerId);

  /// Throws `TooLateToCancel` less than 48 hours before.
  Future<void> cancel(String requestId);
}

import 'dart:async';

import '../../core/geo.dart';
import '../models/group_request.dart';
import '../models/stop.dart';
import '../repositories/booking_repository.dart';
import '../repositories/group_repository.dart';
import 'demo_pace.dart';
import 'live_values.dart';

/// Operators answer each request one after the other, with invented prices.
class FakeGroupRepository implements GroupRepository {
  FakeGroupRepository({
    required this.now,
    this.pace = const DemoPace(),
    this.delay = const Duration(milliseconds: 500),
  });

  final DateTime Function() now;
  final DemoPace pace;
  final Duration delay;
  final _requests = LiveValues<List<GroupRequest>>((_) => const []);
  final _timers = <Timer>[];
  var _nextId = 300;

  static const _operators = [
    ('El Baraka Voyages', 4.8, 1.0),
    ('Sahel Transport', 4.6, 0.92),
    ('Mitidja Lines', 4.9, 1.12),
  ];

  @override
  Stream<List<GroupRequest>> requestsOf(String username) =>
      _requests.watch(username);

  @override
  Future<GroupRequest> send(
    String username, {
    required Stop from,
    required Stop to,
    required DateTime departure,
    required int passengers,
  }) async {
    await Future<void>.delayed(delay);
    final request = GroupRequest(
      id: 'G${++_nextId}',
      from: from,
      to: to,
      departure: departure,
      passengers: passengers,
    );
    _requests[username] = [request, ..._requests[username]];
    for (final (index, operator) in _operators.indexed) {
      _timers.add(
        Timer(
          pace.answer * (index + 1),
          () => _change(request.id, (request) {
            final isOpen = !request.isCanceled && request.acceptedId == null;
            if (!isOpen) return request;
            return request.copyWith(
              offers: [...request.offers, _offer(request, index, operator)],
            );
          }),
        ),
      );
    }
    return request;
  }

  GroupOffer _offer(
    GroupRequest request,
    int index,
    (String, double, double) operator,
  ) {
    final (name, rating, rate) = operator;
    // Roads are about a third longer than a straight line.
    final km = kmBetween(request.from.position, request.to.position) * 1.3;
    final isCoach = request.passengers > 18;
    final base = isCoach ? 9000 + km * 130 : 4500 + km * 80;
    return GroupOffer(
      id: '${request.id}-$index',
      operatorName: name,
      vehicle: isCoach ? 'Coach' : 'Minibus',
      capacity: isCoach ? 50 : 18,
      price: (base * rate / 100).round() * 100,
      rating: rating,
    );
  }

  @override
  Future<void> accept(String requestId, String offerId) async {
    await Future<void>.delayed(delay);
    _change(requestId, (request) => request.copyWith(acceptedId: offerId));
  }

  @override
  Future<void> cancel(String requestId) async {
    await Future<void>.delayed(delay);
    _change(requestId, (request) {
      if (!request.canCancel(now())) throw const TooLateToCancel();
      return request.copyWith(isCanceled: true);
    });
  }

  void _change(String id, GroupRequest Function(GroupRequest) change) {
    for (final username in [..._requests.usernames]) {
      if (_requests[username].any((request) => request.id == id)) {
        _requests[username] = [
          for (final request in _requests[username])
            if (request.id == id) change(request) else request,
        ];
      }
    }
  }

  void dispose() {
    for (final timer in _timers) {
      timer.cancel();
    }
    _requests.close();
  }
}

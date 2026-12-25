import 'dart:async';

import 'package:latlong2/latlong.dart';

import '../../core/geo.dart';
import '../models/ride.dart';
import '../models/stop.dart';
import '../models/wallet.dart';
import '../repositories/ride_repository.dart';
import '../repositories/wallet_repository.dart';
import 'city_map.dart';
import 'demo_pace.dart';
import 'fake_auth_repository.dart';
import 'fake_wallet_repository.dart';
import 'live_values.dart';

/// Rides that live on their own: a driver is found, drives to the pickup,
/// waits, and takes the passenger to the destination. Leaving the page does
/// not stop them.
class FakeRideRepository implements RideRepository {
  FakeRideRepository(
    this._wallets, {
    required this.now,
    this.pace = const DemoPace(),
    this.delay = const Duration(milliseconds: 500),
  });

  final FakeWalletRepository _wallets;
  final DateTime Function() now;
  final DemoPace pace;
  final Duration delay;

  late final _rides = LiveValues<List<Ride>>(
    (username) => username == FakeAuthRepository.demoPassenger.username
        ? [_pastRide()]
        : const [],
  );

  /// The next step of each ride.
  final _steps = <String, Timer>{};
  final _replies = <Timer>{};
  var _nextId = 700;

  static const _drivers = [
    Driver(
      name: 'Karim',
      rating: 4.9,
      vehicle: 'Renault Master',
      plate: '01234 118 35',
    ),
    Driver(
      name: 'Nadia',
      rating: 4.8,
      vehicle: 'Fiat Ducato',
      plate: '04567 120 16',
    ),
    Driver(
      name: 'Sofiane',
      rating: 4.7,
      vehicle: 'Toyota HiAce',
      plate: '07890 116 16',
    ),
  ];
  static const _comfortDriver = Driver(
    name: 'Mourad',
    rating: 4.8,
    vehicle: 'Mercedes Sprinter',
    plate: '02468 119 35',
  );

  @override
  Future<List<Stop>> places() async {
    await Future<void>.delayed(delay);
    return CityMap.places;
  }

  @override
  Stop pinAt(LatLng position) {
    final near = CityMap.nearest(position);
    return Stop(
      id: 'pin-${position.latitude}-${position.longitude}',
      names: {
        'en': 'Near ${near.nameIn('en')}',
        'fr': 'Près de ${near.nameIn('fr')}',
        'ar': 'قرب ${near.nameIn('ar')}',
      },
      position: position,
    );
  }

  @override
  Future<RidePlan> plan({
    required Stop from,
    Stop? via,
    required Stop to,
  }) async {
    await Future<void>.delayed(delay);
    return _plan(from, via, to);
  }

  @override
  Stream<List<Ride>> ridesOf(String username) => _rides.watch(username);

  @override
  Future<Ride> request(String username, RideRequest request) async {
    await Future<void>.delayed(delay);
    final leaveAt = request.leaveAt;
    final isLater = leaveAt != null && leaveAt.isAfter(now());
    final plan = _plan(request.from, request.via, request.to);
    final price = plan.priceOf(request.kind);
    final code = request.promoCode;
    final discount = code == null
        ? 0
        : await _wallets.discountFor(username, code, price);
    // No waiting below this line, so two requests can't both pass.
    if (!isLater && _rides[username].any((ride) => ride.status.isLive)) {
      throw const RideInProgress();
    }
    final wallet = _wallets.of(username);
    if (request.payWith == PayWith.card && !wallet.hasCard) {
      throw const WalletException(WalletProblem.noCard);
    }
    if (request.payWith == PayWith.wallet) {
      _wallets.charge(
        username,
        price - discount,
        MoneyMove.ride,
        to: request.to,
      );
    }
    if (code != null) _wallets.usePromo(username, code);

    final number = ++_nextId;
    final ride = Ride(
      id: 'R$number',
      request: request,
      plan: plan,
      discount: discount,
      pin: '${1000 + number * 37 % 9000}',
      status: RideStatus.scheduled,
      createdAt: now(),
      phaseStarted: now(),
    );
    _rides[username] = [ride, ..._rides[username]];
    if (isLater) {
      _after(leaveAt.difference(now()), ride.id, _search);
    } else {
      _search(ride.id);
    }
    return _find(ride.id).$2;
  }

  @override
  Future<void> startNow(String id) async {
    final (username, ride) = _find(id);
    if (_rides[username].any((ride) => ride.status.isLive)) {
      throw const RideInProgress();
    }
    if (ride.status == RideStatus.scheduled) _search(id);
  }

  @override
  Future<void> cancel(String id) async {
    await Future<void>.delayed(delay);
    final (username, ride) = _find(id);
    if (!ride.status.canCancel) throw const RideStarted();
    _steps.remove(id)?.cancel();
    final code = ride.request.promoCode;
    if (code != null) _wallets.returnPromo(username, code);
    if (ride.request.payWith == PayWith.wallet) {
      _wallets.refund(username, ride.price, to: ride.request.to);
    }
    _change(id, (ride) => ride.copyWith(status: RideStatus.canceled));
  }

  @override
  Future<void> sendMessage(String id, String text) async {
    _change(
      id,
      (ride) =>
          ride.copyWith(messages: [...ride.messages, ChatMessage.mine(text)]),
    );
    late final Timer timer;
    timer = Timer(pace.answer, () {
      _replies.remove(timer);
      _change(id, (ride) {
        final reply = switch (ride.status) {
          RideStatus.onTheWay => DriverReply.twoMinutes,
          RideStatus.arrived => DriverReply.here,
          _ => DriverReply.ok,
        };
        return ride.copyWith(
          messages: [...ride.messages, ChatMessage.driver(reply)],
        );
      });
    });
    _replies.add(timer);
  }

  @override
  Future<void> rate(String id, {required int stars, required int tip}) async {
    await Future<void>.delayed(delay);
    final (username, ride) = _find(id);
    if (ride.stars != null) return;
    if (tip > 0 && ride.request.payWith == PayWith.wallet) {
      await _wallets.pay(username, tip, MoneyMove.tip, to: ride.request.to);
    }
    _change(id, (ride) => ride.copyWith(stars: stars, tip: tip));
  }

  // ---- The steps of a ride, one after the other ----

  /// Starts a planned ride too. It waits if another ride is still going.
  void _search(String id) {
    final (username, _) = _find(id);
    if (_rides[username].any((ride) => ride.id != id && ride.status.isLive)) {
      _after(const Duration(minutes: 1), id, _search);
      return;
    }
    _enter(id, RideStatus.searching, pace.searching, _findDriver);
  }

  void _findDriver(String id) {
    final (_, ride) = _find(id);
    final driver = ride.request.kind == RideKind.comfort
        ? _comfortDriver
        : _drivers[int.parse(id.substring(1)) % _drivers.length];
    final pickup = ride.request.from.position;
    final near = CityMap.nearest(pickup).id;
    final start = CityMap.place(CityMap.neighbours(near).first).position;
    _change(
      id,
      (ride) =>
          ride.copyWith(driver: driver, approach: CityMap.route(start, pickup)),
      silent: true,
    );
    _enter(id, RideStatus.onTheWay, pace.approach, _arrive);
  }

  void _arrive(String id) =>
      _enter(id, RideStatus.arrived, pace.waiting, _depart);

  void _depart(String id) => _enter(id, RideStatus.riding, pace.riding, _end);

  void _end(String id) =>
      _change(id, (ride) => ride.copyWith(status: RideStatus.completed));

  void _enter(
    String id,
    RideStatus status,
    Duration length,
    void Function(String id) next,
  ) {
    _change(
      id,
      (ride) => ride.copyWith(
        status: status,
        phaseStarted: now(),
        phaseLength: length,
      ),
    );
    _after(length, id, next);
  }

  void _after(Duration wait, String id, void Function(String id) next) {
    _steps.remove(id)?.cancel();
    _steps[id] = Timer(wait, () => next(id));
  }

  (String, Ride) _find(String id) {
    for (final username in _rides.usernames) {
      for (final ride in _rides[username]) {
        if (ride.id == id) return (username, ride);
      }
    }
    throw StateError('No ride $id');
  }

  void _change(String id, Ride Function(Ride) change, {bool silent = false}) {
    final (username, _) = _find(id);
    final rides = [
      for (final ride in _rides[username])
        if (ride.id == id) change(ride) else ride,
    ];
    if (silent) {
      _rides.replaceQuietly(username, rides);
    } else {
      _rides[username] = rides;
    }
  }

  RidePlan _plan(Stop from, Stop? via, Stop to) {
    final path = via == null
        ? CityMap.route(from.position, to.position)
        : [
            ...CityMap.route(from.position, via.position),
            ...CityMap.route(via.position, to.position).skip(1),
          ];
    final km = pathKm(path);
    // About 38 km/h with the traffic, and 3 minutes to get in and out.
    return RidePlan(path: path, km: km, minutes: (km / 38 * 60).round() + 3);
  }

  Ride _pastRide() {
    final at = now().subtract(const Duration(days: 2, hours: 3));
    final request = RideRequest(
      from: CityMap.place('grande-poste'),
      to: CityMap.place('airport'),
      kind: RideKind.regular,
      payWith: PayWith.cash,
    );
    return Ride(
      id: 'R699',
      request: request,
      plan: _plan(request.from, null, request.to),
      discount: 0,
      pin: '4417',
      status: RideStatus.completed,
      createdAt: at,
      phaseStarted: at,
      driver: _drivers[1],
      stars: 5,
    );
  }

  void dispose() {
    for (final timer in [..._steps.values, ..._replies]) {
      timer.cancel();
    }
    _rides.close();
  }
}

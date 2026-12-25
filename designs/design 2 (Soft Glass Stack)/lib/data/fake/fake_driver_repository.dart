import 'dart:async';

import '../../core/geo.dart';
import '../models/driver_work.dart';
import '../models/ride.dart';
import '../repositories/driver_repository.dart';
import 'city_map.dart';
import 'demo_pace.dart';
import 'live_values.dart';

/// Sends invented passengers to a driver who is online.
class FakeDriverRepository implements DriverRepository {
  FakeDriverRepository({this.pace = const DemoPace()});

  final DemoPace pace;
  final _work = LiveValues<DriverWork>((_) => const DriverWork());
  final _timers = <String, Timer>{};
  var _nextJob = 0;

  static const _jobs = [
    ('Lina', 4.9, 'boumerdes-centre', 'rouiba', '2741'),
    ('Reda', 4.6, 'bab-ezzouar', 'hydra', '5093'),
    ('Samia', 4.8, 'kharouba', 'airport', '8326'),
  ];

  @override
  Stream<DriverWork> workOf(String username) => _work.watch(username);

  @override
  Future<void> apply(
    String username, {
    required String vehicle,
    required String plate,
  }) async {
    _work[username] = DriverWork(
      approval: DriverApproval.pending,
      vehicle: vehicle,
      plate: plate,
    );
    _after(
      username,
      pace.answer * 2,
      () => _change(
        username,
        (work) => work.copyWith(approval: DriverApproval.approved),
      ),
    );
  }

  @override
  Future<void> setOnline(String username, {required bool isOnline}) async {
    final work = _work[username];
    if (work.approval != DriverApproval.approved) throw const NotApproved();
    // A driver with a passenger finishes the ride first.
    if (!isOnline && work.job != null && work.job!.step != JobStep.offered) {
      return;
    }
    _timers.remove(username)?.cancel();
    _work[username] = work.copyWith(isOnline: isOnline, job: () => null);
    if (isOnline) _after(username, pace.answer * 2, () => _offer(username));
  }

  void _offer(String username) {
    final (name, rating, from, to, pin) = _jobs[_nextJob++ % _jobs.length];
    final pickup = CityMap.place(from);
    final destination = CityMap.place(to);
    final path = CityMap.route(pickup.position, destination.position);
    final km = pathKm(path);
    final plan = RidePlan(path: path, km: km, minutes: 0);
    _change(
      username,
      (work) => work.copyWith(
        job: () => DriverJob(
          passengerName: name,
          passengerRating: rating,
          from: pickup,
          to: destination,
          path: path,
          km: km,
          price: plan.priceOf(RideKind.regular),
          pin: pin,
        ),
      ),
    );
  }

  @override
  Future<void> accept(String username) async =>
      _step(username, JobStep.toPickup);

  @override
  Future<void> decline(String username) async {
    _change(username, (work) => work.copyWith(job: () => null));
    _after(username, pace.answer * 2, () => _offer(username));
  }

  @override
  Future<void> arrive(String username) async =>
      _step(username, JobStep.waiting);

  @override
  Future<void> start(String username, String pin) async {
    if (_work[username].job?.pin != pin) throw const WrongPin();
    _step(username, JobStep.riding);
  }

  @override
  Future<void> finish(String username) async {
    _change(
      username,
      (work) => work.copyWith(job: () => null, done: [work.job!, ...work.done]),
    );
    _after(username, pace.answer * 3, () => _offer(username));
  }

  void _step(String username, JobStep step) =>
      _change(username, (work) => work.copyWith(job: () => work.job?.at(step)));

  void _change(String username, DriverWork Function(DriverWork) change) =>
      _work[username] = change(_work[username]);

  void _after(String username, Duration wait, void Function() next) {
    _timers.remove(username)?.cancel();
    _timers[username] = Timer(wait, next);
  }

  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _work.close();
  }
}

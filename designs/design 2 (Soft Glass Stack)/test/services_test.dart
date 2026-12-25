import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:naqlplus/core/geo.dart';
import 'package:naqlplus/data/fake/city_map.dart';
import 'package:naqlplus/data/fake/demo_pace.dart';
import 'package:naqlplus/data/fake/fake_driver_repository.dart';
import 'package:naqlplus/data/fake/fake_group_repository.dart';
import 'package:naqlplus/data/fake/fake_ride_repository.dart';
import 'package:naqlplus/data/fake/fake_wallet_repository.dart';
import 'package:naqlplus/data/models/driver_work.dart';
import 'package:naqlplus/data/models/ride.dart';
import 'package:naqlplus/data/repositories/booking_repository.dart';
import 'package:naqlplus/data/repositories/driver_repository.dart';
import 'package:naqlplus/data/repositories/ride_repository.dart';
import 'package:naqlplus/data/repositories/wallet_repository.dart';

const _step = Duration(milliseconds: 40);
const _pace = DemoPace.all(_step);

Matcher _wallet(WalletProblem problem) => throwsA(
  isA<WalletException>().having((e) => e.problem, 'problem', problem),
);

void main() {
  group('roads', () {
    test('join every pair of places, from one to the other', () {
      for (final a in CityMap.places) {
        for (final b in CityMap.places) {
          if (a == b) continue;
          final path = CityMap.route(a.position, b.position);
          expect(path.first, a.position);
          expect(path.last, b.position);
          expect(
            pathKm(path),
            greaterThanOrEqualTo(kmBetween(a.position, b.position) - 0.01),
          );
        }
      }
    });

    test('halfway by distance, not by number of points', () {
      const path = [LatLng(36, 3), LatLng(36, 3.1), LatLng(36, 4)];
      expect(pointAlong(path, 0.5).longitude, closeTo(3.5, 0.01));
      expect(pointAlong(path, 0), path.first);
      expect(pointAlong(path, 1).longitude, closeTo(4, 0.001));
    });
  });

  group('rides', () {
    late FakeWalletRepository wallets;
    late FakeRideRepository rides;
    var now = DateTime(2026, 12, 24, 10);
    final from = CityMap.place('grande-poste');
    final to = CityMap.place('airport');

    setUp(() {
      now = DateTime(2026, 12, 24, 10);
      wallets = FakeWalletRepository(now: () => now, delay: Duration.zero);
      rides = FakeRideRepository(
        wallets,
        now: () => now,
        pace: _pace,
        delay: Duration.zero,
      );
    });
    tearDown(() {
      rides.dispose();
      wallets.dispose();
    });

    RideRequest ask({
      PayWith payWith = PayWith.cash,
      String? promo,
      DateTime? leaveAt,
      RideKind kind = RideKind.regular,
    }) => RideRequest(
      from: from,
      to: to,
      kind: kind,
      payWith: payWith,
      promoCode: promo,
      leaveAt: leaveAt,
    );
    Future<Ride> last() async => (await rides.ridesOf('amina').first).first;

    test('go through every step in order', () async {
      final seen = <RideStatus>[];
      final listening = rides.ridesOf('amina').listen((all) {
        final status = all.first.status;
        if (all.length == 2 && (seen.isEmpty || seen.last != status)) {
          seen.add(status);
        }
      });
      await rides.request('amina', ask());
      await Future<void>.delayed(_step * 8);
      await listening.cancel();
      expect(seen.where((status) => status != RideStatus.scheduled), [
        RideStatus.searching,
        RideStatus.onTheWay,
        RideStatus.arrived,
        RideStatus.riding,
        RideStatus.completed,
      ]);
      expect((await last()).driver, isNotNull);
    });

    test('only one at a time', () async {
      await rides.request('amina', ask());
      await expectLater(
        rides.request('amina', ask()),
        throwsA(isA<RideInProgress>()),
      );
    });

    test('two requests at the same moment give one ride', () async {
      final results = await Future.wait([
        for (var i = 0; i < 2; i++)
          rides
              .request('amina', ask(promo: i == 0 ? 'NAQL50' : null))
              .then((_) => true, onError: (_) => false),
      ]);
      expect(results.where((worked) => worked), hasLength(1));
    });

    test('canceled before the start give the money and code back', () async {
      await wallets.topUp('amina', 5000);
      final before = wallets.of('amina').balance;
      final ride = await rides.request(
        'amina',
        ask(payWith: PayWith.wallet, promo: 'marhaba'),
      );
      expect(ride.discount, greaterThan(0));
      expect(wallets.of('amina').balance, before - ride.price);
      await expectLater(
        wallets.discountFor('amina', 'MARHABA', 500),
        _wallet(WalletProblem.usedPromo),
      );
      await rides.cancel(ride.id);
      expect(wallets.of('amina').balance, before);
      expect(await wallets.discountFor('amina', 'MARHABA', 500), 100);
      await Future<void>.delayed(_step * 3);
      expect((await last()).status, RideStatus.canceled);
    });

    test("can't be canceled once riding", () async {
      final ride = await rides.request('amina', ask());
      while ((await last()).status != RideStatus.riding) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      await expectLater(rides.cancel(ride.id), throwsA(isA<RideStarted>()));
    });

    test('planned for later wait, and can start early in the demo', () async {
      final ride = await rides.request(
        'amina',
        ask(leaveAt: now.add(const Duration(hours: 5))),
      );
      await Future<void>.delayed(_step * 2);
      expect((await last()).status, RideStatus.scheduled);
      await rides.startNow(ride.id);
      expect((await last()).status, RideStatus.searching);
    });

    test('refuse an empty wallet and a missing card', () async {
      await expectLater(
        rides.request('new', ask(payWith: PayWith.wallet)),
        _wallet(WalletProblem.notEnough),
      );
      await expectLater(
        rides.request('new', ask(payWith: PayWith.card)),
        _wallet(WalletProblem.noCard),
      );
      await expectLater(
        wallets.topUp('new', 500),
        _wallet(WalletProblem.noCard),
      );
      await expectLater(
        wallets.discountFor('new', 'FREE', 500),
        _wallet(WalletProblem.unknownPromo),
      );
      expect(await rides.ridesOf('new').first, isEmpty);
    });

    test('the driver answers messages', () async {
      final ride = await rides.request('amina', ask());
      await rides.sendMessage(ride.id, 'Hello');
      await Future<void>.delayed(_step * 2);
      final messages = (await last()).messages;
      expect(messages, hasLength(2));
      expect(messages.last.isMine, isFalse);
    });
  });

  group('group trips', () {
    var now = DateTime(2026, 12, 24, 10);
    late FakeGroupRepository groups;
    setUp(() {
      now = DateTime(2026, 12, 24, 10);
      groups = FakeGroupRepository(
        now: () => now,
        pace: _pace,
        delay: Duration.zero,
      );
    });
    tearDown(() => groups.dispose());

    test('accepting one offer stops the others', () async {
      final request = await groups.send(
        'amina',
        from: CityMap.places.first,
        to: CityMap.places.last,
        departure: DateTime(2026, 12, 31, 8),
        passengers: 20,
      );
      await Future<void>.delayed(_step * 1.5);
      final first = (await groups.requestsOf('amina').first).first;
      expect(first.offers, hasLength(1));
      await groups.accept(request.id, first.offers.first.id);
      await Future<void>.delayed(_step * 3);
      final done = (await groups.requestsOf('amina').first).first;
      expect(done.offers, hasLength(1));
      expect(done.accepted, isNotNull);
    });

    test('cancel until 48 hours before', () async {
      final request = await groups.send(
        'amina',
        from: CityMap.places.first,
        to: CityMap.places.last,
        departure: DateTime(2026, 12, 31, 8),
        passengers: 20,
      );
      now = DateTime(2026, 12, 29, 8);
      await expectLater(
        groups.cancel(request.id),
        throwsA(isA<TooLateToCancel>()),
      );
      now = DateTime(2026, 12, 29, 7, 59);
      await groups.cancel(request.id);
      final canceled = (await groups.requestsOf('amina').first).first;
      expect(canceled.isCanceled, isTrue);
    });
  });

  test('a driver is approved, checks the code, and earns', () async {
    final drivers = FakeDriverRepository(pace: _pace);
    addTearDown(drivers.dispose);
    Future<DriverWork> work() => drivers.workOf('amina').first;
    await expectLater(
      drivers.setOnline('amina', isOnline: true),
      throwsA(isA<NotApproved>()),
    );
    await drivers.apply('amina', vehicle: 'Clio', plate: '1');
    await Future<void>.delayed(_step * 3);
    await drivers.setOnline('amina', isOnline: true);
    await Future<void>.delayed(_step * 3);
    final job = (await work()).job!;
    await drivers.accept('amina');
    await drivers.arrive('amina');
    await expectLater(drivers.start('amina', '0000'), throwsA(isA<WrongPin>()));
    await drivers.start('amina', job.pin);
    await drivers.finish('amina');
    expect((await work()).earned, job.earning);
    expect(job.earning, lessThan(job.price));
  });
}

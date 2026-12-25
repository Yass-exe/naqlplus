import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/ride.dart';
import '../models/stop.dart';
import 'places.dart';
import 'session.dart';
import 'sources.dart';

/// Every ride of the passenger, live.
final ridesProvider = StreamProvider<List<Ride>>((ref) {
  final username = ref.watch(usernameProvider);
  if (username == null) return Stream.value(const []);
  return ref.watch(rideRepositoryProvider).ridesOf(username);
});

final rideProvider = Provider.family<AsyncValue<Ride?>, String>(
  (ref, id) => ref.watch(ridesProvider).whenData((rides) {
    for (final ride in rides) {
      if (ride.id == id) return ride;
    }
    return null;
  }),
);

/// The ride happening now, if any.
final liveRideProvider = Provider<Ride?>((ref) {
  for (final ride in ref.watch(ridesProvider).value ?? const <Ride>[]) {
    if (ride.status.isLive) return ride;
  }
  return null;
});

final ridePlacesProvider = FutureProvider<List<Stop>>(
  (ref) => ref.watch(rideRepositoryProvider).places(),
);

/// What the passenger is preparing. [to] is null until they choose it.
typedef RideDraft = ({
  Stop? from,
  Stop? via,
  Stop? to,
  DateTime? leaveAt,
  RideKind kind,
  PayWith payWith,
  ({String code, int discount})? promo,
});

final rideDraftProvider = NotifierProvider<RideDraftNotifier, RideDraft>(
  RideDraftNotifier.new,
);

class RideDraftNotifier extends Notifier<RideDraft> {
  static const RideDraft _empty = (
    from: null,
    via: null,
    to: null,
    leaveAt: null,
    kind: RideKind.regular,
    payWith: PayWith.cash,
    promo: null,
  );

  @override
  RideDraft build() {
    ref.watch(usernameProvider);
    return _empty;
  }

  /// A new way has a new price, so the promo code must be checked again.
  void route({Stop? from, Stop? Function()? via, Stop? to}) => state = (
    from: from ?? state.from,
    via: via == null ? state.via : via(),
    to: to ?? state.to,
    leaveAt: state.leaveAt,
    kind: state.kind,
    payWith: state.payWith,
    promo: null,
  );

  void swap(Stop from) => state = (
    from: state.to ?? from,
    via: state.via,
    to: from,
    leaveAt: state.leaveAt,
    kind: state.kind,
    payWith: state.payWith,
    promo: null,
  );

  void leaveAt(DateTime? time) => state = (
    from: state.from,
    via: state.via,
    to: state.to,
    leaveAt: time,
    kind: state.kind,
    payWith: state.payWith,
    promo: state.promo,
  );

  void kind(RideKind kind) => state = (
    from: state.from,
    via: state.via,
    to: state.to,
    leaveAt: state.leaveAt,
    kind: kind,
    payWith: state.payWith,
    promo: null,
  );

  void payWith(PayWith payWith) => state = (
    from: state.from,
    via: state.via,
    to: state.to,
    leaveAt: state.leaveAt,
    kind: state.kind,
    payWith: payWith,
    promo: state.promo,
  );

  void promo(({String code, int discount})? promo) => state = (
    from: state.from,
    via: state.via,
    to: state.to,
    leaveAt: state.leaveAt,
    kind: state.kind,
    payWith: state.payWith,
    promo: promo,
  );

  void clear() => state = _empty;
}

/// Where the ride starts: the chosen place, else the saved home.
final ridePickupProvider = Provider<Stop?>((ref) {
  final chosen = ref.watch(rideDraftProvider).from;
  if (chosen != null) return chosen;
  final home = ref.watch(homePlaceProvider);
  if (home != null && home.id != ref.watch(rideDraftProvider).to?.id) {
    return home;
  }
  final places = ref.watch(ridePlacesProvider).value;
  final to = ref.watch(rideDraftProvider).to;
  return places?.firstWhere((place) => place.id != to?.id);
});

/// The way and the prices of the ride being prepared.
final ridePlanProvider = FutureProvider<RidePlan?>((ref) async {
  final from = ref.watch(ridePickupProvider);
  final (via, to) = ref.watch(
    rideDraftProvider.select((draft) => (draft.via, draft.to)),
  );
  if (from == null || to == null) return null;
  return ref.watch(rideRepositoryProvider).plan(from: from, via: via, to: to);
});

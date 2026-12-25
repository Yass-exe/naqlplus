import 'package:latlong2/latlong.dart';

import 'stop.dart';

/// Every ride is in one of our vans. Shared is one seat in a regular van.
enum RideKind {
  shared(seats: 1, rate: 0.65),
  regular(seats: 15, rate: 1.7),
  comfort(seats: 15, rate: 2.3);

  const RideKind({required this.seats, required this.rate});

  final int seats;

  /// Multiplies the base price of the way.
  final double rate;
}

enum PayWith { cash, wallet, card }

enum RideStatus {
  scheduled,
  searching,
  onTheWay,
  arrived,
  riding,
  completed,
  canceled;

  bool get isOver => this == completed || this == canceled;

  /// Happening now, so no other ride can start.
  bool get isLive => !isOver && this != scheduled;

  /// The passenger can still change their mind.
  bool get canCancel => !isOver && this != riding;
}

class Driver {
  const Driver({
    required this.name,
    required this.rating,
    required this.vehicle,
    required this.plate,
  });

  final String name;
  final double rating;
  final String vehicle;
  final String plate;
}

/// Ready answers the demo driver gives. The screen translates them.
enum DriverReply { ok, twoMinutes, here }

class ChatMessage {
  const ChatMessage.mine(String this.text) : reply = null;
  const ChatMessage.driver(DriverReply this.reply) : text = null;

  final String? text;
  final DriverReply? reply;

  bool get isMine => text != null;
}

/// The way between two places and its price for every kind of ride.
class RidePlan {
  const RidePlan({required this.path, required this.km, required this.minutes});

  final List<LatLng> path;
  final double km;
  final int minutes;

  static const _start = 100;
  static const _perKm = 35;

  /// In dinars, rounded to the nearest ten.
  int priceOf(RideKind kind) =>
      ((_start + _perKm * km) * kind.rate / 10).round() * 10;
}

/// What the passenger asks for.
class RideRequest {
  const RideRequest({
    required this.from,
    required this.to,
    required this.kind,
    required this.payWith,
    this.via,
    this.promoCode,
    this.leaveAt,
  });

  final Stop from;
  final Stop? via;
  final Stop to;
  final RideKind kind;
  final PayWith payWith;
  final String? promoCode;

  /// Null means now.
  final DateTime? leaveAt;
}

class Ride {
  const Ride({
    required this.id,
    required this.request,
    required this.plan,
    required this.discount,
    required this.pin,
    required this.status,
    required this.createdAt,
    required this.phaseStarted,
    this.phaseLength = Duration.zero,
    this.driver,
    this.approach = const [],
    this.messages = const [],
    this.stars,
    this.tip = 0,
  });

  final String id;
  final RideRequest request;
  final RidePlan plan;
  final int discount;

  /// Told to the driver, so nobody gets into the wrong van.
  final String pin;
  final RideStatus status;
  final DateTime createdAt;

  /// The current step, to move the van on the map.
  final DateTime phaseStarted;
  final Duration phaseLength;

  final Driver? driver;

  /// The driver's way to the pickup.
  final List<LatLng> approach;
  final List<ChatMessage> messages;
  final int? stars;
  final int tip;

  int get price => plan.priceOf(request.kind) - discount;
  int get total => price + tip;
  DateTime get leavesAt => request.leaveAt ?? createdAt;

  Ride copyWith({
    RideStatus? status,
    DateTime? phaseStarted,
    Duration? phaseLength,
    Driver? driver,
    List<LatLng>? approach,
    List<ChatMessage>? messages,
    int? stars,
    int? tip,
  }) => Ride(
    id: id,
    request: request,
    plan: plan,
    discount: discount,
    pin: pin,
    createdAt: createdAt,
    status: status ?? this.status,
    phaseStarted: phaseStarted ?? this.phaseStarted,
    phaseLength: phaseLength ?? this.phaseLength,
    driver: driver ?? this.driver,
    approach: approach ?? this.approach,
    messages: messages ?? this.messages,
    stars: stars ?? this.stars,
    tip: tip ?? this.tip,
  );
}

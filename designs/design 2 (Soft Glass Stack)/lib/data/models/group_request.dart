import 'stop.dart';

class GroupOffer {
  const GroupOffer({
    required this.id,
    required this.operatorName,
    required this.vehicle,
    required this.capacity,
    required this.price,
    required this.rating,
  });

  final String id;
  final String operatorName;
  final String vehicle;
  final int capacity;

  /// For the whole group, in dinars.
  final int price;
  final double rating;
}

/// A trip that does not exist yet: operators answer with a price.
class GroupRequest {
  const GroupRequest({
    required this.id,
    required this.from,
    required this.to,
    required this.departure,
    required this.passengers,
    this.offers = const [],
    this.acceptedId,
    this.isCanceled = false,
  });

  final String id;
  final Stop from;
  final Stop to;
  final DateTime departure;
  final int passengers;
  final List<GroupOffer> offers;
  final String? acceptedId;
  final bool isCanceled;

  GroupOffer? get accepted {
    for (final offer in offers) {
      if (offer.id == acceptedId) return offer;
    }
    return null;
  }

  /// Group trips can be canceled for free until 48 hours before.
  DateTime get cancelUntil => departure.subtract(const Duration(hours: 48));

  bool canCancel(DateTime now) => !isCanceled && now.isBefore(cancelUntil);

  GroupRequest copyWith({
    List<GroupOffer>? offers,
    String? acceptedId,
    bool? isCanceled,
  }) => GroupRequest(
    id: id,
    from: from,
    to: to,
    departure: departure,
    passengers: passengers,
    offers: offers ?? this.offers,
    acceptedId: acceptedId ?? this.acceptedId,
    isCanceled: isCanceled ?? this.isCanceled,
  );
}

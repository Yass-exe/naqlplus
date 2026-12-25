import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/driver_work.dart';
import '../models/group_request.dart';
import '../models/notice.dart';
import '../models/ride.dart';
import '../models/stop.dart';
import 'driving.dart';
import 'groups.dart';
import 'rides.dart';
import 'session.dart';
import 'sources.dart';

final noticesProvider = NotifierProvider<NoticesNotifier, List<Notice>>(
  NoticesNotifier.new,
);

final unreadProvider = Provider<int>(
  (ref) => ref.watch(noticesProvider).where((notice) => !notice.isRead).length,
);

/// The inbox, latest first. It compares each new list of rides and offers
/// with the one before, and writes down what changed.
class NoticesNotifier extends Notifier<List<Notice>> {
  @override
  List<Notice> build() {
    ref.watch(usernameProvider);
    ref.listen(ridesProvider, (old, now) => _rides(old?.value, now.value));
    ref.listen(groupsProvider, (old, now) => _groups(old?.value, now.value));
    ref.listen(driverWorkProvider, (old, now) {
      if (old?.value?.approval == DriverApproval.pending &&
          now.value?.approval == DriverApproval.approved) {
        add(NoticeKind.driverApproved, path: '/drive');
      }
    });
    return const [];
  }

  void add(
    NoticeKind kind, {
    required String path,
    Stop? place,
    String detail = '',
  }) => state = [
    Notice(
      kind: kind,
      at: ref.read(clockProvider)(),
      path: path,
      place: place,
      detail: detail,
    ),
    ...state,
  ];

  void readAll() => state = [for (final notice in state) notice.read()];

  void _rides(List<Ride>? old, List<Ride>? now) {
    if (old == null || now == null) return;
    final before = {for (final ride in old) ride.id: ride.status};
    for (final ride in now) {
      if (!before.containsKey(ride.id) || before[ride.id] == ride.status) {
        continue;
      }
      final kind = switch (ride.status) {
        RideStatus.onTheWay => NoticeKind.driverFound,
        RideStatus.arrived => NoticeKind.driverArrived,
        RideStatus.completed => NoticeKind.rideDone,
        RideStatus.canceled => NoticeKind.rideCanceled,
        _ => null,
      };
      if (kind == null) continue;
      add(
        kind,
        path: '/rides/${ride.id}',
        place: ride.request.to,
        detail: ride.driver?.name ?? '',
      );
    }
  }

  void _groups(List<GroupRequest>? old, List<GroupRequest>? now) {
    if (old == null || now == null) return;
    final before = {for (final request in old) request.id: request};
    for (final request in now) {
      final last = before[request.id];
      if (last == null) continue;
      if (request.offers.length > last.offers.length) {
        add(
          NoticeKind.groupOffer,
          path: '/groups/${request.id}',
          place: request.to,
          detail: request.offers.last.operatorName,
        );
      }
      if (last.accepted == null && request.accepted != null) {
        add(
          NoticeKind.groupAccepted,
          path: '/groups/${request.id}',
          place: request.to,
          detail: request.accepted!.operatorName,
        );
      }
    }
  }
}

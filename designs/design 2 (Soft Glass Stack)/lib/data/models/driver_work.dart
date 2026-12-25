import 'package:latlong2/latlong.dart';

import 'stop.dart';

enum DriverApproval { none, pending, approved }

enum JobStep { offered, toPickup, waiting, riding }

/// One ride, seen from the driver's seat.
class DriverJob {
  const DriverJob({
    required this.passengerName,
    required this.passengerRating,
    required this.from,
    required this.to,
    required this.path,
    required this.km,
    required this.price,
    required this.pin,
    this.step = JobStep.offered,
  });

  final String passengerName;
  final double passengerRating;
  final Stop from;
  final Stop to;
  final List<LatLng> path;
  final double km;
  final int price;

  /// The passenger says it out loud. Shown on screen only in the demo.
  final String pin;
  final JobStep step;

  static const _commission = 0.15;

  /// What the driver keeps.
  int get earning => (price * (1 - _commission)).round();

  DriverJob at(JobStep step) => DriverJob(
    passengerName: passengerName,
    passengerRating: passengerRating,
    from: from,
    to: to,
    path: path,
    km: km,
    price: price,
    pin: pin,
    step: step,
  );
}

class DriverWork {
  const DriverWork({
    this.approval = DriverApproval.none,
    this.vehicle = '',
    this.plate = '',
    this.isOnline = false,
    this.job,
    this.done = const [],
  });

  final DriverApproval approval;
  final String vehicle;
  final String plate;
  final bool isOnline;
  final DriverJob? job;

  /// Finished today, latest first.
  final List<DriverJob> done;

  int get earned => done.fold(0, (sum, job) => sum + job.earning);

  DriverWork copyWith({
    DriverApproval? approval,
    String? vehicle,
    String? plate,
    bool? isOnline,
    DriverJob? Function()? job,
    List<DriverJob>? done,
  }) => DriverWork(
    approval: approval ?? this.approval,
    vehicle: vehicle ?? this.vehicle,
    plate: plate ?? this.plate,
    isOnline: isOnline ?? this.isOnline,
    job: job == null ? this.job : job(),
    done: done ?? this.done,
  );
}

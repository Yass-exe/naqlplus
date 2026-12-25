import 'stop.dart';

enum NoticeKind {
  driverFound,
  driverArrived,
  rideDone,
  rideCanceled,
  busBooked,
  busCanceled,
  groupOffer,
  groupAccepted,
  driverApproved,
  helpSent,
}

/// One line of the inbox. The screen writes the words, in the right language.
class Notice {
  const Notice({
    required this.kind,
    required this.at,
    required this.path,
    this.place,
    this.detail = '',
    this.isRead = false,
  });

  final NoticeKind kind;
  final DateTime at;

  /// The page it opens.
  final String path;
  final Stop? place;

  /// A name or a code that needs no translation.
  final String detail;
  final bool isRead;

  Notice read() => Notice(
    kind: kind,
    at: at,
    path: path,
    place: place,
    detail: detail,
    isRead: true,
  );
}

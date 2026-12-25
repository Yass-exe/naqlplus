import 'package:latlong2/latlong.dart';

const _distance = Distance();

double kmBetween(LatLng a, LatLng b) =>
    _distance.as(LengthUnit.Meter, a, b) / 1000;

double pathKm(List<LatLng> path) {
  var km = 0.0;
  for (var i = 1; i < path.length; i++) {
    km += kmBetween(path[i - 1], path[i]);
  }
  return km;
}

/// The point after [share] of the way: 0 is the start, 1 the end.
LatLng pointAlong(List<LatLng> path, double share) {
  var left = pathKm(path) * share.clamp(0, 1);
  for (var i = 1; i < path.length; i++) {
    final (a, b) = (path[i - 1], path[i]);
    final km = kmBetween(a, b);
    if (km > 0 && left <= km) {
      final part = left / km;
      return LatLng(
        a.latitude + (b.latitude - a.latitude) * part,
        a.longitude + (b.longitude - a.longitude) * part,
      );
    }
    left -= km;
  }
  return path.last;
}

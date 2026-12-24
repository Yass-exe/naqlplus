import 'package:material_ui/material_ui.dart';

import '../../data/models/trip.dart';
import '../formatting.dart';
import 'route_map.dart';

/// The route seen through a rounded window.
class WindowMap extends StatelessWidget {
  WindowMap({
    required Trip trip,
    required this.height,
    this.progress,
    super.key,
  }) : trips = [trip],
       label = null;

  /// Every route of several trips in one window.
  const WindowMap.travels({
    required this.trips,
    required String this.label,
    required this.height,
    super.key,
  }) : progress = null;

  final List<Trip> trips;
  final String? label;
  final double height;

  /// See [RouteMap.progress].
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height * 0.42);
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          width: 6,
        ),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: SizedBox(
          height: height,
          child: IgnorePointer(
            child: RouteMap(
              trips: trips,
              label:
                  label ??
                  context.l10n.routeMap(
                    context.stopName(trips.first.from),
                    context.stopName(trips.first.to),
                  ),
              creditCentred: true,
              progress: progress,
              padding: EdgeInsets.symmetric(
                horizontal: height * 0.38,
                vertical: 40,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

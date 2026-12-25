import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/stop.dart';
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
  }) : paths = [trip.path],
       ends = (trip.from, trip.to),
       label = null,
       vehicle = trip.kind == TravelKind.communityBus
           ? LucideIcons.bus
           : LucideIcons.van;

  /// Any routes, such as every trip taken or the way of a van.
  const WindowMap.paths({
    required this.paths,
    required String this.label,
    required this.height,
    this.progress,
    this.vehicle = LucideIcons.van,
    super.key,
  }) : ends = null;

  final List<List<LatLng>> paths;
  final (Stop, Stop)? ends;
  final String? label;
  final IconData vehicle;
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
              paths: paths,
              vehicle: vehicle,
              label: switch (ends) {
                (final from, final to) => context.l10n.routeMap(
                  context.stopName(from),
                  context.stopName(to),
                ),
                null => label!,
              },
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

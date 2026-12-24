import 'package:material_ui/material_ui.dart';

import '../../data/models/trip.dart';
import 'route_map.dart';

/// The route seen through a rounded window.
class WindowMap extends StatelessWidget {
  const WindowMap({
    required this.trip,
    required this.height,
    this.progress,
    super.key,
  });

  final Trip trip;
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
              trip: trip,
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

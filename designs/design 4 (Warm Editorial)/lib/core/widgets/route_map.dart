import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/trip.dart';
import '../../data/providers.dart';
import '../formatting.dart';

/// A quiet map: faded streets, one line, two stops. Without internet, the
/// line stays visible on a plain background.
class RouteMap extends ConsumerWidget {
  const RouteMap({
    required this.trip,
    this.padding = const EdgeInsets.all(48),
    this.creditAtTop = false,
    super.key,
  });

  final Trip trip;

  /// Space kept free around the route.
  final EdgeInsets padding;

  /// Moves the map credit to the top when a title covers the bottom.
  final bool creditAtTop;

  // Removes most colour from the tiles and tints them to match the theme.
  static const _lightTiles = ColorFilter.matrix([
    0.10, 0.31, 0.04, 0, 131, //
    0.10, 0.31, 0.04, 0, 121,
    0.10, 0.31, 0.04, 0, 104,
    0, 0, 0, 1, 0,
  ]);
  static const _darkTiles = ColorFilter.matrix([
    -0.09, -0.28, -0.03, 0, 134, //
    -0.09, -0.28, -0.03, 0, 150,
    -0.09, -0.28, -0.03, 0, 147,
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final showTiles = ref.watch(mapTilesEnabledProvider);
    return Semantics(
      label: context.l10n.routeMap(trip.from.name, trip.to.name),
      image: true,
      child: FlutterMap(
        options: MapOptions(
          backgroundColor: colors.surfaceContainer,
          initialCameraFit: CameraFit.coordinates(
            coordinates: trip.path,
            padding: padding,
          ),
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.none,
          ),
        ),
        children: [
          if (showTiles)
            ColorFiltered(
              colorFilter: isLight ? _lightTiles : _darkTiles,
              child: TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'dz.naqlplus.app',
              ),
            ),
          PolylineLayer(
            polylines: [
              Polyline(
                points: trip.path,
                strokeWidth: 5,
                color: colors.primary,
                borderStrokeWidth: 3,
                borderColor: colors.surfaceContainerLowest,
              ),
            ],
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: trip.from.position,
                width: 20,
                height: 20,
                child: _StopDot(fill: colors.surfaceContainerLowest),
              ),
              Marker(
                point: trip.to.position,
                width: 20,
                height: 20,
                child: _StopDot(fill: colors.primary),
              ),
            ],
          ),
          if (showTiles)
            Align(
              alignment: creditAtTop
                  ? AlignmentDirectional.topEnd
                  : AlignmentDirectional.bottomEnd,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  8,
                  creditAtTop ? MediaQuery.paddingOf(context).top + 24 : 4,
                  8,
                  4,
                ),
                child: Text(
                  '© OpenStreetMap contributors',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StopDot extends StatelessWidget {
  const _StopDot({required this.fill});

  final Color fill;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: fill,
      shape: BoxShape.circle,
      border: Border.all(
        color: Theme.of(context).colorScheme.primary,
        width: 4,
      ),
    ),
  );
}

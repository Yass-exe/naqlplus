import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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
    this.creditCentred = false,
    this.progress,
    super.key,
  });

  final Trip trip;

  /// Space kept free around the route.
  final EdgeInsets padding;

  /// Keeps the map credit clear of rounded corners.
  final bool creditCentred;

  /// Draws a bus on the line: 0 is the departure, 1 the destination.
  final double? progress;

  LatLng _busPosition(double progress) {
    final place = progress.clamp(0, 1) * (trip.path.length - 1);
    final index = place.floor().clamp(0, trip.path.length - 2);
    final (a, b) = (trip.path[index], trip.path[index + 1]);
    final part = place - index;
    return LatLng(
      a.latitude + (b.latitude - a.latitude) * part,
      a.longitude + (b.longitude - a.longitude) * part,
    );
  }

  // Removes most colour from the tiles and tints them to match the theme.
  static const _lightTiles = ColorFilter.matrix([
    0.10, 0.31, 0.04, 0, 118, //
    0.10, 0.31, 0.04, 0, 128,
    0.10, 0.31, 0.04, 0, 136,
    0, 0, 0, 1, 0,
  ]);
  static const _darkTiles = ColorFilter.matrix([
    -0.09, -0.28, -0.03, 0, 118, //
    -0.09, -0.28, -0.03, 0, 144,
    -0.09, -0.28, -0.03, 0, 162,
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
              if (progress case final progress?)
                Marker(
                  point: _busPosition(progress),
                  width: 40,
                  height: 40,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.tertiaryContainer,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.surfaceContainerLowest,
                        width: 3,
                      ),
                    ),
                    child: Icon(
                      LucideIcons.bus,
                      size: 20,
                      color: colors.onTertiaryContainer,
                    ),
                  ),
                ),
            ],
          ),
          if (showTiles)
            Align(
              alignment: creditCentred
                  ? Alignment.bottomCenter
                  : AlignmentDirectional.bottomEnd,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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

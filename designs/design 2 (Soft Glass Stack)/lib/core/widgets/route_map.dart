import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/providers.dart';
import '../geo.dart';

/// A quiet map: faded streets, and one line between two stops, or several
/// routes. Without internet, the lines stay visible on a plain background.
class RouteMap extends StatelessWidget {
  const RouteMap({
    required this.paths,
    required this.label,
    this.padding = const EdgeInsets.all(48),
    this.creditCentred = false,
    this.progress,
    this.vehicle = LucideIcons.bus,
    super.key,
  });

  /// Can be empty: the map then shows the region.
  final List<List<LatLng>> paths;

  /// Read aloud by screen readers.
  final String label;

  /// Space kept free around the route.
  final EdgeInsets padding;

  /// Keeps the map credit clear of rounded corners.
  final bool creditCentred;

  /// Draws a vehicle on the line: 0 is the departure, 1 the destination.
  final double? progress;
  final IconData vehicle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      image: true,
      child: FlutterMap(
        options: MapOptions(
          backgroundColor: colors.surfaceContainer,
          initialCenter: const LatLng(36.62, 3.2),
          initialZoom: 8,
          initialCameraFit: paths.isEmpty
              ? null
              : CameraFit.coordinates(
                  coordinates: [for (final path in paths) ...path],
                  padding: padding,
                ),
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.none,
          ),
        ),
        children: [
          const MapTiles(),
          PolylineLayer(
            polylines: [
              for (final path in paths)
                Polyline(
                  points: path,
                  strokeWidth: 5,
                  color: colors.primary,
                  borderStrokeWidth: 3,
                  borderColor: colors.surfaceContainerLowest,
                ),
            ],
          ),
          MarkerLayer(
            markers: [
              for (final path in paths) ...[
                Marker(
                  point: path.first,
                  width: 20,
                  height: 20,
                  // Only one route has a clear start and end.
                  child: _StopDot(
                    fill: paths.length == 1
                        ? colors.surfaceContainerLowest
                        : colors.primary,
                  ),
                ),
                Marker(
                  point: path.last,
                  width: 20,
                  height: 20,
                  child: _StopDot(fill: colors.primary),
                ),
              ],
              if (progress case final progress?)
                Marker(
                  point: pointAlong(paths.first, progress),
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
                      vehicle,
                      size: 20,
                      color: colors.onTertiaryContainer,
                    ),
                  ),
                ),
            ],
          ),
          MapCredit(centred: creditCentred),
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

/// Streets with most of their colour removed, tinted to match the theme.
class MapTiles extends ConsumerWidget {
  const MapTiles({super.key});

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
    if (!ref.watch(mapTilesEnabledProvider)) return const SizedBox.shrink();
    return ColorFiltered(
      colorFilter: Theme.of(context).brightness == Brightness.light
          ? _lightTiles
          : _darkTiles,
      child: TileLayer(
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        userAgentPackageName: 'dz.naqlplus.app',
      ),
    );
  }
}

/// The credit OpenStreetMap asks for on every map.
class MapCredit extends ConsumerWidget {
  const MapCredit({this.centred = false, super.key});

  final bool centred;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(mapTilesEnabledProvider)) return const SizedBox.shrink();
    return Align(
      alignment: centred
          ? Alignment.bottomCenter
          : AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          '© OpenStreetMap contributors',
          textDirection: TextDirection.ltr,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}

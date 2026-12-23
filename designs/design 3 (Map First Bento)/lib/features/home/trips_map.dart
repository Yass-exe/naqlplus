import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/route_map.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

/// Every route at once. The chosen trip is drawn in colour, and the camera
/// travels to it.
class TripsMap extends ConsumerStatefulWidget {
  const TripsMap({
    required this.trips,
    required this.selected,
    required this.padding,
    super.key,
  });

  final List<Trip> trips;
  final Trip? selected;

  /// Screen space covered by panels, where the route must not hide.
  final EdgeInsets padding;

  @override
  ConsumerState<TripsMap> createState() => _TripsMapState();
}

class _TripsMapState extends ConsumerState<TripsMap>
    with SingleTickerProviderStateMixin {
  final _map = MapController();
  late final _travel = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..addListener(_move);
  var _ready = false;
  MapCamera? _start;
  MapCamera? _end;

  @override
  void dispose() {
    _travel.dispose();
    _map.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(TripsMap old) {
    super.didUpdateWidget(old);
    if (old.selected?.id != widget.selected?.id ||
        old.padding != widget.padding) {
      _showSelected();
    }
  }

  /// Waits for the frame to finish, because the map only knows its real size
  /// after layout.
  void _showSelected() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted) _travelToSelected();
  });

  void _travelToSelected() {
    final trip = widget.selected;
    if (!_ready || trip == null) return;
    _start = _map.camera;
    _end = CameraFit.coordinates(
      coordinates: trip.path,
      padding: widget.padding,
    ).fit(_map.camera);
    if (MediaQuery.disableAnimationsOf(context)) {
      _travel.value = 1;
      _move();
    } else {
      _travel.forward(from: 0);
    }
  }

  void _move() {
    final (start, end) = (_start, _end);
    if (start == null || end == null) return;
    final t = Curves.easeInOut.transform(_travel.value);
    double between(double a, double b) => a + (b - a) * t;
    _map.move(
      LatLng(
        between(start.center.latitude, end.center.latitude),
        between(start.center.longitude, end.center.longitude),
      ),
      between(start.zoom, end.zoom),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final selected = widget.selected;
    return FlutterMap(
      mapController: _map,
      options: MapOptions(
        backgroundColor: colors.surfaceContainer,
        initialCenter: const LatLng(36.5, 3.2),
        initialZoom: 9,
        minZoom: 6,
        maxZoom: 16,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onMapReady: () {
          _ready = true;
          _showSelected();
        },
      ),
      children: [
        if (ref.watch(mapTilesEnabledProvider))
          ColorFiltered(
            colorFilter: isLight ? RouteMap.lightTiles : RouteMap.darkTiles,
            child: TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'dz.naqlplus.app',
            ),
          ),
        PolylineLayer(
          polylines: [
            for (final trip in widget.trips)
              if (trip.from.id != selected?.from.id)
                Polyline(
                  points: trip.path,
                  strokeWidth: 4,
                  color: colors.onSurfaceVariant.withValues(alpha: 0.45),
                ),
            if (selected != null)
              Polyline(
                points: selected.path,
                strokeWidth: 6,
                color: colors.primary,
                borderStrokeWidth: 3,
                borderColor: colors.surfaceContainerLowest,
              ),
          ],
        ),
        if (selected != null)
          MarkerLayer(
            markers: [
              Marker(
                point: selected.from.position,
                width: 22,
                height: 22,
                child: StopDot(fill: colors.surfaceContainerLowest),
              ),
              Marker(
                point: selected.to.position,
                width: 22,
                height: 22,
                child: StopDot(fill: colors.primary),
              ),
            ],
          ),
      ],
    );
  }
}

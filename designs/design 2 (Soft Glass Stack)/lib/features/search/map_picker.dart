import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/route_map.dart';
import '../../data/providers.dart';

/// The pin stays in the middle and the map moves under it.
class MapPicker extends ConsumerStatefulWidget {
  const MapPicker({super.key});

  @override
  ConsumerState<MapPicker> createState() => _MapPickerState();
}

class _MapPickerState extends ConsumerState<MapPicker> {
  static const _algiers = LatLng(36.7500, 3.0600);
  final _map = MapController();
  var _centre = _algiers;

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  void _zoom(double by) =>
      _map.move(_map.camera.center, (_map.camera.zoom + by).clamp(9, 17));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final place = ref.watch(rideRepositoryProvider).pinAt(_centre);
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _map,
            options: MapOptions(
              backgroundColor: colors.surfaceContainer,
              initialCenter: _algiers,
              initialZoom: 12.5,
              minZoom: 9,
              maxZoom: 17,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
              onPositionChanged: (camera, _) =>
                  setState(() => _centre = camera.center),
            ),
            children: const [MapTiles()],
          ),
          IgnorePointer(
            child: Center(
              // The tip of the pin marks the point, not its middle.
              child: Padding(
                padding: const EdgeInsets.only(bottom: 44),
                child: Icon(Icons.location_on, size: 52, color: colors.primary),
              ),
            ),
          ),
          SafeArea(
            minimum: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                pageInset(context),
                8,
                pageInset(context),
                0,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Glass(
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          tooltip: MaterialLocalizations.of(context)
                              .backButtonTooltip,
                          icon: const BackButtonIcon(),
                        ),
                      ),
                      const Spacer(),
                      Glass(
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => _zoom(-1),
                              tooltip: l10n.zoomOut,
                              icon: const Icon(LucideIcons.minus),
                            ),
                            IconButton(
                              onPressed: () => _zoom(1),
                              tooltip: l10n.zoomIn,
                              icon: const Icon(LucideIcons.plus),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const MapCredit(centred: true),
                  GlassPanel(
                    child: Column(
                      children: [
                        Text(
                          context.stopName(place),
                          style: text.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.moveMap,
                          style: text.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(place),
                          child: Text(l10n.useThisPlace),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

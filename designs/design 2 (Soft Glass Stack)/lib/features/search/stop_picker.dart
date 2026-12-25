import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../data/models/saved_place.dart';
import '../../data/models/stop.dart';
import '../../data/providers.dart';
import '../places/place_label.dart';
import 'map_picker.dart';

/// Opens a glass sheet with the bus stops. Null when closed without choosing.
Future<Stop?> pickStop(BuildContext context, {required String title}) =>
    _open(context, title: title, isRide: false);

/// Opens the same sheet for rides: saved places first, any point of the map,
/// then the known places.
Future<Stop?> pickPlace(BuildContext context, {required String title}) =>
    _open(context, title: title, isRide: true);

Future<Stop?> _open(
  BuildContext context, {
  required String title,
  required bool isRide,
}) => showModalBottomSheet<Stop>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Colors.transparent,
  elevation: 0,
  // Always leaves some of the page visible, to tap and close.
  constraints: BoxConstraints(
    maxWidth: 560,
    maxHeight: MediaQuery.sizeOf(context).height * 0.85,
  ),
  builder: (context) => _StopPicker(title: title, isRide: isRide),
);

class _StopPicker extends ConsumerStatefulWidget {
  const _StopPicker({required this.title, required this.isRide});

  final String title;
  final bool isRide;

  @override
  ConsumerState<_StopPicker> createState() => _StopPickerState();
}

class _StopPickerState extends ConsumerState<_StopPicker> {
  var _filter = '';

  /// So "boumerdes" also finds "Boumerdès".
  static String _plain(String value) => value
      .toLowerCase()
      .replaceAll(RegExp('[èéêë]'), 'e')
      .replaceAll(RegExp('[àâä]'), 'a')
      .replaceAll(RegExp('[ïî]'), 'i');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final stops =
        (ref.watch(widget.isRide ? ridePlacesProvider : stopsProvider).value ??
                const <Stop>[])
            // Any language finds the stop, whichever one the app is in.
            .where(
              (stop) => stop.names.values.any(
                (name) => _plain(name).contains(_plain(_filter.trim())),
              ),
            )
            .toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        12,
        0,
        12,
        12 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Glass(
        radius: 36,
        fill: Theme.of(context).colorScheme.surfaceContainerLowest
            .withValues(alpha: 0.88),
        child: SafeArea(
          top: false,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 24),
            children: [
              Text(
                widget.title,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 8),
                child: TextField(
                  onChanged: (value) => setState(() => _filter = value),
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: l10n.findPlace,
                    prefixIcon: const Icon(LucideIcons.search, size: 20),
                  ),
                ),
              ),
              if (widget.isRide && _filter.isEmpty) ...[
                for (final place
                    in ref.watch(savedPlacesProvider).value ??
                        const <SavedPlace>[])
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                    leading: Icon(placeIcon(place.label), size: 20),
                    title: Text(
                      placeName(context, place),
                      style: text.titleMedium,
                    ),
                    subtitle: place.label == PlaceLabel.other
                        ? null
                        : Text(context.stopName(place.stop)),
                    onTap: () => Navigator.of(context).pop(place.stop),
                  ),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                  leading: const Icon(LucideIcons.map, size: 20),
                  title: Text(l10n.onMap, style: text.titleMedium),
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    final pin = await navigator.push<Stop>(
                      MaterialPageRoute(builder: (_) => const MapPicker()),
                    );
                    if (pin != null) navigator.pop(pin);
                  },
                ),
                const Divider(indent: 28, endIndent: 28),
              ],
              for (final stop in stops)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                  leading: const Icon(LucideIcons.mapPin, size: 20),
                  title: Text(context.stopName(stop), style: text.titleMedium),
                  onTap: () => Navigator.of(context).pop(stop),
                ),
              if (stops.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    l10n.noPlace,
                    style: text.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

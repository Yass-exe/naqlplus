import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/page_title.dart';
import '../../core/widgets/stop_field.dart';
import '../../data/providers.dart';

import '../../data/models/saved_place.dart';
import '../../data/models/stop.dart';
import '../search/stop_picker.dart';
import 'place_label.dart';

/// Home, work, and any other place worth keeping.
class PlacesScreen extends ConsumerWidget {
  const PlacesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final loaded = ref.watch(savedPlacesProvider);
    final places = loaded.value;

    Future<void> choose(PlaceLabel label, String title) async {
      final stop = await pickPlace(context, title: title);
      if (stop == null) return;
      await ref
          .read(savedPlacesProvider.notifier)
          .save(SavedPlace(label: label, stop: stop));
    }

    Stop? stopOf(PlaceLabel label) =>
        places?.where((place) => place.label == label).firstOrNull?.stop;

    Widget field(PlaceLabel label, String name) {
      final stop = stopOf(label);
      return _PlaceField(
        icon: placeIcon(label),
        label: name,
        value: stop == null ? l10n.notSet : context.stopName(stop),
        onTap: () => choose(label, name),
        onRemove: stop == null
            ? null
            : () => ref
                  .read(savedPlacesProvider.notifier)
                  .remove(SavedPlace(label: label, stop: stop)),
        removeName: name,
      );
    }

    return GlassPage(
      children: [
        PageTitle(l10n.savedPlaces, body: l10n.savedPlacesBody),
        const SizedBox(height: 20),
        GlassPanel(
          child: places == null
              ? loaded.hasError
                    ? LoadError(
                        onRetry: () => ref.invalidate(savedPlacesProvider),
                      )
                    : const Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    field(PlaceLabel.home, l10n.placeHome),
                    field(PlaceLabel.work, l10n.placeWork),
                    for (final place in places)
                      if (place.label == PlaceLabel.other)
                        _PlaceField(
                          icon: placeIcon(place.label),
                          label: l10n.placeOther,
                          value: context.stopName(place.stop),
                          removeName: context.stopName(place.stop),
                          onRemove: () => ref
                              .read(savedPlacesProvider.notifier)
                              .remove(place),
                          onTap: () {
                            ref.read(rideDraftProvider.notifier)
                              ..clear()
                              ..route(to: place.stop);
                            context.go('/ride');
                          },
                        ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () =>
                            choose(PlaceLabel.other, l10n.addPlace),
                        child: Text(l10n.addPlace),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _PlaceField extends StatelessWidget {
  const _PlaceField({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    required this.removeName,
    this.onRemove,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final String removeName;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: StopField(
      icon: icon,
      label: label,
      value: value,
      onTap: onTap,
      trailing: onRemove == null
          ? null
          : IconButton(
              onPressed: onRemove,
              tooltip: context.l10n.removePlace(removeName),
              icon: const Icon(LucideIcons.trash2, size: 18),
            ),
    ),
  );
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../data/models/stop.dart';
import '../../data/providers.dart';

/// Opens a glass sheet with every stop. Null when closed without choosing.
Future<Stop?> pickStop(BuildContext context, {required String title}) =>
    showModalBottomSheet<Stop>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      // Always leaves some of the page visible, to tap and close.
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      builder: (context) => _StopPicker(title: title),
    );

class _StopPicker extends ConsumerStatefulWidget {
  const _StopPicker({required this.title});

  final String title;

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
    final stops = (ref.watch(stopsProvider).value ?? const <Stop>[])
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

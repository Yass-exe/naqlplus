import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/pick_chip.dart';
import '../../core/widgets/stop_field.dart';
import '../../data/models/stop.dart';
import '../../data/providers.dart';
import '../search/stop_picker.dart';
import 'ride_words.dart';

/// From where, to where, through where, and when.
class RidePlanScreen extends ConsumerWidget {
  const RidePlanScreen({super.key});

  /// Rides can be reserved a week ahead.
  static const _daysAhead = 7;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final draft = ref.watch(rideDraftProvider);
    final notifier = ref.read(rideDraftProvider.notifier);
    final from = ref.watch(ridePickupProvider);
    final to = draft.to;

    Future<void> choose(String title, void Function(Stop place) use) async {
      final place = await pickPlace(context, title: title);
      if (place != null) use(place);
    }

    Future<void> chooseTime() async {
      final now = ref.read(clockProvider)();
      final day = await showDatePicker(
        context: context,
        initialDate: draft.leaveAt ?? now,
        firstDate: DateTime(now.year, now.month, now.day),
        lastDate: DateTime(now.year, now.month, now.day + _daysAhead),
      );
      if (day == null || !context.mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(
          draft.leaveAt ?? now.add(const Duration(hours: 1)),
        ),
      );
      if (time == null || !context.mounted) return;
      final moment = DateTime(
        day.year,
        day.month,
        day.day,
        time.hour,
        time.minute,
      );
      if (moment.isAfter(ref.read(clockProvider)())) {
        notifier.leaveAt(moment);
      } else {
        context.showMessage(l10n.tooSoon);
      }
    }

    void next() {
      final places = [from?.id, ?draft.via?.id, to?.id];
      if (places.toSet().length < places.length) {
        context.showMessage(l10n.samePlace);
      } else {
        context.go('/ride/prices');
      }
    }

    return GlassPage(
      viewShare: 0.14,
      children: [
        GlassPanel(
          child: Column(
            children: [
              Text(
                l10n.rideWhere,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              StopField(
                label: l10n.pickup,
                value: from == null ? '…' : context.stopName(from),
                icon: LucideIcons.circle,
                onTap: () =>
                    choose(l10n.pickup, (place) => notifier.route(from: place)),
              ),
              if (draft.via case final via?) ...[
                const SizedBox(height: 8),
                StopField(
                  label: l10n.extraStop,
                  value: context.stopName(via),
                  icon: LucideIcons.circleDot,
                  onTap: () => choose(
                    l10n.extraStop,
                    (place) => notifier.route(via: () => place),
                  ),
                  trailing: IconButton(
                    onPressed: () => notifier.route(via: () => null),
                    tooltip: l10n.removeStop,
                    icon: const Icon(LucideIcons.x, size: 20),
                  ),
                ),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: from == null || to == null
                        ? null
                        : () => notifier.swap(from),
                    tooltip: l10n.swapStops,
                    icon: const Icon(LucideIcons.arrowDownUp, size: 20),
                  ),
                  if (draft.via == null)
                    Flexible(
                      child: TextButton(
                        onPressed: () => choose(
                          l10n.extraStop,
                          (place) => notifier.route(via: () => place),
                        ),
                        child: Text(l10n.addStop),
                      ),
                    ),
                ],
              ),
              StopField(
                label: l10n.destination,
                value: to == null
                    ? l10n.chooseDestination
                    : context.stopName(to),
                icon: LucideIcons.mapPin,
                onTap: () => choose(
                  l10n.destination,
                  (place) => notifier.route(to: place),
                ),
              ),
              const SizedBox(height: 24),
              Text(l10n.when, style: text.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  PickChip(
                    label: l10n.leaveNow,
                    isSelected: draft.leaveAt == null,
                    onTap: () => notifier.leaveAt(null),
                  ),
                  PickChip(
                    label: draft.leaveAt == null
                        ? l10n.leaveLater
                        : context.formatMoment(draft.leaveAt!),
                    isSelected: draft.leaveAt != null,
                    onTap: chooseTime,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: from == null || to == null ? null : next,
                  child: Text(l10n.seePrices),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

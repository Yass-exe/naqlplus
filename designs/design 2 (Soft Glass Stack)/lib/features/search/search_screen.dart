import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/choice_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/pick_chip.dart';
import '../../core/widgets/stop_field.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';
import 'stop_picker.dart';

/// From where, to where, and which day.
class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => GlassPage(
    viewShare: 0.2,
    children: [
      GlassPanel(
        child: switch (ref.watch(searchProvider)) {
          AsyncValue(value: final search?) => _SearchForm(search),
          AsyncError() => LoadError(
            onRetry: () => ref.invalidate(stopsProvider),
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    ],
  );
}

class _SearchForm extends ConsumerWidget {
  const _SearchForm(this.search);

  final TripSearch search;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final notifier = ref.read(searchProvider.notifier);
    final prices = ref.watch(lowestPricesProvider).value;
    final now = ref.watch(clockProvider)();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final isOtherDay = search.day != today && search.day != tomorrow;

    Future<void> pickDay() async {
      final day = await showDatePicker(
        context: context,
        initialDate: search.day,
        firstDate: today,
        lastDate: DateTime(now.year, now.month, now.day + 60),
      );
      if (day != null) notifier.change(day: day);
    }

    return Column(
      children: [
        Text(
          l10n.whereTo,
          style: text.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 22),
        StopField(
          label: l10n.chooseFrom,
          value: context.stopName(search.from),
          icon: LucideIcons.circle,
          onTap: () async {
            final stop = await pickStop(context, title: l10n.chooseFrom);
            if (stop != null) notifier.change(from: stop);
          },
        ),
        IconButton(
          onPressed: notifier.swap,
          tooltip: l10n.swapStops,
          icon: const Icon(LucideIcons.arrowDownUp, size: 20),
        ),
        StopField(
          label: l10n.chooseTo,
          value: context.stopName(search.to),
          icon: LucideIcons.mapPin,
          onTap: () async {
            final stop = await pickStop(context, title: l10n.chooseTo);
            if (stop != null) notifier.change(to: stop);
          },
        ),
        const SizedBox(height: 26),
        Text(l10n.when, style: text.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            PickChip(
              label: l10n.today,
              isSelected: search.day == today,
              onTap: () => notifier.change(day: today),
            ),
            PickChip(
              label: l10n.tomorrow,
              isSelected: search.day == tomorrow,
              onTap: () => notifier.change(day: tomorrow),
            ),
            PickChip(
              label: isOtherDay ? context.formatDay(search.day) : l10n.otherDay,
              isSelected: isOtherDay,
              onTap: pickDay,
            ),
          ],
        ),
        const SizedBox(height: 26),
        Text(l10n.travelHow, style: text.titleMedium),
        const SizedBox(height: 10),
        for (final kind in TravelKind.values)
          if (travelWords(l10n, kind) case (final icon, final name, final body))
            ChoiceRow(
              icon: icon,
              title: name,
              body: body,
              price: switch (prices?[kind]) {
                final price? => l10n.priceFrom(price),
                null => null,
              },
              isSelected: kind == search.kind,
              onTap: () => notifier.change(kind: kind),
            ),
        const SizedBox(height: 26),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => context.go('/search/results'),
            child: Text(l10n.seeDepartures),
          ),
        ),
      ],
    );
  }
}

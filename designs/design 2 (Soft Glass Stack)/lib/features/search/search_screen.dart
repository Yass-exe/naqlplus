import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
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
        _StopField(
          label: l10n.chooseFrom,
          value: search.from.name,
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
        _StopField(
          label: l10n.chooseTo,
          value: search.to.name,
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
            _DayChip(
              label: l10n.today,
              isSelected: search.day == today,
              onTap: () => notifier.change(day: today),
            ),
            _DayChip(
              label: l10n.tomorrow,
              isSelected: search.day == tomorrow,
              onTap: () => notifier.change(day: tomorrow),
            ),
            _DayChip(
              label: isOtherDay ? context.formatDay(search.day) : l10n.otherDay,
              isSelected: isOtherDay,
              onTap: pickDay,
            ),
          ],
        ),
        const SizedBox(height: 26),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => context.go('/search/results'),
            child: Text(l10n.seeBuses),
          ),
        ),
      ],
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: isSelected ? colors.onPrimary : colors.onSurface,
      ),
      selected: isSelected,
      onSelected: (_) => onTap(),
    );
  }
}

class _StopField extends StatelessWidget {
  const _StopField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Material(
      color: colors.surfaceContainerLowest.withValues(alpha: 0.7),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: text.bodyMedium),
                    Text(value, style: text.titleLarge),
                  ],
                ),
              ),
              const Icon(LucideIcons.chevronDown, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

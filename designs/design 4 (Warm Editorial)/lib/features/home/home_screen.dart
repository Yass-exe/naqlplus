import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/column_row.dart';
import '../../core/widgets/cut_in_title.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

/// A travel magazine: a cover, a feature, a timetable and a closing story.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: ListView(
      padding: EdgeInsets.zero,
      children: const [
        _Cover(),
        SizedBox(height: 28),
        _RouteSearch(),
        SizedBox(height: 56),
        _NextTrip(),
        _Timetable(),
        SizedBox(height: 56),
        _GroupStory(),
      ],
    ),
  );
}

class _PhotoCredit extends StatelessWidget {
  const _PhotoCredit(this.place, this.author);

  final String place;
  final String author;

  @override
  Widget build(BuildContext context) => Text(
    context.l10n.photoCredit(place, author),
    style: Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
  );
}

class _Cover extends ConsumerWidget {
  const _Cover();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final name = ref.watch(passengerNameProvider);
    final greeting = switch (DateTime.now().hour) {
      >= 5 && < 12 => l10n.goodMorning(name),
      >= 12 && < 18 => l10n.goodAfternoon(name),
      _ => l10n.goodEvening(name),
    };
    return Stack(
      children: [
        CutInTitle(
          height: MediaQuery.sizeOf(context).height * 0.42,
          picture: Image.asset(
            'assets/images/djurdjura.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(-0.4, 0),
            semanticLabel: 'Djurdjura',
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 6),
              Text(l10n.whereTo, style: theme.textTheme.displaySmall),
              const SizedBox(height: 10),
              const _PhotoCredit('Djurdjura', 'Farid Ait Chaalal'),
            ],
          ),
        ),
        PositionedDirectional(
          end: 16,
          top: MediaQuery.paddingOf(context).top + 8,
          child: Material(
            color: theme.colorScheme.surface,
            shape: const CircleBorder(),
            child: const ThemeSwitchButton(),
          ),
        ),
      ],
    );
  }
}

class _RouteSearch extends StatefulWidget {
  const _RouteSearch();

  @override
  State<_RouteSearch> createState() => _RouteSearchState();
}

class _RouteSearchState extends State<_RouteSearch> {
  var _from = 'Boumerdès';
  var _to = 'Algiers';

  void _swap() => setState(() {
    final previousFrom = _from;
    _from = _to;
    _to = previousFrom;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Widget line(String label, String place) => Column(
      children: [
        ColumnRow(
          label: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              label,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          child: Text(place, style: theme.textTheme.headlineMedium),
        ),
        const SizedBox(height: 10),
      ],
    );
    return Column(
      children: [
        line(l10n.from, _from),
        line(l10n.to, _to),
        const SizedBox(height: 8),
        ColumnRow(
          child: Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: context.showNotReady,
                  child: Text(l10n.findTrip),
                ),
              ),
              const SizedBox(width: 10),
              IconButton.filledTonal(
                onPressed: _swap,
                tooltip: l10n.swapStops,
                icon: const Icon(LucideIcons.arrowUpDown),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NextTrip extends ConsumerWidget {
  const _NextTrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(nextTripProvider);
    final trip = next.value;
    // No booking: the section disappears instead of showing an empty box.
    if (trip == null && !next.isLoading) return const SizedBox.shrink();
    if (trip == null) {
      return const Skeletonizer.zone(child: Bone(height: 380));
    }
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => context.go('/trips/${trip.id}'),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 210,
              child: IgnorePointer(
                child: RouteMap(
                  trip: trip,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 44,
                    vertical: 36,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            ColumnRow(
              label: Text(
                context.formatTime(trip.departure),
                style: theme.textTheme.titleLarge,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.yourNextTrip,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${trip.from.name} – ${trip.to.name}',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        LucideIcons.circleCheck,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          context.l10n.seatBooked,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Timetable extends ConsumerWidget {
  const _Timetable();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: ColumnRow.margin),
        child: Text(
          context.l10n.leavingTomorrow,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      const SizedBox(height: 12),
      switch (ref.watch(tomorrowTripsProvider)) {
        AsyncData(:final value) => Column(
          children: [
            for (final (index, trip) in value.indexed) ...[
              if (index > 0) const ColumnRow(child: Divider(height: 1)),
              _TimetableRow(trip),
            ],
          ],
        ),
        AsyncError() => ColumnRow(
          child: LoadError(
            onRetry: () => ref.invalidate(tomorrowTripsProvider),
          ),
        ),
        _ => const ColumnRow(
          child: Skeletonizer.zone(child: Bone(height: 280)),
        ),
      },
    ],
  );
}

class _TimetableRow extends StatelessWidget {
  const _TimetableRow(this.trip);

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: () => context.go('/trips/${trip.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: ColumnRow(
          label: Text(
            context.formatTime(trip.departure),
            style: text.titleLarge,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${trip.from.name} – ${trip.to.name}',
                style: text.titleMedium,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    SeatsBadge(trip.seatsLeft),
                    Text(
                      context.l10n.price(trip.price),
                      style: text.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupStory extends StatelessWidget {
  const _GroupStory();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        CutInTitle(
          height: 300,
          cut: 50,
          picture: Image.asset(
            'assets/images/tipasa.jpg',
            fit: BoxFit.cover,
            semanticLabel: 'Tipasa',
          ),
          title: Text(l10n.groupTitle, style: text.displaySmall),
        ),
        const SizedBox(height: 16),
        ColumnRow(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.groupBody, style: text.bodyLarge),
              const SizedBox(height: 22),
              FilledButton(
                onPressed: context.showNotReady,
                child: Text(l10n.groupAction),
              ),
              const SizedBox(height: 22),
              const _PhotoCredit('Tipasa', 'Paebi'),
              SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom),
            ],
          ),
        ),
      ],
    );
  }
}

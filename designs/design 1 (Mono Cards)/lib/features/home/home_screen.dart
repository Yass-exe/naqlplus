import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/swipe_deck.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../data/providers.dart';
import '../trips/ticket_card.dart';

/// One ticket fills the screen. Everything else is two quiet lines below it.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Everything on the screen except the coupon, at normal text size.
  static const _otherHeight = 356.0;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.whereTo,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const ThemeSwitchButton(),
              ],
            ),
            const SizedBox(height: 8),
            _Tickets(
              couponHeight: (constraints.maxHeight - _otherHeight).clamp(
                0,
                560,
              ),
            ),
            const SizedBox(height: 8),
            const _RouteSearch(),
          ],
        ),
      ),
    ),
  );
}

class _Tickets extends ConsumerWidget {
  const _Tickets({required this.couponHeight});

  final double couponHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookedId = ref.watch(nextTripProvider).value?.id;
    return switch (ref.watch(stackTripsProvider)) {
      AsyncData(:final value) => SwipeDeck(
        count: value.length,
        itemBuilder: (context, index) => TicketCard(
          trip: value[index],
          couponHeight: couponHeight,
          isBooked: value[index].id == bookedId,
          onOpen: () => context.go('/trips/${value[index].id}'),
        ),
      ),
      AsyncError() => LoadError(
        onRetry: () => ref.invalidate(tomorrowTripsProvider),
      ),
      _ => Skeletonizer.zone(
        child: Bone(
          height: couponHeight + 180,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    };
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
    final quiet = TextButton.styleFrom(
      foregroundColor: theme.colorScheme.onSurface,
      padding: EdgeInsets.zero,
      minimumSize: const Size(48, 48),
    );
    return Column(
      children: [
        Divider(height: 1, color: theme.colorScheme.outlineVariant),
        Row(
          children: [
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 2,
                children: [
                  Text(_from, style: theme.textTheme.titleMedium),
                  IconButton(
                    onPressed: _swap,
                    tooltip: l10n.swapStops,
                    icon: const Icon(LucideIcons.arrowLeftRight, size: 18),
                  ),
                  Text(_to, style: theme.textTheme.titleMedium),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 130),
              child: TextButton(
                style: quiet,
                onPressed: context.showNotReady,
                child: Text(l10n.findTrip),
              ),
            ),
          ],
        ),
        Divider(height: 1, color: theme.colorScheme.outlineVariant),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            style: quiet.copyWith(alignment: AlignmentDirectional.centerStart),
            onPressed: context.showNotReady,
            child: Text(l10n.groupAction),
          ),
        ),
      ],
    );
  }
}

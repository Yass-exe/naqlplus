import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/overlap.dart';
import '../../core/widgets/photo_background.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';

/// A seat by the window: the view stays clear on top, and glass rises from
/// the bottom of the screen, close to the thumb.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              8,
              20,
              32 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Glass(child: ThemeSwitchButton()),
              ),
              // The view.
              SizedBox(height: height * 0.27),
              const _SearchPanel(),
              const SizedBox(height: 28),
              const _Wallet(),
              const SizedBox(height: 28),
              const _GroupPanel(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchPanel extends StatefulWidget {
  const _SearchPanel();

  @override
  State<_SearchPanel> createState() => _SearchPanelState();
}

class _SearchPanelState extends State<_SearchPanel> {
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
    final text = Theme.of(context).textTheme;
    return Glass(
      radius: 36,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        child: Column(
          children: [
            Text(
              l10n.whereTo,
              style: text.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              children: [
                Text(_from, style: text.titleMedium),
                IconButton(
                  onPressed: _swap,
                  tooltip: l10n.swapStops,
                  icon: const Icon(LucideIcons.arrowLeftRight, size: 20),
                ),
                Text(_to, style: text.titleMedium),
              ],
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: context.showNotReady,
              child: Text(l10n.findTrip),
            ),
          ],
        ),
      ),
    );
  }
}

class _Wallet extends ConsumerStatefulWidget {
  const _Wallet();

  @override
  ConsumerState<_Wallet> createState() => _WalletState();
}

class _WalletState extends ConsumerState<_Wallet> {
  static const _overlap = 32.0;
  var _open = 0;

  @override
  Widget build(BuildContext context) {
    final bookedId = ref.watch(nextTripProvider).value?.id;
    return switch (ref.watch(stackTripsProvider)) {
      AsyncData(:final value) => Column(
        children: [
          for (final (index, trip) in value.indexed)
            Overlap(
              by: index == value.length - 1 ? 0 : _overlap,
              child: _WalletCard(
                trip: trip,
                isBooked: trip.id == bookedId,
                isOpen: index == _open,
                bottomSpace: index == value.length - 1 ? 0 : _overlap,
                onTap: () => setState(() => _open = index),
              ),
            ),
        ],
      ),
      AsyncError() => Glass(
        radius: 36,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: LoadError(
            onRetry: () => ref.invalidate(tomorrowTripsProvider),
          ),
        ),
      ),
      _ => Skeletonizer.zone(
        child: Bone(height: 460, borderRadius: BorderRadius.circular(36)),
      ),
    };
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({
    required this.trip,
    required this.isBooked,
    required this.isOpen,
    required this.bottomSpace,
    required this.onTap,
  });

  final Trip trip;
  final bool isBooked;
  final bool isOpen;
  final double bottomSpace;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final still = MediaQuery.disableAnimationsOf(context);
    return Glass(
      radius: 36,
      // Stronger than other panels, because cards lie on top of each other.
      fill: Theme.of(context).colorScheme.surfaceContainerLowest
          .withValues(alpha: 0.78),
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomSpace),
        child: Column(
          children: [
            Semantics(
              expanded: isOpen,
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, isOpen ? 24 : 18, 24, 14),
                  child: SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        Text(
                          context.formatTime(trip.departure),
                          style: isOpen ? text.displaySmall : text.titleLarge,
                        ),
                        Text(
                          '${trip.from.name} – ${trip.to.name}',
                          style: text.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 280),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: isOpen
                  ? _OpenPart(trip: trip, isBooked: isBooked)
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _OpenPart extends StatelessWidget {
  const _OpenPart({required this.trip, required this.isBooked});

  final Trip trip;
  final bool isBooked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 6, 24, 26),
      child: Column(
        children: [
          WindowMap(trip: trip, height: 190),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 14,
            runSpacing: 8,
            children: [
              if (isBooked)
                Text(l10n.seatBooked, style: text.titleMedium)
              else
                SeatsBadge(trip.seatsLeft),
              Text(l10n.price(trip.price), style: text.titleMedium),
            ],
          ),
          const SizedBox(height: 4),
          Text(trip.operatorName, style: text.bodyLarge),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => context.go('/trips/${trip.id}'),
            child: Text(l10n.seeTrip),
          ),
        ],
      ),
    );
  }
}

class _GroupPanel extends StatelessWidget {
  const _GroupPanel();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Glass(
      radius: 36,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
        child: Column(
          children: [
            Text(l10n.groupTitle, style: text.headlineMedium),
            const SizedBox(height: 12),
            Text(
              l10n.groupBody,
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: context.showNotReady,
              child: Text(l10n.groupAction),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.photoCredit('Djurdjura', 'Farid Ait Chaalal'),
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

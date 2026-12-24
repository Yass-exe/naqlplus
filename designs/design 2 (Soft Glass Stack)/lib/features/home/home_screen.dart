import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/name_text.dart';
import '../../core/widgets/photo_background.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../core/widgets/trip_stack.dart';
import '../../data/models/booking.dart';
import '../../data/providers.dart';
import '../profile/profile_panel.dart';

/// A seat by the window: the view stays clear on top, and glass rises from
/// the bottom of the screen, close to the thumb. The profile icon floats over
/// everything, and a swipe to the right opens the profile.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffold = GlobalKey<ScaffoldState>();
  var _isScrolled = false;
  var _isProfileOpen = false;

  bool _onScroll(ScrollNotification notification) {
    final isScrolled = notification.metrics.pixels > 8;
    if (isScrolled != _isScrolled) setState(() => _isScrolled = isScrolled);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // Android's Back button closes the profile instead of leaving the app.
    return PopScope(
      canPop: !_isProfileOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _scaffold.currentState?.closeDrawer();
      },
      child: Scaffold(
        key: _scaffold,
        onDrawerChanged: (isOpen) => setState(() => _isProfileOpen = isOpen),
        drawer: const ProfilePanel(),
        drawerScrimColor: Colors.black26,
        // The swipe works from anywhere, not only from the edge, where Android
        // already uses it to go back.
        drawerEdgeDragWidth: size.width,
        body: PhotoBackground(
          child: SafeArea(
            bottom: false,
            child: Stack(
              children: [
                NotificationListener<ScrollNotification>(
                  onNotification: _onScroll,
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
                      SizedBox(height: size.height * 0.24),
                      const _SearchPanel(),
                      const SizedBox(height: 28),
                      const _Wallet(),
                      const SizedBox(height: 28),
                      const _HistoryPanel(),
                      const SizedBox(height: 28),
                      const _GroupPanel(),
                    ],
                  ),
                ),
                PositionedDirectional(
                  start: 20,
                  top: 8,
                  child: _ProfileIcon(isLifted: _isScrolled),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Stays in place while the page scrolls, and rises a little above it.
class _ProfileIcon extends StatelessWidget {
  const _ProfileIcon({required this.isLifted});

  final bool isLifted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    return AnimatedScale(
      scale: isLifted ? 1.08 : 1,
      duration: duration,
      child: AnimatedContainer(
        duration: duration,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            if (isLifted)
              const BoxShadow(
                color: Color(0x4D0B1A25),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
          ],
        ),
        child: Glass(
          fill: isLifted
              ? colors.surfaceContainerLowest.withValues(alpha: 0.95)
              : null,
          child: IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            tooltip: context.l10n.openProfile,
            icon: const Icon(LucideIcons.user),
          ),
        ),
      ),
    );
  }
}

class _SearchPanel extends ConsumerWidget {
  const _SearchPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final search = ref.watch(searchProvider).value;
    final hour = ref.watch(clockProvider)().hour;
    void open() => context.go('/search');
    return Glass(
      radius: 36,
      child: InkWell(
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
          child: Column(
            children: [
              NameText(switch (hour) {
                < 12 => l10n.goodMorning,
                < 18 => l10n.goodAfternoon,
                _ => l10n.goodEvening,
              }, name: ref.watch(sessionProvider)?.name ?? ''),
              const SizedBox(height: 10),
              Text(
                l10n.whereTo,
                style: text.bodyLarge,
                textAlign: TextAlign.center,
              ),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                children: [
                  Text(search?.from.name ?? '…', style: text.titleMedium),
                  IconButton(
                    onPressed: search == null
                        ? null
                        : ref.read(searchProvider.notifier).swap,
                    tooltip: l10n.swapStops,
                    icon: const Icon(LucideIcons.arrowLeftRight, size: 20),
                  ),
                  Text(search?.to.name ?? '…', style: text.titleMedium),
                ],
              ),
              const SizedBox(height: 14),
              FilledButton(onPressed: open, child: Text(l10n.findTrip)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Wallet extends ConsumerWidget {
  const _Wallet();

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(stackProvider)) {
        AsyncValue(value: final cards?) => TripStack(
          cards: cards,
          onSee: (card) => context.go(
            card.booking == null
                ? '/trips/${card.trip.id}'
                : '/bookings/${card.booking!.code}',
          ),
        ),
        AsyncError() => GlassPanel(
          child: LoadError(
            onRetry: () {
              ref.invalidate(bookingsProvider);
              ref.invalidate(tomorrowTripsProvider);
            },
          ),
        ),
        _ => Skeletonizer.zone(
          child: Bone(height: 460, borderRadius: BorderRadius.circular(36)),
        ),
      };
}

class _HistoryPanel extends ConsumerStatefulWidget {
  const _HistoryPanel();

  @override
  ConsumerState<_HistoryPanel> createState() => _HistoryPanelState();
}

class _HistoryPanelState extends ConsumerState<_HistoryPanel> {
  static const _short = 3;
  var _showAll = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final history = ref.watch(historyProvider).value ?? const <Booking>[];
    return Glass(
      radius: 36,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                l10n.history,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            if (history.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  l10n.historyEmpty,
                  style: text.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              )
            else
              for (final booking in _showAll ? history : history.take(_short))
                _HistoryRow(booking),
            if (history.length > _short)
              TextButton(
                onPressed: () => setState(() => _showAll = !_showAll),
                child: Text(_showAll ? l10n.showLess : l10n.showAll),
              ),
          ],
        ),
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow(this.booking);

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final isCanceled = booking.status == BookingStatus.canceled;
    return InkWell(
      onTap: () => context.go('/bookings/${booking.code}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Icon(
              isCanceled ? LucideIcons.circleX : LucideIcons.circleCheck,
              size: 22,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking.trip.routeName, style: text.titleMedium),
                  Text(
                    '${context.formatDay(booking.trip.departure)}, '
                    '${isCanceled ? l10n.canceled : l10n.price(booking.total)}',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, size: 20),
          ],
        ),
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
    return GlassPanel(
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
    );
  }
}

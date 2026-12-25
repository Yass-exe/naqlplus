import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/name_text.dart';
import '../../core/widgets/photo_background.dart';
import '../../core/widgets/pick_chip.dart';
import '../../core/widgets/stop_field.dart';
import '../../core/widgets/theme_switch_button.dart';
import '../../core/widgets/trip_stack.dart';
import '../../data/models/booking.dart';
import '../../data/models/ride.dart';
import '../../data/models/stop.dart';
import '../../data/providers.dart';
import '../history/history_screen.dart';
import '../menu/side_bar.dart';
import '../places/place_label.dart';
import '../rides/ride_words.dart';
import '../search/stop_picker.dart';

/// A seat by the window: the view stays clear on top, and glass rises from
/// the bottom of the screen, close to the thumb. The passenger's icon floats
/// over everything, and opens the side bar. So does a swipe.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffold = GlobalKey<ScaffoldState>();
  var _isScrolled = false;
  var _isMenuOpen = false;

  bool _onScroll(ScrollNotification notification) {
    final isScrolled = notification.metrics.pixels > 8;
    if (isScrolled != _isScrolled) setState(() => _isScrolled = isScrolled);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // A browser window has room for two columns.
    final isWide = size.width >= 960;
    final side = pageInset(context, width: isWide ? 1080 : 560);
    // Android's Back button closes the side bar instead of leaving the app.
    return PopScope(
      canPop: !_isMenuOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _scaffold.currentState?.closeDrawer();
      },
      child: Scaffold(
        key: _scaffold,
        onDrawerChanged: (isOpen) => setState(() => _isMenuOpen = isOpen),
        drawer: const SideBar(),
        drawerScrimColor: Colors.black38,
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
                      side,
                      8,
                      side,
                      32 + MediaQuery.paddingOf(context).bottom,
                    ),
                    children: [
                      const Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Glass(child: ThemeSwitchButton()),
                      ),
                      // The view.
                      SizedBox(height: size.height * 0.24),
                      if (isWide)
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _MainColumn()),
                            SizedBox(width: 28),
                            Expanded(child: _MoreColumn()),
                          ],
                        )
                      else ...const [
                        _MainColumn(),
                        SizedBox(height: 28),
                        _MoreColumn(),
                      ],
                    ],
                  ),
                ),
                PositionedDirectional(
                  start: side,
                  top: 8,
                  child: _MenuIcon(isLifted: _isScrolled),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MainColumn extends StatelessWidget {
  const _MainColumn();

  @override
  Widget build(BuildContext context) => const Column(
    children: [
      _LiveRideBanner(),
      _SearchPanel(),
      SizedBox(height: 28),
      _TripCards(),
    ],
  );
}

class _MoreColumn extends StatelessWidget {
  const _MoreColumn();

  @override
  Widget build(BuildContext context) => const Column(
    children: [_HistoryPanel(), SizedBox(height: 28), _GroupPanel()],
  );
}

/// The way back to a ride that is happening now.
class _LiveRideBanner extends ConsumerWidget {
  const _LiveRideBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(liveRideProvider);
    if (ride == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final name = ride.driver?.name ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Glass(
        radius: 30,
        child: InkWell(
          onTap: () => context.go('/rides/${ride.id}'),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            child: Row(
              children: [
                Icon(kindWords(l10n, ride.request.kind).$1),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(switch (ride.status) {
                    RideStatus.onTheWay => l10n.rideOnWay(name),
                    RideStatus.arrived => l10n.rideHere(name),
                    RideStatus.riding => l10n.rideGoing(
                      context.stopName(ride.request.to),
                    ),
                    _ => l10n.rideSearching,
                  }, style: text.titleMedium),
                ),
                const ForwardIcon(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Stays in place while the page scrolls, and rises a little above it.
class _MenuIcon extends ConsumerWidget {
  const _MenuIcon({required this.isLifted});

  final bool isLifted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadProvider);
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
            tooltip: context.l10n.openMenu,
            icon: Badge(
              // Else screen readers say only the number, not "Open menu".
              label: ExcludeSemantics(child: Text('$unread')),
              isLabelVisible: unread > 0,
              child: const Icon(LucideIcons.user),
            ),
          ),
        ),
      ),
    );
  }
}

/// A bus between cities, or a van right now.
class _SearchPanel extends ConsumerStatefulWidget {
  const _SearchPanel();

  @override
  ConsumerState<_SearchPanel> createState() => _SearchPanelState();
}

class _SearchPanelState extends ConsumerState<_SearchPanel> {
  var _isRide = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hour = ref.watch(clockProvider)().hour;
    return GlassPanel(
      child: Column(
        children: [
          NameText(switch (hour) {
            < 12 => l10n.goodMorning,
            < 18 => l10n.goodAfternoon,
            _ => l10n.goodEvening,
          }, name: ref.watch(sessionProvider)?.name ?? ''),
          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              PickChip(
                label: l10n.modeBus,
                isSelected: !_isRide,
                onTap: () => setState(() => _isRide = false),
              ),
              PickChip(
                label: l10n.modeRide,
                isSelected: _isRide,
                onTap: () => setState(() => _isRide = true),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_isRide) const _RideSearch() else const _BusSearch(),
        ],
      ),
    );
  }
}

class _RideSearch extends ConsumerWidget {
  const _RideSearch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final places = ref.watch(savedPlacesProvider).value ?? const [];

    void goTo(Stop to) {
      ref.read(rideDraftProvider.notifier)
        ..clear()
        ..route(to: to);
      context.go('/ride');
    }

    return Column(
      children: [
        StopField(
          label: l10n.destination,
          value: l10n.rideWhere,
          icon: LucideIcons.mapPin,
          onTap: () async {
            final to = await pickPlace(context, title: l10n.rideWhere);
            if (to != null && context.mounted) goTo(to);
          },
        ),
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            for (final place in places)
              ActionChip(
                avatar: Icon(placeIcon(place.label), size: 16),
                label: Text(placeName(context, place)),
                onPressed: () => goTo(place.stop),
              ),
          ],
        ),
      ],
    );
  }
}

class _BusSearch extends ConsumerWidget {
  const _BusSearch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final search = ref.watch(searchProvider).value;
    void open() => context.go('/search');
    return InkWell(
      onTap: open,
      borderRadius: BorderRadius.circular(24),
      child: Column(
        children: [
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
              Text(
                search == null ? '…' : context.stopName(search.from),
                style: text.titleMedium,
              ),
              IconButton(
                onPressed: search == null
                    ? null
                    : ref.read(searchProvider.notifier).swap,
                tooltip: l10n.swapStops,
                icon: const Icon(LucideIcons.arrowLeftRight, size: 20),
              ),
              Text(
                search == null ? '…' : context.stopName(search.to),
                style: text.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(onPressed: open, child: Text(l10n.findTrip)),
          ),
        ],
      ),
    );
  }
}

class _TripCards extends ConsumerWidget {
  const _TripCards();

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

class _HistoryPanel extends ConsumerWidget {
  const _HistoryPanel();

  static const _short = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              for (final booking in history.take(_short)) HistoryRow(booking),
            if (history.length > _short)
              TextButton(
                onPressed: () => context.go('/history'),
                child: Text(l10n.showAll),
              ),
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
            onPressed: () => context.go('/groups/new'),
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

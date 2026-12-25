import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/ride.dart';
import '../../data/providers.dart';
import 'chat_sheet.dart';
import 'receipt.dart';
import 'ride_words.dart';
import 'safety_sheet.dart';

/// One ride, from the search for a driver to the receipt. The page only shows
/// the ride: it goes on by itself, even when the page is closed.
class RideScreen extends ConsumerWidget {
  const RideScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => GlassPage(
    viewShare: 0.05,
    children: switch (ref.watch(rideProvider(id))) {
      AsyncValue(value: final ride?) when ride.status.isOver => [Receipt(ride)],
      AsyncValue(value: final ride?) => [_LiveRide(ride)],
      AsyncData() => [
        GlassPanel(
          child: Text(
            context.l10n.rideNotFound,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ],
      AsyncError() => [
        GlassPanel(
          child: LoadError(onRetry: () => ref.invalidate(ridesProvider)),
        ),
      ],
      _ => const [
        GlassPanel(child: Center(child: CircularProgressIndicator())),
      ],
    },
  );
}

class _LiveRide extends ConsumerWidget {
  const _LiveRide(this.ride);

  final Ride ride;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final isSure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.cancelRideQuestion),
        content: Text(l10n.cancelRideBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.keepBooking),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.cancelRide),
          ),
        ],
      ),
    );
    if (isSure != true) return;
    try {
      await ref.read(rideRepositoryProvider).cancel(ride.id);
    } on Exception catch (error) {
      if (context.mounted) context.showMessage(rideProblem(l10n, error));
    }
  }

  Future<void> _startNow(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(rideRepositoryProvider).startNow(ride.id);
    } on Exception catch (error) {
      if (context.mounted) {
        context.showMessage(rideProblem(context.l10n, error));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final request = ride.request;
    final name = ride.driver?.name ?? '';
    final (title, body) = switch (ride.status) {
      RideStatus.scheduled => (l10n.ridePlanned, l10n.ridePlannedBody),
      RideStatus.searching => (l10n.rideSearching, l10n.rideSearchingBody),
      RideStatus.onTheWay => (
        l10n.rideOnWay(name),
        l10n.rideOnWayBody(context.stopName(request.from)),
      ),
      RideStatus.arrived => (l10n.rideHere(name), l10n.rideHereBody),
      _ => (l10n.rideGoing(context.stopName(request.to)), l10n.rideGoingBody),
    };
    return GlassPanel(
      child: Column(
        children: [
          _LiveMap(ride),
          const SizedBox(height: 22),
          Semantics(
            liveRegion: true,
            child: Column(
              children: [
                Text(
                  title,
                  style: text.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(body, style: text.bodyLarge, textAlign: TextAlign.center),
              ],
            ),
          ),
          if (ride.status == RideStatus.scheduled) ...[
            const SizedBox(height: 14),
            Text(
              context.formatMoment(ride.leavesAt),
              style: text.titleLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              context.rideRoute(ride),
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
          if (ride.driver case final driver?) ...[
            const SizedBox(height: 22),
            _DriverCard(driver),
            if (ride.status != RideStatus.riding) ...[
              const SizedBox(height: 18),
              Text(l10n.rideCode, style: text.bodyLarge),
              Text(ride.pin, style: text.displaySmall),
            ],
            const SizedBox(height: 18),
            _Actions(ride),
          ],
          const SizedBox(height: 18),
          Text(
            '${kindWords(l10n, request.kind).$2}${context.comma}'
            '${l10n.price(ride.price)}${context.comma}'
            '${payWords(l10n, request.payWith)}',
            style: text.titleMedium,
            textAlign: TextAlign.center,
          ),
          if (ride.status == RideStatus.scheduled) ...[
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _startNow(context, ref),
                child: Text(l10n.demoStartNow, textAlign: TextAlign.center),
              ),
            ),
          ],
          if (ride.status.canCancel) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _cancel(context, ref),
                child: Text(l10n.cancelRide, textAlign: TextAlign.center),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            l10n.rideDemoNote,
            style: text.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// The driver's way to the pickup, then the ride itself.
class _LiveMap extends ConsumerWidget {
  const _LiveMap(this.ride);

  final Ride ride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ride.status;
    final isApproach =
        status == RideStatus.onTheWay || status == RideStatus.arrived;
    final List<LatLng> path = isApproach ? ride.approach : ride.plan.path;
    Widget map(double? progress) => WindowMap.paths(
      key: ValueKey(isApproach),
      paths: [path],
      label: context.l10n.rideMap,
      height: 240,
      progress: progress,
    );
    if (status == RideStatus.arrived) return map(1);
    if (status != RideStatus.onTheWay && status != RideStatus.riding) {
      return map(null);
    }
    // Coming back to the page finds the car where it should be by now.
    final length = ride.phaseLength;
    final spent = ref.read(clockProvider)().difference(ride.phaseStarted);
    final start = length == Duration.zero
        ? 1.0
        : (spent.inMilliseconds / length.inMilliseconds).clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      key: ValueKey(status),
      tween: Tween(begin: start, end: 1),
      duration: length * (1 - start),
      builder: (_, progress, _) => map(progress),
    );
  }
}

class _DriverCard extends StatelessWidget {
  const _DriverCard(this.driver);

  final Driver driver;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Text(driver.name.characters.first, style: text.titleLarge),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                children: [
                  Text(driver.name, style: text.titleMedium),
                  Icon(Icons.star_rounded, size: 18, color: colors.primary),
                  Text('${driver.rating}', style: text.bodyMedium),
                ],
              ),
              Text(driver.vehicle, style: text.bodyMedium),
              Text(
                driver.plate,
                textDirection: TextDirection.ltr,
                style: text.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions(this.ride);

  final Ride ride;

  Future<void> _share(BuildContext context) async {
    final l10n = context.l10n;
    final driver = ride.driver!;
    await Clipboard.setData(
      ClipboardData(
        text: l10n.shareText(
          context.stopName(ride.request.from),
          context.stopName(ride.request.to),
          driver.name,
          driver.vehicle,
          driver.plate,
        ),
      ),
    );
    if (context.mounted) context.showMessage(l10n.shareCopied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget action(IconData icon, String label, VoidCallback onPressed) =>
        FilledButton.tonalIcon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(horizontal: 14),
          ),
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: Text(label),
        );
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        action(
          LucideIcons.messageCircle,
          l10n.message,
          () => showChat(context, ride.id),
        ),
        action(LucideIcons.share2, l10n.share, () => _share(context)),
        action(LucideIcons.shield, l10n.safety, () => showSafety(context)),
      ],
    );
  }
}

/// Opens Home with the ride's way already filled in.
void repeatRide(BuildContext context, WidgetRef ref, Ride ride) {
  ref.read(rideDraftProvider.notifier)
    ..clear()
    ..route(
      from: ride.request.from,
      via: () => ride.request.via,
      to: ride.request.to,
    );
  context.go('/ride');
}

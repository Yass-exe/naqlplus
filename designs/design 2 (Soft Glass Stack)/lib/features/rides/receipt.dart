import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/pick_chip.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/ride.dart';
import '../../data/providers.dart';
import 'ride_screen.dart';
import 'ride_words.dart';

/// A finished or canceled ride: what was paid, and a rating.
class Receipt extends ConsumerWidget {
  const Receipt(this.ride, {super.key});

  final Ride ride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final isDone = ride.status == RideStatus.completed;
    final request = ride.request;
    return Column(
      children: [
        GlassPanel(
          child: Column(
            children: [
              WindowMap.paths(
                paths: [ride.plan.path],
                label: l10n.rideMap,
                height: 180,
              ),
              const SizedBox(height: 20),
              Text(
                isDone ? l10n.rideDoneTitle : l10n.canceled,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                context.rideRoute(ride),
                style: text.titleMedium,
                textAlign: TextAlign.center,
              ),
              Text(
                context.formatMoment(ride.leavesAt),
                style: text.bodyLarge,
                textAlign: TextAlign.center,
              ),
              if (isDone) ...[
                const SizedBox(height: 22),
                Text(l10n.receipt, style: text.titleLarge),
                const SizedBox(height: 6),
                if (ride.driver case final driver?)
                  FactRow(driver.name, driver.vehicle),
                FactRow(l10n.fare, l10n.price(ride.plan.priceOf(request.kind))),
                if (ride.discount > 0)
                  FactRow(l10n.discount, '-${l10n.price(ride.discount)}'),
                if (ride.tip > 0) FactRow(l10n.tip, l10n.price(ride.tip)),
                FactRow(l10n.payment, payWords(l10n, request.payWith)),
                FactRow(l10n.total, l10n.price(ride.total), strong: true),
                if (ride.stars case final stars?)
                  FactRow(l10n.yourRating, l10n.starsLabel(stars)),
              ],
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () => repeatRide(context, ref, ride),
                child: Text(l10n.rideAgain, textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
        if (isDone && ride.stars == null) ...[
          const SizedBox(height: 16),
          _Rating(ride),
        ],
      ],
    );
  }
}

class _Rating extends ConsumerStatefulWidget {
  const _Rating(this.ride);

  final Ride ride;

  @override
  ConsumerState<_Rating> createState() => _RatingState();
}

class _RatingState extends ConsumerState<_Rating> {
  static const _tips = [0, 50, 100, 200];
  var _stars = 0;
  var _tip = 0;
  var _isBusy = false;

  Future<void> _send() async {
    setState(() => _isBusy = true);
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(rideRepositoryProvider)
          .rate(widget.ride.id, stars: _stars, tip: _tip);
      // This panel is gone by now, because the ride has its rating.
      messenger.showSnackBar(SnackBar(content: Text(l10n.thanks)));
    } on Exception catch (error) {
      if (mounted) context.showMessage(rideProblem(l10n, error));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return GlassPanel(
      child: Column(
        children: [
          Text(
            l10n.rateTitle(widget.ride.driver?.name ?? ''),
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (var star = 1; star <= 5; star++)
                IconButton(
                  onPressed: () => setState(() => _stars = star),
                  tooltip: l10n.starsLabel(star),
                  isSelected: star <= _stars,
                  icon: Icon(
                    star <= _stars
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    size: 34,
                    color: colors.primary,
                  ),
                ),
            ],
          ),
          // Cash tips are given by hand.
          if (widget.ride.request.payWith != PayWith.cash) ...[
            const SizedBox(height: 12),
            Text(l10n.tip, style: text.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final tip in _tips)
                  PickChip(
                    label: tip == 0 ? l10n.noTip : l10n.price(tip),
                    isSelected: tip == _tip,
                    onTap: () => setState(() => _tip = tip),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: BusyButton(
              label: l10n.sendRating,
              isBusy: _isBusy,
              onPressed: _stars == 0 ? null : _send,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../data/providers.dart';
import '../formatting.dart';
import 'glass.dart';
import 'overlap.dart';
import 'seats_badge.dart';
import 'window_map.dart';

/// Glass cards lying on each other. Tapping one opens it and closes the rest.
class TripStack extends StatefulWidget {
  const TripStack({
    required this.cards,
    required this.onSee,
    this.showPrices = false,
    super.key,
  });

  final List<StackCard> cards;
  final ValueChanged<StackCard> onSee;

  /// Closed cards show operator and price instead of the route.
  final bool showPrices;

  @override
  State<TripStack> createState() => _TripStackState();
}

class _TripStackState extends State<TripStack> {
  static const _overlap = 32.0;
  var _open = 0;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final (index, card) in widget.cards.indexed)
        Overlap(
          by: index == widget.cards.length - 1 ? 0 : _overlap,
          child: _StackCardView(
            card: card,
            showPrice: widget.showPrices,
            isOpen: index == _open,
            bottomSpace: index == widget.cards.length - 1 ? 0 : _overlap,
            onTap: () => setState(() => _open = index),
            onSee: () => widget.onSee(card),
          ),
        ),
    ],
  );
}

class _StackCardView extends StatelessWidget {
  const _StackCardView({
    required this.card,
    required this.showPrice,
    required this.isOpen,
    required this.bottomSpace,
    required this.onTap,
    required this.onSee,
  });

  final StackCard card;
  final bool showPrice;
  final bool isOpen;
  final double bottomSpace;
  final VoidCallback onTap;
  final VoidCallback onSee;

  @override
  Widget build(BuildContext context) {
    final trip = card.trip;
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
                      alignment: showPrice
                          ? WrapAlignment.spaceBetween
                          : WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        Text(
                          context.formatTime(trip.departure),
                          style: isOpen ? text.displaySmall : text.titleLarge,
                        ),
                        if (showPrice) ...[
                          Text(trip.operatorName, style: text.bodyLarge),
                          Text(
                            context.l10n.price(trip.price),
                            style: text.titleMedium,
                          ),
                        ] else
                          Text(
                            context.routeName(trip.from, trip.to),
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
                  ? _OpenPart(card: card, showPrice: showPrice, onSee: onSee)
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _OpenPart extends StatelessWidget {
  const _OpenPart({
    required this.card,
    required this.showPrice,
    required this.onSee,
  });

  final StackCard card;
  final bool showPrice;
  final VoidCallback onSee;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final (:trip, :booking) = card;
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
              if (booking != null) ...[
                Text(l10n.seatBooked, style: text.titleMedium),
                Text(l10n.price(booking.total), style: text.titleMedium),
              ] else ...[
                SeatsBadge(trip.seatsLeft),
                if (showPrice)
                  Text(
                    l10n.vehicleSeats(context.vehicleName(trip), trip.capacity),
                    style: text.bodyLarge,
                  )
                else
                  Text(l10n.price(trip.price), style: text.titleMedium),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            showPrice
                ? '${context.formatTime(trip.departure)}'
                      ' – ${context.formatTime(trip.arrival)}${context.comma}'
                      '${l10n.duration(trip.duration.inMinutes)}'
                : '${context.formatDay(trip.departure)}${context.comma}${trip.operatorName}',
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: onSee,
            child: Text(booking == null ? l10n.seeTrip : l10n.seeBooking),
          ),
        ],
      ),
    );
  }
}

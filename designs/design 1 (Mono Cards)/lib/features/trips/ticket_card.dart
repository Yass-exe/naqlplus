import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/route_map.dart';
import '../../core/widgets/stops_line.dart';
import '../../core/widgets/ticket_paper.dart';
import '../../data/models/trip.dart';

/// A trip as a ticket: a tall coupon with the map on its back, and a stub
/// that stays in place and holds the buttons.
class TicketCard extends StatefulWidget {
  const TicketCard({
    required this.trip,
    required this.onOpen,
    this.isBooked = false,
    this.couponHeight = 0,
    super.key,
  });

  final Trip trip;
  final VoidCallback onOpen;
  final bool isBooked;

  /// The coupon grows to at least this height, to fill the screen.
  final double couponHeight;

  @override
  State<TicketCard> createState() => _TicketCardState();
}

class _TicketCardState extends State<TicketCard>
    with SingleTickerProviderStateMixin {
  late final _flip = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  var _showsMap = false;

  @override
  void dispose() {
    _flip.dispose();
    super.dispose();
  }

  void _turn() {
    setState(() => _showsMap = !_showsMap);
    final target = _showsMap ? 1.0 : 0.0;
    if (MediaQuery.disableAnimationsOf(context)) {
      _flip.value = target;
    } else {
      _flip.animateTo(target, curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final ticket = Column(
      children: [
        AnimatedBuilder(
          animation: _flip,
          builder: (context, _) {
            final mapUp = _flip.value > 0.5;
            // Past halfway the back shows, turned the right way round.
            final angle = _flip.value * math.pi - (mapUp ? math.pi : 0);
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0009)
                ..rotateY(angle),
              child: TicketPaper(
                tornBottom: true,
                child: Stack(
                  children: [
                    // The front always sets the size, so flipping never jumps.
                    Visibility(
                      visible: !mapUp,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: widget.couponHeight,
                        ),
                        child: _Front(
                          trip: widget.trip,
                          isBooked: widget.isBooked,
                        ),
                      ),
                    ),
                    if (mapUp)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: RouteMap(
                            trip: widget.trip,
                            padding: const EdgeInsets.all(44),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        TicketPaper(
          tornTop: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 22, 28, 24),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton(
                    onPressed: widget.onOpen,
                    child: Text(context.l10n.seeTrip),
                  ),
                  _FlipButton(showsMap: _showsMap, onPressed: _turn),
                ],
              ),
            ),
          ),
        ),
      ],
    );
    // The booked ticket is printed in reverse, so it stands out without colour.
    return widget.isBooked
        ? Theme(data: isLight ? AppTheme.dark : AppTheme.light, child: ticket)
        : ticket;
  }
}

class _FlipButton extends StatelessWidget {
  const _FlipButton({required this.showsMap, required this.onPressed});

  final bool showsMap;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.onSurface;
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: ink,
        side: BorderSide(color: ink),
      ),
      onPressed: onPressed,
      icon: Icon(showsMap ? LucideIcons.ticket : LucideIcons.map),
      label: Text(showsMap ? context.l10n.showTicket : context.l10n.showMap),
    );
  }
}

class _Front extends StatelessWidget {
  const _Front({required this.trip, required this.isBooked});

  final Trip trip;
  final bool isBooked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;
    final small = theme.textTheme.titleMedium?.copyWith(color: ink);
    Widget ends(String start, String end) => SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 16,
        children: [
          Text(start, style: small),
          Text(end, style: small),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 26, 28, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ends(
            context.formatDay(trip.departure),
            isBooked ? l10n.seatBooked : l10n.seatsLeft(trip.seatsLeft),
          ),
          // The departure time is the ticket: as wide as the paper allows.
          SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.fitWidth,
              child: Text(
                context.formatTime(trip.departure),
                style: TextStyle(
                  fontFamily: 'Alexandria',
                  fontSize: 100,
                  height: 1.2,
                  letterSpacing: -5,
                  fontVariations: const [FontVariation('wght', 200)],
                  color: ink,
                ),
              ),
            ),
          ),
          StopsLine(
            from: trip.from.name,
            to: trip.to.name,
            gap: 26,
            style: theme.textTheme.headlineMedium?.copyWith(color: ink),
          ),
          const SizedBox(height: 16),
          ends(trip.operatorName, l10n.price(trip.price)),
        ],
      ),
    );
  }
}

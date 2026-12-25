import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/seats_badge.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/trip.dart';
import '../../data/providers.dart';
import '../../data/repositories/booking_repository.dart';
import '../favorites/favorites_screen.dart';

class TripDetailsScreen extends ConsumerWidget {
  const TripDetailsScreen({required this.tripId, super.key});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (ref.watch(
    tripProvider(tripId),
  )) {
    AsyncValue(value: final trip?) => _TripDetails(trip),
    AsyncData() => GlassPage(
      children: [
        GlassPanel(
          child: Text(
            context.l10n.tripNotFound,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
    AsyncError() => GlassPage(
      children: [
        GlassPanel(
          child: LoadError(onRetry: () => ref.invalidate(tripProvider(tripId))),
        ),
      ],
    ),
    _ => const GlassPage(
      children: [GlassPanel(child: Center(child: CircularProgressIndicator()))],
    ),
  };
}

/// One sheet of glass over the view, everything centred on it.
class _TripDetails extends ConsumerStatefulWidget {
  const _TripDetails(this.trip);

  final Trip trip;

  @override
  ConsumerState<_TripDetails> createState() => _TripDetailsState();
}

class _TripDetailsState extends ConsumerState<_TripDetails> {
  /// The most places one passenger can book on a trip.
  static const _maxPlaces = 6;
  var _wanted = 1;
  var _isBusy = false;

  Future<void> _book(int places) async {
    setState(() => _isBusy = true);
    try {
      final booking = await ref
          .read(bookingsProvider.notifier)
          .book(widget.trip.id, places);
      if (mounted) context.go('/bookings/${booking.code}?new=1');
    } on Exception catch (error) {
      if (!mounted) return;
      context.showMessage(
        error is NotEnoughSeats
            ? context.l10n.seatsGone
            : context.l10n.errorGeneral,
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final most = min(_maxPlaces, trip.seatsLeft);
    // Seats can sell while this page is open.
    final places = max(1, min(_wanted, most));
    final canCancel = ref.watch(clockProvider)().isBefore(trip.cancelUntil);
    Widget centred(String value, TextStyle? style) =>
        Text(value, style: style, textAlign: TextAlign.center);
    return GlassPage(
      action: FavoriteButton(
        lineId: trip.lineId,
        onToggle: () => ref.read(favoritesProvider.notifier).toggle(trip),
      ),
      bottomBar: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(26, 10, 10, 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                l10n.price(trip.price * places),
                style: text.titleLarge,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: BusyButton(
                label: trip.isFull ? l10n.tripFull : l10n.bookPlaces(places),
                isBusy: _isBusy,
                onPressed: trip.isFull ? null : () => _book(places),
              ),
            ),
          ],
        ),
      ),
      children: [
        GlassPanel(
          child: Column(
            children: [
              WindowMap(trip: trip, height: 200),
              const SizedBox(height: 26),
              centred(context.stopName(trip.from), text.headlineMedium),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Icon(LucideIcons.arrowDown, size: 22),
              ),
              centred(context.stopName(trip.to), text.headlineMedium),
              const SizedBox(height: 18),
              centred(
                '${context.formatDay(trip.departure)}${context.comma}'
                '${context.formatTime(trip.departure)}'
                ' – ${context.formatTime(trip.arrival)}',
                text.titleMedium,
              ),
              const SizedBox(height: 14),
              SeatsBadge(trip.seatsLeft),
              const SizedBox(height: 30),
              centred(trip.operatorName, text.titleMedium),
              if (trip.kind == TravelKind.communityBus)
                centred(l10n.approvedOperator, text.bodyLarge),
              centred(
                l10n.vehicleSeats(context.vehicleName(trip), trip.capacity),
                text.bodyLarge,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GlassPanel(
          child: Column(
            children: [
              if (!trip.isFull) ...[
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  children: [
                    IconButton.filledTonal(
                      onPressed: places > 1 && !_isBusy
                          ? () => setState(() => _wanted = places - 1)
                          : null,
                      tooltip: l10n.fewerPlaces,
                      icon: const Icon(LucideIcons.minus),
                    ),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        l10n.placeCount(places),
                        style: text.titleLarge,
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: places < most && !_isBusy
                          ? () => setState(() => _wanted = places + 1)
                          : null,
                      tooltip: l10n.morePlaces,
                      icon: const Icon(LucideIcons.plus),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FactRow(l10n.perSeat, l10n.price(trip.price)),
                FactRow(
                  l10n.total,
                  l10n.price(trip.price * places),
                  strong: true,
                ),
                const SizedBox(height: 16),
              ],
              centred(l10n.paymentTitle, text.titleMedium),
              const SizedBox(height: 4),
              centred(
                canCancel
                    ? l10n.cancelRule(
                        '${context.formatDay(trip.cancelUntil)}${context.comma}'
                        '${context.formatTime(trip.cancelUntil)}',
                      )
                    : l10n.freeCancelOver,
                text.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

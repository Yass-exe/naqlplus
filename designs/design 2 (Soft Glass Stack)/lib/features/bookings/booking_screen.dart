import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/name_text.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/booking.dart';
import '../../data/providers.dart';
import '../../data/repositories/booking_repository.dart';

/// The boarding pass, before and after the trip.
class BookingScreen extends ConsumerWidget {
  const BookingScreen({required this.code, this.isNew = false, super.key});

  final String code;

  /// Opened right after booking, so the title says it worked.
  final bool isNew;

  @override
  Widget build(BuildContext context, WidgetRef ref) => GlassPage(
    children: switch (ref.watch(bookingProvider(code))) {
      AsyncValue(value: final booking?) => [
        _Pass(booking: booking, isNew: isNew),
        const SizedBox(height: 20),
        _Actions(booking),
      ],
      AsyncData() => [
        GlassPanel(
          child: Text(
            context.l10n.bookingNotFound,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ],
      AsyncError() => [
        GlassPanel(
          child: LoadError(onRetry: () => ref.invalidate(bookingsProvider)),
        ),
      ],
      _ => const [
        GlassPanel(child: Center(child: CircularProgressIndicator())),
      ],
    },
  );
}

class _Pass extends ConsumerWidget {
  const _Pass({required this.booking, required this.isNew});

  final Booking booking;
  final bool isNew;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final trip = booking.trip;
    final isUpcoming = booking.isUpcoming(ref.watch(clockProvider)());
    Widget centred(String value, TextStyle? style) =>
        Text(value, style: style, textAlign: TextAlign.center);
    return GlassPanel(
      child: Column(
        children: [
          if (isUpcoming && isNew)
            NameText(
              l10n.bookedTitle,
              name: ref.watch(sessionProvider)?.name ?? '',
            )
          else
            centred(
              isUpcoming
                  ? l10n.bookingTitle
                  : booking.status == BookingStatus.canceled
                  ? l10n.canceled
                  : l10n.completed,
              text.headlineMedium,
            ),
          const SizedBox(height: 20),
          WindowMap(trip: trip, height: 180),
          const SizedBox(height: 22),
          centred(context.routeName(trip.from, trip.to), text.titleLarge),
          const SizedBox(height: 6),
          centred(
            '${context.formatDay(trip.departure)}${context.comma}'
            '${context.formatTime(trip.departure)}'
            ' – ${context.formatTime(trip.arrival)}',
            text.bodyLarge,
          ),
          if (isUpcoming) ...[
            const SizedBox(height: 26),
            centred(booking.code, text.displaySmall),
            centred(l10n.showCode, text.bodyLarge),
          ],
          const SizedBox(height: 22),
          FactRow(trip.operatorName, context.vehicleName(trip)),
          FactRow(l10n.places, '${booking.places}'),
          FactRow(l10n.total, l10n.price(booking.total), strong: true),
          if (isUpcoming) ...[
            const SizedBox(height: 10),
            centred(l10n.paymentTitle, text.titleMedium),
          ],
        ],
      ),
    );
  }
}

class _Actions extends ConsumerWidget {
  const _Actions(this.booking);

  final Booking booking;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final isSure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.cancelQuestion),
        content: Text(l10n.cancelExplain),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.keepBooking),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.cancelBooking),
          ),
        ],
      ),
    );
    if (isSure != true) return;
    String message;
    try {
      await ref.read(bookingsProvider.notifier).cancel(booking.code);
      message = l10n.bookingCanceled;
    } on TooLateToCancel {
      message = l10n.tooLate;
    } on Exception {
      message = l10n.errorGeneral;
    }
    if (context.mounted) context.showMessage(message);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final trip = booking.trip;
    final now = ref.watch(clockProvider)();
    final canCancel = booking.canCancel(now);
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (booking.isUpcoming(now)) ...[
            FilledButton(
              onPressed: () => context.go('/bookings/${booking.code}/travel'),
              child: Text(l10n.previewTravel, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: canCancel ? () => _cancel(context, ref) : null,
              child: Text(l10n.cancelBooking, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 12),
            Text(
              canCancel
                  ? l10n.cancelRule(
                      '${context.formatDay(trip.cancelUntil)}${context.comma}'
                      '${context.formatTime(trip.cancelUntil)}',
                    )
                  : l10n.freeCancelOver,
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ] else
            FilledButton(
              onPressed: () async {
                await ref.read(searchProvider.future);
                ref
                    .read(searchProvider.notifier)
                    .choose(from: trip.from, to: trip.to);
                if (context.mounted) context.go('/search');
              },
              child: Text(l10n.travelAgain, textAlign: TextAlign.center),
            ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: () => context.go('/'),
            child: Text(l10n.backHome),
          ),
        ],
      ),
    );
  }
}

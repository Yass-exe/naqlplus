import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/page_title.dart';
import '../../data/models/booking.dart';
import '../../data/providers.dart';

/// Every finished and canceled trip, latest first.
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final history = ref.watch(historyProvider);
    return GlassPage(
      children: [
        PageTitle(
          l10n.history,
          body: history.value?.isEmpty ?? false ? l10n.historyEmpty : null,
        ),
        const SizedBox(height: 20),
        switch (history) {
          AsyncValue(value: []) => const SizedBox.shrink(),
          AsyncValue(value: final bookings?) => Glass(
            radius: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                children: [for (final booking in bookings) HistoryRow(booking)],
              ),
            ),
          ),
          AsyncError() => GlassPanel(
            child: LoadError(onRetry: () => ref.invalidate(bookingsProvider)),
          ),
          _ => const GlassPanel(
            child: Center(child: CircularProgressIndicator()),
          ),
        },
      ],
    );
  }
}

/// One past trip, on Home and in the history.
class HistoryRow extends StatelessWidget {
  const HistoryRow(this.booking, {super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final isCanceled = booking.status == BookingStatus.canceled;
    return InkWell(
      onTap: () => context.push('/bookings/${booking.code}'),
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
                  Text(
                    context.routeName(booking.trip.from, booking.trip.to),
                    style: text.titleMedium,
                  ),
                  Text(
                    '${context.formatDay(booking.trip.departure)}${context.comma}'
                    '${isCanceled ? l10n.canceled : l10n.price(booking.total)}',
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
            const ForwardIcon(),
          ],
        ),
      ),
    );
  }
}

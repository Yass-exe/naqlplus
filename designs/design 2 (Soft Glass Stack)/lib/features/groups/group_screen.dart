import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/fact_row.dart';
import '../../core/widgets/glass_page.dart';
import '../../data/providers.dart';

import '../../data/models/group_request.dart';
import '../../data/repositories/booking_repository.dart';

/// One request and the prices operators answer with.
class GroupScreen extends ConsumerWidget {
  const GroupScreen({required this.id, super.key});

  final String id;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    try {
      await ref.read(groupRepositoryProvider).cancel(id);
    } on TooLateToCancel {
      if (context.mounted) context.showMessage(l10n.groupTooLate);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final request = ref.watch(groupProvider(id)).value;
    if (request == null) {
      return GlassPage(
        children: [
          GlassPanel(
            child: Text(
              l10n.groupsEmpty,
              style: text.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }
    final accepted = request.accepted;
    final offers = accepted == null ? request.offers : [accepted];
    return GlassPage(
      children: [
        GlassPanel(
          child: Column(
            children: [
              Text(
                context.routeName(request.from, request.to),
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              FactRow(l10n.pickDate, context.formatDay(request.departure)),
              FactRow(l10n.pickTime, context.formatTime(request.departure)),
              FactRow(l10n.people, l10n.peopleCount(request.passengers)),
              if (request.isCanceled) ...[
                const SizedBox(height: 14),
                Text(l10n.canceled, style: text.titleLarge),
              ] else if (request.canCancel(ref.watch(clockProvider)())) ...[
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _cancel(context, ref),
                    child: Text(
                      l10n.cancelRequest,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!request.isCanceled) ...[
          const SizedBox(height: 16),
          if (offers.isEmpty)
            GlassPanel(
              child: Text(
                l10n.offersWaiting,
                style: text.titleMedium,
                textAlign: TextAlign.center,
              ),
            ),
          for (final offer in offers) ...[
            _Offer(request, offer),
            const SizedBox(height: 12),
          ],
        ],
      ],
    );
  }
}

class _Offer extends ConsumerWidget {
  const _Offer(this.request, this.offer);

  final GroupRequest request;
  final GroupOffer offer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final isAccepted = request.acceptedId == offer.id;
    final vehicle = offer.vehicle == 'Coach' ? l10n.coach : l10n.minibus;
    return GlassPanel(
      child: Column(
        children: [
          Text(
            offer.operatorName,
            style: text.titleLarge,
            textAlign: TextAlign.center,
          ),
          Text(
            '$vehicle${context.comma}${l10n.peopleCount(offer.capacity)}'
            '${context.comma}${offer.rating} ★',
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(l10n.price(offer.price), style: text.displaySmall),
          Text(l10n.forGroup, style: text.bodyMedium),
          Text(
            l10n.perPerson((offer.price / request.passengers).ceil()),
            style: text.titleMedium,
          ),
          const SizedBox(height: 16),
          if (isAccepted)
            Text(l10n.offerAccepted, style: text.titleLarge)
          else
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => ref
                    .read(groupRepositoryProvider)
                    .accept(request.id, offer.id),
                child: Text(l10n.acceptOffer),
              ),
            ),
        ],
      ),
    );
  }
}

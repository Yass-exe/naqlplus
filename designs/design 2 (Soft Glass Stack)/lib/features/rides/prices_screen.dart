import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/pick_chip.dart';
import '../../core/widgets/window_map.dart';
import '../../data/models/ride.dart';
import '../../data/providers.dart';
import 'ride_words.dart';

/// The way on the map, every kind of ride with its price, and how to pay.
class PricesScreen extends ConsumerStatefulWidget {
  const PricesScreen({super.key});

  @override
  ConsumerState<PricesScreen> createState() => _PricesScreenState();
}

class _PricesScreenState extends ConsumerState<PricesScreen> {
  var _isBusy = false;

  Future<void> _request() async {
    final draft = ref.read(rideDraftProvider);
    setState(() => _isBusy = true);
    try {
      final ride = await ref
          .read(rideRepositoryProvider)
          .request(
            ref.read(usernameProvider)!,
            RideRequest(
              from: ref.read(ridePickupProvider)!,
              via: draft.via,
              to: draft.to!,
              kind: draft.kind,
              payWith: draft.payWith,
              promoCode: draft.promo?.code,
              leaveAt: draft.leaveAt,
            ),
          );
      if (!mounted) return;
      context.go('/rides/${ride.id}');
      ref.read(rideDraftProvider.notifier).clear();
    } on Exception catch (error) {
      if (mounted) context.showMessage(rideProblem(context.l10n, error));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final draft = ref.watch(rideDraftProvider);
    final from = ref.watch(ridePickupProvider);
    final loaded = ref.watch(ridePlanProvider);
    final plan = loaded.value;
    final to = draft.to;
    if (plan == null || from == null || to == null) {
      return GlassPage(
        children: [
          GlassPanel(
            child: loaded.hasError
                ? LoadError(onRetry: () => ref.invalidate(ridePlanProvider))
                : loaded.isLoading
                ? const Center(child: CircularProgressIndicator())
                // Opened from a link, without a destination.
                : FilledButton(
                    onPressed: () => context.go('/ride'),
                    child: Text(l10n.ridePrepare),
                  ),
          ),
        ],
      );
    }
    final price = plan.priceOf(draft.kind) - (draft.promo?.discount ?? 0);
    return GlassPage(
      viewShare: 0.03,
      bottomBar: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(26, 10, 10, 10),
        child: Row(
          children: [
            Expanded(child: Text(l10n.price(price), style: text.titleLarge)),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: BusyButton(
                label: draft.leaveAt == null
                    ? l10n.requestRide
                    : l10n.reserveRide,
                isBusy: _isBusy,
                onPressed: _request,
              ),
            ),
          ],
        ),
      ),
      children: [
        GlassPanel(
          child: Column(
            children: [
              WindowMap.paths(
                key: ValueKey((from.id, draft.via?.id, to.id)),
                paths: [plan.path],
                label: l10n.rideMap,
                height: 190,
              ),
              const SizedBox(height: 18),
              Text(
                context.routeName(from, to),
                style: text.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.rideFacts(plan.km.toStringAsFixed(1), plan.minutes),
                style: text.bodyLarge,
                textAlign: TextAlign.center,
              ),
              if (draft.leaveAt case final time?)
                Text(context.formatMoment(time), style: text.titleMedium),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Glass(
          radius: 36,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(
              children: [
                for (final kind in RideKind.values)
                  _KindRow(
                    kind: kind,
                    price: plan.priceOf(kind),
                    isSelected: kind == draft.kind,
                    onTap: () =>
                        ref.read(rideDraftProvider.notifier).kind(kind),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          child: Column(
            children: [
              Text(l10n.payment, style: text.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final way in PayWith.values)
                    PickChip(
                      label: payWords(l10n, way),
                      isSelected: way == draft.payWith,
                      onTap: () =>
                          ref.read(rideDraftProvider.notifier).payWith(way),
                    ),
                ],
              ),
              if (draft.payWith == PayWith.wallet) ...[
                const SizedBox(height: 8),
                Text(
                  '${l10n.balance}: '
                  '${l10n.price(ref.watch(walletProvider).value?.balance ?? 0)}',
                  style: text.bodyLarge,
                ),
              ],
              const SizedBox(height: 18),
              _Promo(price: plan.priceOf(draft.kind)),
            ],
          ),
        ),
      ],
    );
  }
}

class _KindRow extends StatelessWidget {
  const _KindRow({
    required this.kind,
    required this.price,
    required this.isSelected,
    required this.onTap,
  });

  final RideKind kind;
  final int price;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final (icon, name, body) = kindWords(context.l10n, kind);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Semantics(
        selected: isSelected,
        child: Material(
          color: isSelected
              ? colors.surfaceContainerLowest.withValues(alpha: 0.85)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 28,
                    color: isSelected ? colors.primary : colors.onSurface,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            spacing: 12,
                            children: [
                              Text(name, style: text.titleMedium),
                              Text(
                                context.l10n.price(price),
                                style: text.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        Text(body, style: text.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Promo extends ConsumerStatefulWidget {
  const _Promo({required this.price});

  final int price;

  @override
  ConsumerState<_Promo> createState() => _PromoState();
}

class _PromoState extends ConsumerState<_Promo> {
  final _code = TextEditingController();
  String? _problem;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final code = _code.text.trim().toUpperCase();
    if (code.isEmpty) return;
    FocusScope.of(context).unfocus();
    try {
      final discount = await ref
          .read(walletRepositoryProvider)
          .discountFor(ref.read(usernameProvider)!, code, widget.price);
      if (!mounted) return;
      setState(() => _problem = null);
      ref.read(rideDraftProvider.notifier).promo((
        code: code,
        discount: discount,
      ));
    } on Exception catch (error) {
      if (mounted) setState(() => _problem = rideProblem(context.l10n, error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final promo = ref.watch(rideDraftProvider).promo;
    if (promo != null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              l10n.promoOn(promo.code, promo.discount),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            onPressed: () => ref.read(rideDraftProvider.notifier).promo(null),
            tooltip: l10n.promoRemove,
            icon: const Icon(LucideIcons.x, size: 20),
          ),
        ],
      );
    }
    return TextField(
      controller: _code,
      textCapitalization: TextCapitalization.characters,
      autocorrect: false,
      onSubmitted: (_) => _apply(),
      decoration: InputDecoration(
        labelText: l10n.promo,
        errorText: _problem,
        errorMaxLines: 3,
        suffixIcon: TextButton(onPressed: _apply, child: Text(l10n.apply)),
      ),
    );
  }
}

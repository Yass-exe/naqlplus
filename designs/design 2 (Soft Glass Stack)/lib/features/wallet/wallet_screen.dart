import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/pick_chip.dart';
import '../../data/providers.dart';

import '../../data/models/wallet.dart';
import '../rides/ride_words.dart';

/// Demo money: a balance, a card that isn't real, and what moved.
class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});

  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  static const _amounts = [500, 1000, 2000];
  var _amount = _amounts.first;
  var _isBusy = false;

  Future<void> _run(Future<void> Function() work, String? done) async {
    setState(() => _isBusy = true);
    try {
      await work();
      if (mounted && done != null) context.showMessage(done);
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
    final wallet = ref.watch(walletProvider).value ?? const Wallet();
    final repository = ref.watch(walletRepositoryProvider);
    final username = ref.watch(usernameProvider);
    if (username == null) return const SizedBox.shrink();
    return GlassPage(
      children: [
        GlassPanel(
          child: Column(
            children: [
              Text(l10n.balance, style: text.bodyLarge),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  l10n.price(wallet.balance),
                  style: text.displayMedium,
                ),
              ),
              const SizedBox(height: 18),
              if (wallet.hasCard) ...[
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  children: [
                    const Icon(LucideIcons.creditCard, size: 20),
                    Text(l10n.demoCard, style: text.titleMedium),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final amount in _amounts)
                      PickChip(
                        label: l10n.price(amount),
                        isSelected: amount == _amount,
                        onTap: () => setState(() => _amount = amount),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              SizedBox(
                width: double.infinity,
                child: wallet.hasCard
                    ? BusyButton(
                        label: l10n.topUp,
                        isBusy: _isBusy,
                        onPressed: () => _run(
                          () => repository.topUp(username, _amount),
                          l10n.topUpDone(_amount),
                        ),
                      )
                    : BusyButton(
                        label: l10n.addDemoCard,
                        isBusy: _isBusy,
                        onPressed: () =>
                            _run(() => repository.addDemoCard(username), null),
                      ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.demoMoney,
                style: text.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          child: Column(
            children: [
              Text(l10n.movements, style: text.headlineMedium),
              const SizedBox(height: 10),
              if (wallet.entries.isEmpty)
                Text(l10n.movementsEmpty, style: text.bodyLarge),
              for (final entry in wallet.entries) _Entry(entry),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          child: Column(
            children: [
              Text(
                l10n.promoCodes,
                style: text.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.promoCodesBody,
                style: text.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry(this.entry);

  final WalletEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final place = entry.to == null ? '' : context.stopName(entry.to!);
    final sign = entry.amount > 0 ? '+' : '-';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(switch (entry.move) {
                  MoneyMove.topUp => l10n.moveTopUp,
                  MoneyMove.ride => l10n.moveRide(place),
                  MoneyMove.tip => l10n.moveTip(place),
                  MoneyMove.refund => l10n.moveRefund(place),
                }, style: text.titleMedium),
                Text(context.formatMoment(entry.at), style: text.bodyMedium),
              ],
            ),
            Text(
              '$sign${l10n.price(entry.amount.abs())}',
              style: text.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:math';

import '../models/stop.dart';
import '../models/wallet.dart';
import '../repositories/wallet_repository.dart';
import 'fake_auth_repository.dart';
import 'live_values.dart';

/// Demo money. Nothing here touches a bank.
class FakeWalletRepository implements WalletRepository {
  FakeWalletRepository({
    required this.now,
    this.delay = const Duration(milliseconds: 500),
  });

  final DateTime Function() now;
  final Duration delay;
  final _usedPromos = <(String, String)>{};

  late final _wallets = LiveValues<Wallet>(
    (username) => username == FakeAuthRepository.demoPassenger.username
        ? Wallet(
            balance: 1200,
            hasCard: true,
            entries: [
              WalletEntry(
                move: MoneyMove.topUp,
                amount: 1200,
                at: now().subtract(const Duration(days: 4)),
              ),
            ],
          )
        : const Wallet(),
  );

  Wallet of(String username) => _wallets[username];

  @override
  Stream<Wallet> walletOf(String username) => _wallets.watch(username);

  @override
  Future<void> addDemoCard(String username) async {
    await Future<void>.delayed(delay);
    final wallet = _wallets[username];
    _wallets[username] = Wallet(
      balance: wallet.balance,
      entries: wallet.entries,
      hasCard: true,
    );
  }

  @override
  Future<void> topUp(String username, int amount) async {
    await Future<void>.delayed(delay);
    if (!_wallets[username].hasCard) {
      throw const WalletException(WalletProblem.noCard);
    }
    _move(username, amount, MoneyMove.topUp);
  }

  @override
  Future<void> pay(
    String username,
    int amount,
    MoneyMove move, {
    Stop? to,
  }) async => charge(username, amount, move, to: to);

  void charge(String username, int amount, MoneyMove move, {Stop? to}) {
    if (_wallets[username].balance < amount) {
      throw const WalletException(WalletProblem.notEnough);
    }
    _move(username, -amount, move, to: to);
  }

  @override
  Future<int> discountFor(String username, String code, int price) async {
    await Future<void>.delayed(delay);
    final clean = code.trim().toUpperCase();
    final discount = switch (clean) {
      // 20 % off, 200 dinars at most.
      'MARHABA' => min(200, (price * 0.2 / 10).round() * 10),
      'NAQL50' => min(50, price),
      _ => throw const WalletException(WalletProblem.unknownPromo),
    };
    if (_usedPromos.contains((username, clean))) {
      throw const WalletException(WalletProblem.usedPromo);
    }
    return discount;
  }

  void refund(String username, int amount, {required Stop to}) =>
      _move(username, amount, MoneyMove.refund, to: to);

  void usePromo(String username, String code) =>
      _usedPromos.add((username, code.trim().toUpperCase()));

  /// A canceled ride gives its code back.
  void returnPromo(String username, String code) =>
      _usedPromos.remove((username, code.trim().toUpperCase()));

  void _move(String username, int amount, MoneyMove move, {Stop? to}) {
    final wallet = _wallets[username];
    _wallets[username] = Wallet(
      balance: wallet.balance + amount,
      hasCard: wallet.hasCard,
      entries: [
        WalletEntry(move: move, amount: amount, at: now(), to: to),
        ...wallet.entries,
      ],
    );
  }

  void dispose() => _wallets.close();
}

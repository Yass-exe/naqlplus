import '../models/wallet.dart';
import '../models/stop.dart';

enum WalletProblem { notEnough, noCard, unknownPromo, usedPromo }

class WalletException implements Exception {
  const WalletException(this.problem);

  final WalletProblem problem;
}

abstract interface class WalletRepository {
  Stream<Wallet> walletOf(String username);

  Future<void> addDemoCard(String username);

  /// Throws [WalletException] without a card.
  Future<void> topUp(String username, int amount);

  /// Throws [WalletException] when the balance is too low.
  Future<void> pay(String username, int amount, MoneyMove move, {Stop? to});

  /// How many dinars [code] takes off [price]. Throws [WalletException].
  Future<int> discountFor(String username, String code, int price);
}

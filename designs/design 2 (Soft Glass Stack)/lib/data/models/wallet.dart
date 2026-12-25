import 'stop.dart';

enum MoneyMove { topUp, ride, tip, refund }

class WalletEntry {
  const WalletEntry({
    required this.move,
    required this.amount,
    required this.at,
    this.to,
  });

  final MoneyMove move;

  /// Positive when money comes in.
  final int amount;
  final DateTime at;

  /// The destination of the ride.
  final Stop? to;
}

class Wallet {
  const Wallet({
    this.balance = 0,
    this.entries = const [],
    this.hasCard = false,
  });

  final int balance;

  /// Latest first.
  final List<WalletEntry> entries;

  /// A demo Edahabia card. No real card number is ever asked for.
  final bool hasCard;
}

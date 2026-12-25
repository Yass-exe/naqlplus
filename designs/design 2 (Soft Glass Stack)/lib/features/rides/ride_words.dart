import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/l10n/app_localizations.dart';
import '../../data/models/ride.dart';
import '../../data/repositories/ride_repository.dart';
import '../../data/repositories/wallet_repository.dart';

(IconData, String, String) kindWords(
  AppLocalizations l10n,
  RideKind kind,
) => switch (kind) {
  RideKind.shared => (LucideIcons.users, l10n.kindShared, l10n.kindSharedBody),
  RideKind.taxi => (LucideIcons.carTaxiFront, l10n.kindTaxi, l10n.kindTaxiBody),
  RideKind.comfort => (LucideIcons.car, l10n.kindComfort, l10n.kindComfortBody),
  RideKind.van => (LucideIcons.van, l10n.kindVan, l10n.kindVanBody),
};

String payWords(AppLocalizations l10n, PayWith payWith) => switch (payWith) {
  PayWith.cash => l10n.payCash,
  PayWith.wallet => l10n.payWallet,
  PayWith.card => l10n.payCard,
};

/// Every refusal of the ride and wallet services, in words.
String rideProblem(AppLocalizations l10n, Object error) => switch (error) {
  WalletException(:final problem) => switch (problem) {
    WalletProblem.notEnough => l10n.noBalance,
    WalletProblem.noCard => l10n.noCard,
    WalletProblem.unknownPromo => l10n.promoUnknown,
    WalletProblem.usedPromo => l10n.promoUsed,
  },
  RideInProgress() => l10n.rideBusy,
  RideStarted() => l10n.rideStarted,
  _ => l10n.errorGeneral,
};

extension RideWords on BuildContext {
  String rideRoute(Ride ride) => routeName(ride.request.from, ride.request.to);

  String formatMoment(DateTime time) =>
      '${formatDay(time)}$comma${formatTime(time)}';
}

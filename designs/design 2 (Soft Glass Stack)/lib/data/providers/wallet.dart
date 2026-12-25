import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/wallet.dart';
import 'session.dart';
import 'sources.dart';

final walletProvider = StreamProvider<Wallet>((ref) {
  final username = ref.watch(usernameProvider);
  if (username == null) return Stream.value(const Wallet());
  return ref.watch(walletRepositoryProvider).walletOf(username);
});

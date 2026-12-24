import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/theme_mode.dart';

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

/// Follows the phone's language until the user picks one.
class LocaleNotifier extends Notifier<Locale?> {
  static const _key = 'language';

  /// Each language in its own words, so anyone can find theirs.
  static const languages = {'ar': 'العربية', 'fr': 'Français', 'en': 'English'};

  @override
  Locale? build() {
    // Algeria writes numbers as 0123, also in Arabic.
    DateFormat.useNativeDigitsByDefaultFor('ar', false);
    final saved = ref.watch(sharedPreferencesProvider).getString(_key);
    return languages.containsKey(saved) ? Locale(saved!) : null;
  }

  Future<void> choose(String language) async {
    state = Locale(language);
    await ref.read(sharedPreferencesProvider).setString(_key, language);
  }
}

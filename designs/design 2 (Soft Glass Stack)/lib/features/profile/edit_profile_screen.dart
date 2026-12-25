import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass_page.dart';
import '../../data/providers.dart';

import '../../data/models/passenger.dart';
import '../auth/auth_form.dart';

/// Changes the name and phone. The username stays, because it is the login.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(
    text: ref.read(sessionProvider)?.name,
  );
  late final _phone = TextEditingController(
    text: ref.read(sessionProvider)?.phone,
  );
  var _isBusy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isBusy || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isBusy = true;
      _error = null;
    });
    final l10n = context.l10n;
    try {
      await ref
          .read(sessionProvider.notifier)
          .update(
            Passenger(
              name: _name.text.trim(),
              username: ref.read(usernameProvider)!,
              phone: cleanPhone(_phone.text),
            ),
          );
      if (!mounted) return;
      context.showMessage(l10n.saved);
      context.pop();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = authMessage(l10n, error));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: _form,
      child: GlassPage(
        children: [
          GlassPanel(
            child: Column(
              children: [
                Text(
                  l10n.editProfile,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _name,
                  validator: (value) =>
                      isName(value ?? '') ? null : l10n.errorName,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.nameField,
                    errorMaxLines: 3,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phone,
                  textDirection: TextDirection.ltr,
                  validator: (value) =>
                      isAlgerianMobile(value ?? '') ? null : l10n.errorPhone,
                  keyboardType: TextInputType.phone,
                  onFieldSubmitted: (_) => _save(),
                  decoration: InputDecoration(
                    labelText: l10n.phoneField,
                    errorMaxLines: 3,
                  ),
                ),
                AuthError(_error),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: BusyButton(
                    label: l10n.save,
                    isBusy: _isBusy,
                    onPressed: _save,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

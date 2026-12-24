import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/name_text.dart';
import '../../data/models/passenger.dart';
import '../../data/providers.dart';
import 'auth_form.dart';

/// The title greets the passenger with the name they are typing.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _username = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  var _isBusy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isBusy || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isBusy = true;
      _error = null;
    });
    try {
      await ref
          .read(sessionProvider.notifier)
          .register(
            Passenger(
              name: _name.text.trim(),
              username: _username.text.trim().toLowerCase(),
              phone: cleanPhone(_phone.text),
            ),
            _password.text,
          );
      TextInput.finishAutofillContext();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = authMessage(context.l10n, error));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: _form,
      child: AuthFrame(
        children: [
          ListenableBuilder(
            listenable: _name,
            builder: (context, _) {
              final typed = _name.text.trim();
              return NameText(
                l10n.welcomeName,
                name: typed.isEmpty ? l10n.yourNameHere : typed,
              );
            },
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _name,
            validator: (value) {
              final length = (value ?? '').trim().length;
              return length < 2 || length > 24 ? l10n.errorName : null;
            },
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.givenName],
            decoration: InputDecoration(
              labelText: l10n.nameField,
              errorMaxLines: 3,
            ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _username,
            textDirection: TextDirection.ltr,
            validator: (value) =>
                RegExp(r'^[a-zA-Z0-9._]{3,20}$').hasMatch((value ?? '').trim())
                ? null
                : l10n.errorUsername,
            autocorrect: false,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newUsername],
            decoration: InputDecoration(
              labelText: l10n.usernameField,
              prefixText: '@',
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
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.telephoneNumber],
            decoration: InputDecoration(
              labelText: l10n.phoneField,
              hintText: l10n.phoneHint,
              errorMaxLines: 3,
            ),
          ),
          const SizedBox(height: 14),
          PasswordField(
            controller: _password,
            isNew: true,
            validator: (value) =>
                (value ?? '').length < 8 ? l10n.errorPassword : null,
            onSubmitted: _submit,
          ),
          AuthError(_error),
          const SizedBox(height: 22),
          BusyButton(
            label: l10n.createAccount,
            isBusy: _isBusy,
            onPressed: _submit,
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: _isBusy ? null : () => context.go('/login'),
            child: Text(l10n.haveAccount, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

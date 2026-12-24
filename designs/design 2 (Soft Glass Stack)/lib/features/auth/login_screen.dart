import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../data/fake/fake_auth_repository.dart';
import '../../data/providers.dart';
import 'auth_form.dart';

/// The first screen. The router moves on by itself after a successful login.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _login = TextEditingController();
  final _password = TextEditingController();
  var _isBusy = false;
  String? _error;

  @override
  void dispose() {
    _login.dispose();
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
    final typed = _login.text.trim();
    try {
      await ref
          .read(sessionProvider.notifier)
          .logIn(
            isAlgerianMobile(typed) ? cleanPhone(typed) : typed.toLowerCase(),
            _password.text,
          );
      TextInput.finishAutofillContext();
    } on Exception catch (error) {
      if (mounted) setState(() => _error = authMessage(context.l10n, error));
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _useDemo() {
    _login.text = FakeAuthRepository.demoPassenger.username;
    _password.text = FakeAuthRepository.demoPassword;
    _submit();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    String? required(String? value) =>
        value == null || value.trim().isEmpty ? l10n.errorRequired : null;
    return Form(
      key: _form,
      child: AuthFrame(
        children: [
          Text(
            l10n.logInTitle,
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.logInBody,
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _login,
            validator: required,
            autocorrect: false,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username],
            decoration: InputDecoration(labelText: l10n.loginField),
          ),
          const SizedBox(height: 14),
          PasswordField(
            controller: _password,
            validator: required,
            onSubmitted: _submit,
          ),
          AuthError(_error),
          const SizedBox(height: 22),
          BusyButton(label: l10n.logIn, isBusy: _isBusy, onPressed: _submit),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: _isBusy ? null : _useDemo,
            child: Text(l10n.useDemo, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: _isBusy ? null : () => context.push('/register'),
            child: Text(l10n.noAccount, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

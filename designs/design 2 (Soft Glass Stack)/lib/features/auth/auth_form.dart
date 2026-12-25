import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/photo_background.dart';
import '../../data/repositories/auth_repository.dart';

/// The frame of Log in and Create account: glass resting at the bottom of the
/// view, which moves up when the keyboard opens.
class AuthFrame extends StatelessWidget {
  const AuthFrame({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: PhotoBackground(
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              pageInset(context, width: 460),
              20,
              pageInset(context, width: 460),
              12,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                // Android can report a height of zero on the first frame.
                minHeight: (constraints.maxHeight - 32).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GlassPanel(
                    child: AutofillGroup(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.controller,
    required this.validator,
    required this.onSubmitted,
    this.isNew = false,
    super.key,
  });

  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final VoidCallback onSubmitted;
  final bool isNew;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  var _hidden = true;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    validator: widget.validator,
    obscureText: _hidden,
    autocorrect: false,
    enableSuggestions: false,
    textInputAction: TextInputAction.done,
    autofillHints: [
      widget.isNew ? AutofillHints.newPassword : AutofillHints.password,
    ],
    onFieldSubmitted: (_) => widget.onSubmitted(),
    decoration: InputDecoration(
      labelText: context.l10n.password,
      helperText: widget.isNew ? context.l10n.passwordHelp : null,
      errorMaxLines: 3,
      suffixIcon: IconButton(
        onPressed: () => setState(() => _hidden = !_hidden),
        tooltip: _hidden
            ? context.l10n.showPassword
            : context.l10n.hidePassword,
        icon: Icon(_hidden ? LucideIcons.eye : LucideIcons.eyeOff, size: 20),
      ),
    ),
  );
}

/// The answer from the server when it refuses, above the button.
class AuthError extends StatelessWidget {
  const AuthError(this.message, {super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    if (message == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Semantics(
        liveRegion: true,
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.error,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

String authMessage(AppLocalizations l10n, Object error) => switch (error) {
  AuthException(problem: AuthProblem.wrongLogin) => l10n.errorWrongLogin,
  AuthException(problem: AuthProblem.usernameTaken) => l10n.errorUsernameTaken,
  AuthException(problem: AuthProblem.phoneTaken) => l10n.errorPhoneTaken,
  _ => l10n.errorGeneral,
};

/// Turns "+213 550 12 34 56" into "0550123456".
String cleanPhone(String value) => value
    .replaceAll(RegExp(r'[\s.-]'), '')
    .replaceFirst(RegExp(r'^(\+|00)213'), '0');

bool isAlgerianMobile(String value) =>
    RegExp(r'^0[567]\d{8}$').hasMatch(cleanPhone(value));

bool isName(String value) => switch (value.trim().length) {
  >= 2 && <= 24 => true,
  _ => false,
};

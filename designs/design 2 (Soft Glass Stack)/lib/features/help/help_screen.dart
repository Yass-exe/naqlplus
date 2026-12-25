import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/busy_button.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/page_title.dart';
import '../../data/providers.dart';

import '../../data/models/notice.dart';

/// Common questions, then a way to report a problem.
class HelpScreen extends ConsumerStatefulWidget {
  const HelpScreen({super.key});

  @override
  ConsumerState<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends ConsumerState<HelpScreen> {
  static const _shortest = 10;
  final _report = TextEditingController();
  String? _problem;
  var _isBusy = false;

  @override
  void dispose() {
    _report.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final message = _report.text.trim();
    if (message.length < _shortest) {
      setState(() => _problem = l10n.reportShort);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _isBusy = true;
      _problem = null;
    });
    try {
      final code = await ref
          .read(helpRepositoryProvider)
          .report(ref.read(usernameProvider)!, message);
      if (!mounted) return;
      ref
          .read(noticesProvider.notifier)
          .add(NoticeKind.helpSent, path: '/help', detail: code);
      _report.clear();
      context.showMessage(l10n.reportSent(code));
    } on Exception {
      if (mounted) setState(() => _problem = l10n.errorGeneral);
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return GlassPage(
      children: [
        PageTitle(l10n.help, body: l10n.helpBody),
        const SizedBox(height: 16),
        Glass(
          radius: 36,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                for (final (question, answer) in [
                  (l10n.q1, l10n.a1),
                  (l10n.q2, l10n.a2),
                  (l10n.q3, l10n.a3),
                  (l10n.q4, l10n.a4),
                ])
                  ExpansionTile(
                    title: Text(question, style: text.titleMedium),
                    shape: const Border(),
                    tilePadding: const EdgeInsets.symmetric(horizontal: 24),
                    childrenPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                    children: [Text(answer, style: text.bodyLarge)],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          child: Column(
            children: [
              Text(
                l10n.reportTitle,
                style: text.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _report,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(
                  labelText: l10n.reportField,
                  alignLabelWithHint: true,
                  errorText: _problem,
                  errorMaxLines: 3,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: BusyButton(
                  label: l10n.send,
                  isBusy: _isBusy,
                  onPressed: _send,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_sheet.dart';
import '../../data/models/ride.dart';
import '../../data/providers.dart';

Future<void> showChat(BuildContext context, String rideId) =>
    showGlassSheet(context, child: _Chat(rideId));

class _Chat extends ConsumerStatefulWidget {
  const _Chat(this.rideId);

  final String rideId;

  @override
  ConsumerState<_Chat> createState() => _ChatState();
}

class _ChatState extends ConsumerState<_Chat> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _send(String message) {
    if (message.trim().isEmpty) return;
    ref.read(rideRepositoryProvider).sendMessage(widget.rideId, message.trim());
    _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final ride = ref.watch(rideProvider(widget.rideId)).value;
    if (ride == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.chatWith(ride.driver?.name ?? ''),
          style: text.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 18),
        if (ride.messages.isEmpty)
          Text(
            l10n.chatEmpty,
            style: text.bodyLarge,
            textAlign: TextAlign.center,
          ),
        for (final message in ride.messages) _Bubble(message),
        const SizedBox(height: 16),
        if (!ride.status.isOver) ...[
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final quick in [
                l10n.quickComing,
                l10n.quickWhere,
                l10n.quickWait,
              ])
                ActionChip(label: Text(quick), onPressed: () => _send(quick)),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _text,
            textInputAction: TextInputAction.send,
            onSubmitted: _send,
            decoration: InputDecoration(
              labelText: l10n.chatHint,
              suffixIcon: IconButton(
                onPressed: () => _send(_text.text),
                tooltip: l10n.send,
                icon: const Icon(LucideIcons.send, size: 20),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble(this.message);

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final words = switch (message.reply) {
      null => message.text!,
      DriverReply.ok => l10n.replyOk,
      DriverReply.twoMinutes => l10n.replyTwo,
      DriverReply.here => l10n.replyHere,
    };
    return Align(
      alignment: message.isMine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: message.isMine ? colors.primary : colors.surfaceContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          words,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: message.isMine ? colors.onPrimary : colors.onSurface,
          ),
        ),
      ),
    );
  }
}

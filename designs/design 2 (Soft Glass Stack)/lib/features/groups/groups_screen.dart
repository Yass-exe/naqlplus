import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/page_title.dart';
import '../../data/providers.dart';

import '../rides/ride_words.dart';

/// Every group trip the passenger asked for.
class GroupsScreen extends ConsumerWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final requests = ref.watch(groupsProvider).value ?? const [];
    return GlassPage(
      children: [
        PageTitle(l10n.groups, body: l10n.groupBody),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => context.go('/groups/new'),
          child: Text(l10n.groupNew),
        ),
        const SizedBox(height: 16),
        Glass(
          radius: 36,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(
              children: [
                if (requests.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(l10n.groupsEmpty, style: text.bodyLarge),
                  ),
                for (final request in requests)
                  InkWell(
                    onTap: () => context.go('/groups/${request.id}'),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.routeName(request.from, request.to),
                                  style: text.titleMedium,
                                ),
                                Text(
                                  '${context.formatMoment(request.departure)}'
                                  '${context.comma}'
                                  '${request.isCanceled
                                      ? l10n.canceled
                                      : request.accepted == null
                                      ? l10n.offersCount(request.offers.length)
                                      : l10n.offerAccepted}',
                                  style: text.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          const ForwardIcon(),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

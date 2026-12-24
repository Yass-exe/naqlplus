import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../core/widgets/forward_icon.dart';
import '../../core/widgets/glass.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/page_title.dart';
import '../../data/providers.dart';

/// The places the passenger goes most. One tap fills in the search.
class DestinationsScreen extends ConsumerWidget {
  const DestinationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final destinations = ref.watch(frequentDestinationsProvider);
    return GlassPage(
      children: [
        PageTitle(
          l10n.menuFrequent,
          body: destinations.value?.isEmpty ?? false
              ? l10n.frequentEmpty
              : l10n.frequentBody,
        ),
        const SizedBox(height: 20),
        switch (destinations) {
          AsyncValue(value: []) => const SizedBox.shrink(),
          AsyncValue(value: final places?) => Glass(
            radius: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                children: [
                  for (final place in places)
                    InkWell(
                      onTap: () async {
                        await ref.read(searchProvider.future);
                        ref
                            .read(searchProvider.notifier)
                            .choose(from: place.from, to: place.to);
                        if (context.mounted) await context.push('/search');
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 26,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    context.stopName(place.to),
                                    style: text.titleLarge,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.frequentDetail(
                                      l10n.travelTrips(place.trips),
                                      context.stopName(place.from),
                                    ),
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
          AsyncError() => GlassPanel(
            child: LoadError(onRetry: () => ref.invalidate(bookingsProvider)),
          ),
          _ => const GlassPanel(
            child: Center(child: CircularProgressIndicator()),
          ),
        },
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/formatting.dart';
import '../../core/widgets/glass_page.dart';
import '../../core/widgets/load_error.dart';
import '../../core/widgets/page_title.dart';
import '../../core/widgets/trip_stack.dart';
import '../../data/providers.dart';

/// The buses saved with the heart, each on its next departure.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final trips = ref.watch(favoriteTripsProvider);
    if (trips.value case [] when !trips.isLoading) {
      return GlassPage(
        viewShare: 0.2,
        children: [
          PageTitle(l10n.favoritesEmptyTitle, body: l10n.favoritesEmptyBody),
        ],
      );
    }
    return GlassPage(
      viewShare: 0.06,
      children: [
        PageTitle(l10n.menuFavorites, body: l10n.favoritesBody),
        const SizedBox(height: 20),
        switch (trips) {
          AsyncValue(value: final trips?) => TripStack(
            cards: [for (final trip in trips) (trip: trip, booking: null)],
            onSee: (card) => context.push('/trips/${card.trip.id}'),
          ),
          AsyncError() => GlassPanel(
            child: LoadError(
              onRetry: () => ref.invalidate(favoriteTripsProvider),
            ),
          ),
          _ => Skeletonizer.zone(
            child: Bone(height: 460, borderRadius: BorderRadius.circular(36)),
          ),
        },
      ],
    );
  }
}

/// The heart on a trip page.
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({
    required this.lineId,
    required this.onToggle,
    super.key,
  });

  final String lineId;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider).value;
    final isSaved = favorites?.any((trip) => trip.lineId == lineId) ?? false;
    return IconButton(
      onPressed: favorites == null ? null : onToggle,
      isSelected: isSaved,
      tooltip: isSaved ? context.l10n.removeFavorite : context.l10n.addFavorite,
      icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
    );
  }
}

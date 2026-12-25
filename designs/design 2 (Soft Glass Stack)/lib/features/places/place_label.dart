import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/formatting.dart';
import '../../data/models/saved_place.dart';

IconData placeIcon(PlaceLabel label) => switch (label) {
  PlaceLabel.home => LucideIcons.house,
  PlaceLabel.work => LucideIcons.briefcase,
  PlaceLabel.other => LucideIcons.star,
};

/// "Home" and "Work", or the name of the place itself.
String placeName(BuildContext context, SavedPlace place) =>
    switch (place.label) {
      PlaceLabel.home => context.l10n.placeHome,
      PlaceLabel.work => context.l10n.placeWork,
      PlaceLabel.other => context.stopName(place.stop),
    };

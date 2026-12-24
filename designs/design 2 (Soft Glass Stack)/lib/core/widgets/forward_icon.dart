import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Points to the next page: right, or left in Arabic.
class ForwardIcon extends StatelessWidget {
  const ForwardIcon({super.key});

  @override
  Widget build(BuildContext context) => Icon(
    Directionality.of(context) == TextDirection.rtl
        ? LucideIcons.chevronLeft
        : LucideIcons.chevronRight,
    size: 20,
  );
}

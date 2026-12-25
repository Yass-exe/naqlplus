import 'package:material_ui/material_ui.dart';

import 'glass.dart';

/// Opens a glass sheet from the bottom that stays above the keyboard.
Future<T?> showGlassSheet<T>(BuildContext context, {required Widget child}) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      constraints: BoxConstraints(
        maxWidth: 560,
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          12,
          0,
          12,
          12 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Glass(
          radius: 36,
          fill: Theme.of(context).colorScheme.surfaceContainerLowest
              .withValues(alpha: 0.9),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        ),
      ),
    );

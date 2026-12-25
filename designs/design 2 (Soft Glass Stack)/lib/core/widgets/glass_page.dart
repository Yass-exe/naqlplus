import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'glass.dart';
import 'photo_background.dart';

/// Space at the sides. On a wide browser window the content stays in a column
/// of at most [width], in the middle.
double pageInset(BuildContext context, {double width = 560}) =>
    max(20, (MediaQuery.sizeOf(context).width - width) / 2);

/// The frame of every inner page: the view, a back button, then glass.
class GlassPage extends StatelessWidget {
  const GlassPage({
    required this.children,
    this.viewShare = 0.11,
    this.bottomBar,
    this.action,
    super.key,
  });

  final List<Widget> children;

  /// Part of the screen height left clear above the glass.
  final double viewShare;

  /// Stays in reach of the thumb while the page scrolls.
  final Widget? bottomBar;

  /// A button opposite the back button.
  final Widget? action;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: PhotoBackground(
      child: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.fromLTRB(
            pageInset(context),
            MediaQuery.paddingOf(context).top + 8,
            pageInset(context),
            MediaQuery.paddingOf(context).bottom + 20,
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Glass(
                  child: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    icon: const BackButtonIcon(),
                  ),
                ),
                if (action case final action?) Glass(child: action),
              ],
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * viewShare),
            ...children,
          ],
        ),
      ),
    ),
    bottomNavigationBar: bottomBar == null
        ? null
        : SafeArea(
            minimum: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: pageInset(context)),
              child: Glass(
                radius: 38,
                fill: Theme.of(context).colorScheme.surfaceContainerLowest
                    .withValues(alpha: 0.85),
                child: bottomBar!,
              ),
            ),
          ),
  );
}

/// A large panel with the usual rounding and space inside.
class GlassPanel extends StatelessWidget {
  const GlassPanel({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Glass(
    radius: 36,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );
}

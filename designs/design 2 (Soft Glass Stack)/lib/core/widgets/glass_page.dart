import 'package:material_ui/material_ui.dart';

import 'glass.dart';
import 'photo_background.dart';

/// The frame of every inner page: the view, a back button, then glass.
class GlassPage extends StatelessWidget {
  const GlassPage({
    required this.children,
    this.viewShare = 0.11,
    this.bottomBar,
    this.onBack,
    super.key,
  });

  final List<Widget> children;

  /// Part of the screen height left clear above the glass.
  final double viewShare;

  /// Stays in reach of the thumb while the page scrolls.
  final Widget? bottomBar;

  /// Replaces the normal way back.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: PhotoBackground(
      child: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.paddingOf(context).top + 8,
            20,
            MediaQuery.paddingOf(context).bottom + 20,
          ),
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Glass(
                child: IconButton(
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: const BackButtonIcon(),
                ),
              ),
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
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

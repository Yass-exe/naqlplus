import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../formatting.dart';
import 'glass.dart';

/// A stack of cards. Swipe the top one away, or use the button, to see the
/// next. After the last card, the first one comes back.
class SwipeDeck extends StatefulWidget {
  const SwipeDeck({
    required this.count,
    required this.itemBuilder,
    this.onChanged,
    super.key,
  });

  final int count;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final ValueChanged<int>? onChanged;

  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck>
    with SingleTickerProviderStateMixin {
  late final _drag = AnimationController.unbounded(vsync: this);
  var _index = 0;

  // Known once the deck is on screen, which is before anyone can drag it.
  double get _width {
    final box = context.findRenderObject() as RenderBox?;
    return box != null && box.hasSize && box.size.width > 0
        ? box.size.width
        : 1;
  }

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  Future<void> _next({double direction = -1}) async {
    if (widget.count < 2 || _drag.isAnimating) return;
    if (!MediaQuery.disableAnimationsOf(context)) {
      await _drag.animateTo(
        direction * _width * 1.3,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
      if (!mounted) return;
    }
    setState(() => _index = (_index + 1) % widget.count);
    _drag.value = 0;
    widget.onChanged?.call(_index);
  }

  void _release(DragEndDetails details) {
    final speed = details.primaryVelocity ?? 0;
    if (_drag.value.abs() > _width * 0.3 || speed.abs() > 700) {
      _next(direction: _drag.value.sign);
    } else {
      _drag.animateTo(
        0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final behind = (widget.count - 1).clamp(0, 2);
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onHorizontalDragUpdate: (details) {
              if (!_drag.isAnimating) _drag.value += details.delta.dx;
            },
            onHorizontalDragEnd: _release,
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.0 * behind),
              child: AnimatedBuilder(
                animation: _drag,
                builder: (context, _) => Stack(
                  fit: StackFit.expand,
                  clipBehavior: Clip.none,
                  children: [
                    for (var depth = behind; depth >= 0; depth--)
                      _placed(context, depth),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Glass(
          radius: 16,
          child: InkWell(
            onTap: _next,
            child: Tooltip(
              message: context.l10n.nextCard,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l10n.cardPosition(_index + 1, widget.count),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const Icon(LucideIcons.layers, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _placed(BuildContext context, int depth) {
    final item = (_index + depth) % widget.count;
    final card = SizedBox(
      width: double.infinity,
      child: widget.itemBuilder(context, item),
    );
    if (depth == 0) {
      return Transform.translate(
        key: ValueKey(item),
        offset: Offset(_drag.value, 0),
        child: Transform.rotate(
          angle: _drag.value / _width * 0.08,
          child: card,
        ),
      );
    }
    // Cards behind move up as the top card leaves.
    final place = depth - (_drag.value.abs() / _width).clamp(0.0, 1.0);
    return Transform.translate(
      key: ValueKey(item),
      offset: Offset(0, 10 * place),
      child: Transform.scale(
        scale: 1 - 0.06 * place,
        alignment: Alignment.bottomCenter,
        child: ExcludeSemantics(child: IgnorePointer(child: card)),
      ),
    );
  }
}

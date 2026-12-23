import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Takes less height than its child, so the next card slides over its end.
class Overlap extends SingleChildRenderObjectWidget {
  const Overlap({required this.by, required super.child, super.key});

  final double by;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderOverlap(by);

  @override
  void updateRenderObject(BuildContext context, RenderOverlap renderObject) =>
      renderObject.by = by;
}

class RenderOverlap extends RenderProxyBox {
  RenderOverlap(this._by);

  double _by;
  set by(double value) {
    if (value == _by) return;
    _by = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    child!.layout(constraints, parentUsesSize: true);
    size = constraints.constrain(
      Size(child!.size.width, child!.size.height - _by),
    );
  }
}

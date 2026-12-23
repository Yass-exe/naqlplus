import 'package:material_ui/material_ui.dart';

/// A piece of a ticket. Torn sides have a bite out of each corner, and two
/// torn sides placed together make the punched holes of a real ticket.
class TicketPaper extends StatelessWidget {
  const TicketPaper({
    required this.child,
    this.tornTop = false,
    this.tornBottom = false,
    super.key,
  });

  final Widget child;
  final bool tornTop;
  final bool tornBottom;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLowest,
      clipBehavior: Clip.antiAlias,
      shape: _TicketShape(
        tornTop: tornTop,
        tornBottom: tornBottom,
        line: colors.outlineVariant,
      ),
      child: child,
    );
  }
}

class _TicketShape extends ShapeBorder {
  const _TicketShape({
    required this.tornTop,
    required this.tornBottom,
    required this.line,
  });

  static const _corner = 24.0;
  static const _bite = 13.0;

  final bool tornTop;
  final bool tornBottom;
  final Color line;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  /// With [openTears], torn sides are left undrawn, for the outline.
  Path _path(Rect r, {bool openTears = false}) {
    final top = tornTop ? _bite : _corner;
    final bottom = tornBottom ? _bite : _corner;
    final path = Path()..moveTo(r.left, r.top + top);
    void corner(double x, double y, double size, {required bool torn}) =>
        path.arcToPoint(
          Offset(x, y),
          radius: Radius.circular(size),
          clockwise: !torn,
        );
    void side(double x, double y, {required bool torn}) =>
        openTears && torn ? path.moveTo(x, y) : path.lineTo(x, y);

    corner(r.left + top, r.top, top, torn: tornTop);
    side(r.right - top, r.top, torn: tornTop);
    corner(r.right, r.top + top, top, torn: tornTop);
    path.lineTo(r.right, r.bottom - bottom);
    corner(r.right - bottom, r.bottom, bottom, torn: tornBottom);
    side(r.left + bottom, r.bottom, torn: tornBottom);
    corner(r.left, r.bottom - bottom, bottom, torn: tornBottom);
    path.lineTo(r.left, r.top + top);
    return path;
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final pen = Paint()
      ..color = line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawPath(_path(rect, openTears: true), pen);
    if (!tornTop) return;
    // The perforation where the stub tears off.
    pen
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var x = rect.left + 22; x < rect.right - 22; x += 10) {
      canvas.drawLine(Offset(x, rect.top), Offset(x + 4, rect.top), pen);
    }
  }

  @override
  ShapeBorder scale(double t) => this;

  @override
  bool operator ==(Object other) =>
      other is _TicketShape &&
      other.tornTop == tornTop &&
      other.tornBottom == tornBottom &&
      other.line == line;

  @override
  int get hashCode => Object.hash(tornTop, tornBottom, line);
}

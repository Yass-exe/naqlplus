/// How fast the demo lives. Tests make it faster.
class DemoPace {
  const DemoPace({
    this.searching = const Duration(seconds: 4),
    this.approach = const Duration(seconds: 16),
    this.waiting = const Duration(seconds: 6),
    this.riding = const Duration(seconds: 24),
    this.answer = const Duration(seconds: 2),
  });

  const DemoPace.all(Duration step)
    : searching = step,
      approach = step,
      waiting = step,
      riding = step,
      answer = step;

  final Duration searching;
  final Duration approach;
  final Duration waiting;
  final Duration riding;

  /// Replies, offers and approvals.
  final Duration answer;
}

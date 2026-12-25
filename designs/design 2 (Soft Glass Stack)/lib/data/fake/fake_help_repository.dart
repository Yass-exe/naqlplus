import '../repositories/help_repository.dart';

class FakeHelpRepository implements HelpRepository {
  FakeHelpRepository({this.delay = const Duration(milliseconds: 500)});

  final Duration delay;
  final _reports = <(String, String)>[];

  @override
  Future<String> report(String username, String message) async {
    await Future<void>.delayed(delay);
    _reports.add((username, message));
    return 'H-${100 + _reports.length}';
  }
}

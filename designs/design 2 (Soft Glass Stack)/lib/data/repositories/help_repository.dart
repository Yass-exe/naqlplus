abstract interface class HelpRepository {
  /// Returns the number of the new report.
  Future<String> report(String username, String message);
}

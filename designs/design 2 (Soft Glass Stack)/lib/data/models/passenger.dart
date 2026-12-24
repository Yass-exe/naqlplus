/// The person using the app.
class Passenger {
  const Passenger({
    required this.name,
    required this.username,
    required this.phone,
  });

  final String name;
  final String username;

  /// Ten digits, such as 0550123456.
  final String phone;
}

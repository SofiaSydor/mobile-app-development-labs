/// Registered user of the application (the password is never exposed).
class AppUser {
  /// Creates a user.
  const AppUser({required this.name, required this.email});

  /// Name of the user.
  final String name;

  /// E-mail of the user, it is also the login.
  final String email;
}

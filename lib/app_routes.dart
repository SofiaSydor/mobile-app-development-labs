import 'package:material_ui/material_ui.dart';

/// Names of the routes and a helper for navigation between screens.
abstract final class AppRoutes {
  /// Login screen (the first screen of the app).
  static const String login = '/';

  /// Registration screen.
  static const String register = '/register';

  /// Main dashboard with the devices.
  static const String dashboard = '/dashboard';

  /// User profile screen.
  static const String profile = '/profile';

  /// Opens [route] and removes all previous screens from the stack.
  static void replaceAll(BuildContext context, String route) {
    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      route,
      (Route<dynamic> previous) => false,
    );
  }
}

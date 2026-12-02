import 'package:lab_01/app_routes.dart';
import 'package:lab_01/screens/dashboard_screen.dart';
import 'package:lab_01/screens/login_screen.dart';
import 'package:lab_01/screens/registration_screen.dart';
import 'package:lab_01/screens/user_profile_screen.dart';
import 'package:lab_01/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Entry point of the application.
void main() {
  runApp(const MyApp());
}

/// Root widget: sets the theme and the named routes.
class MyApp extends StatelessWidget {
  /// Creates the root widget.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatFeeder',
      theme: AppTheme.light(),
      initialRoute: AppRoutes.login,
      routes: <String, WidgetBuilder>{
        AppRoutes.login: (BuildContext context) => const LoginScreen(),
        AppRoutes.register: (BuildContext context) =>
            const RegistrationScreen(),
        AppRoutes.dashboard: (BuildContext context) => const DashboardScreen(),
        AppRoutes.profile: (BuildContext context) => const UserProfileScreen(),
      },
    );
  }
}

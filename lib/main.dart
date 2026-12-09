import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/data/local_auth_repository.dart';
import 'package:lab_01/data/local_schedule_repository.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/features/auth/login_screen.dart';
import 'package:lab_01/features/auth/registration_screen.dart';
import 'package:lab_01/features/dashboard/dashboard_screen.dart';
import 'package:lab_01/features/profile/user_profile_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Entry point: the only place that knows the concrete storage.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferencesAsync prefs = SharedPreferencesAsync();
  final IAuthRepository authRepository = LocalAuthRepository(prefs);
  final IScheduleRepository scheduleRepository = LocalScheduleRepository(
    prefs,
  );
  final AppUser? user = await authRepository.currentUser();
  runApp(
    MyApp(
      authRepository: authRepository,
      scheduleRepository: scheduleRepository,
      initialRoute: user == null ? AppRoutes.login : AppRoutes.dashboard,
    ),
  );
}

/// Root widget: sets the theme and the named routes.
class MyApp extends StatelessWidget {
  /// Creates the root widget.
  const MyApp({
    required this.authRepository,
    required this.scheduleRepository,
    required this.initialRoute,
    super.key,
  });

  /// Contract for authorization.
  final IAuthRepository authRepository;

  /// Contract for the feeding schedule.
  final IScheduleRepository scheduleRepository;

  /// Screen that is opened first.
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatFeeder',
      theme: AppTheme.light(),
      initialRoute: initialRoute,
      routes: <String, WidgetBuilder>{
        AppRoutes.login: (BuildContext context) =>
            LoginScreen(authRepository: authRepository),
        AppRoutes.register: (BuildContext context) =>
            RegistrationScreen(authRepository: authRepository),
        AppRoutes.dashboard: (BuildContext context) =>
            DashboardScreen(scheduleRepository: scheduleRepository),
        AppRoutes.profile: (BuildContext context) =>
            UserProfileScreen(authRepository: authRepository),
      },
    );
  }
}

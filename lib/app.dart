import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/features/auth/login_screen.dart';
import 'package:lab_01/features/auth/registration_screen.dart';
import 'package:lab_01/features/dashboard/dashboard_screen.dart';
import 'package:lab_01/features/profile/user_profile_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget: sets the theme and the named routes.
class MyApp extends StatelessWidget {
  /// Creates the root widget.
  const MyApp({
    required this.authRepository,
    required this.scheduleRepository,
    required this.networkService,
    required this.sensorMonitor,
    required this.initialRoute,
    super.key,
  });

  /// Contract for authorization.
  final IAuthRepository authRepository;

  /// Contract for the feeding schedule.
  final IScheduleRepository scheduleRepository;

  /// Contract for the network state.
  final INetworkService networkService;

  /// Keeps the MQTT connection in line with the network state.
  final SensorMonitor sensorMonitor;

  /// Screen that is opened first.
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatFeeder',
      theme: AppTheme.light(),
      initialRoute: initialRoute,
      routes: <String, WidgetBuilder>{
        AppRoutes.login: (BuildContext context) => LoginScreen(
          authRepository: authRepository,
          networkService: networkService,
        ),
        AppRoutes.register: (BuildContext context) =>
            RegistrationScreen(authRepository: authRepository),
        AppRoutes.dashboard: (BuildContext context) => DashboardScreen(
          scheduleRepository: scheduleRepository,
          networkService: networkService,
          sensorMonitor: sensorMonitor,
        ),
        AppRoutes.profile: (BuildContext context) => UserProfileScreen(
          authRepository: authRepository,
          networkService: networkService,
        ),
      },
    );
  }
}

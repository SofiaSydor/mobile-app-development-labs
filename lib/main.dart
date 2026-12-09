import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/data/connectivity_network_service.dart';
import 'package:lab_01/data/local_auth_repository.dart';
import 'package:lab_01/data/local_schedule_repository.dart';
import 'package:lab_01/data/mqtt_sensor_service.dart';
import 'package:lab_01/data/secure_session_storage.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/repositories/session_storage.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:lab_01/features/auth/login_screen.dart';
import 'package:lab_01/features/auth/registration_screen.dart';
import 'package:lab_01/features/dashboard/dashboard_screen.dart';
import 'package:lab_01/features/profile/user_profile_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _mqttBroker = 'broker.hivemq.com';
const String _mqttTopic = 'catfeeder/sofia/temperature';

/// Entry point: the only place that knows the concrete implementations.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferencesAsync prefs = SharedPreferencesAsync();
  const ISessionStorage sessionStorage = SecureSessionStorage(
    FlutterSecureStorage(),
  );
  final IAuthRepository authRepository = LocalAuthRepository(
    prefs,
    sessionStorage,
  );
  final IScheduleRepository scheduleRepository = LocalScheduleRepository(prefs);
  final INetworkService networkService = ConnectivityNetworkService(
    Connectivity(),
  );
  final ISensorService sensorService = MqttSensorService(
    host: _mqttBroker,
    topic: _mqttTopic,
  );
  final SensorMonitor sensorMonitor = SensorMonitor(
    network: networkService,
    sensor: sensorService,
  );
  // Auto-login: the session is read from the device, no network is needed.
  final AppUser? user = await authRepository.currentUser();
  runApp(
    MyApp(
      authRepository: authRepository,
      scheduleRepository: scheduleRepository,
      networkService: networkService,
      sensorMonitor: sensorMonitor,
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

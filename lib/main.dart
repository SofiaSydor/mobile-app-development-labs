import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lab_01/app.dart';
import 'package:lab_01/core/app_config.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/data/connectivity_network_service.dart';
import 'package:lab_01/data/local_auth_repository.dart';
import 'package:lab_01/data/mqtt_sensor_service.dart';
import 'package:lab_01/data/network/api_client.dart';
import 'package:lab_01/data/offline_first_schedule_repository.dart';
import 'package:lab_01/data/plugin_flashlight_service.dart';
import 'package:lab_01/data/prefs_schedule_cache.dart';
import 'package:lab_01/data/remote_schedule_repository.dart';
import 'package:lab_01/data/secure_session_storage.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/repositories/session_storage.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  // To go back to the local schedule (lab 3) use LocalScheduleRepository.
  final IScheduleRepository scheduleRepository = OfflineFirstScheduleRepository(
    remote: RemoteScheduleRepository(ApiClient(baseUrl: AppConfig.apiBaseUrl)),
    cache: PrefsScheduleCache(prefs),
  );
  final INetworkService networkService = ConnectivityNetworkService(
    Connectivity(),
  );
  final ISensorService sensorService = MqttSensorService(
    host: AppConfig.mqttBroker,
    topic: AppConfig.mqttTopic,
  );
  final SensorMonitor sensorMonitor = SensorMonitor(
    network: networkService,
    sensor: sensorService,
  );
  // Auto-login: the session is read from the device, no network is needed.
  final AppUser? user = await authRepository.currentUser();
  runApp(
    MyApp(
      flashlightService: const PluginFlashlightService(),
      authRepository: authRepository,
      scheduleRepository: scheduleRepository,
      networkService: networkService,
      sensorMonitor: sensorMonitor,
      initialRoute: user == null ? AppRoutes.login : AppRoutes.dashboard,
    ),
  );
}

import 'package:flutter_test/flutter_test.dart';
import 'package:lab_01/app.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/data/plugin_flashlight_service.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/entities/sensor_reading.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/domain/services/sensor_service.dart';
import 'package:material_ui/material_ui.dart';

/// In-memory fakes: prove the UI depends on the contracts only.
class _FakeAuthRepository implements IAuthRepository {
  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) async => AppUser(name: name, email: email);

  @override
  Future<AppUser> login({
    required String email,
    required String password,
  }) async => AppUser(name: 'Test', email: email);

  @override
  Future<AppUser?> currentUser() async => null;

  @override
  Future<void> logout() async {}
}

class _FakeScheduleRepository implements IScheduleRepository {
  @override
  Future<List<FeedingSchedule>> getAll() async => <FeedingSchedule>[];

  @override
  Future<void> add(FeedingSchedule item) async {}

  @override
  Future<void> update(FeedingSchedule item) async {}

  @override
  Future<void> delete(String id) async {}
}

class _FakeNetworkService implements INetworkService {
  const _FakeNetworkService({required this.online});

  final bool online;

  @override
  Future<bool> isOnline() async => online;

  @override
  Stream<bool> get onStatusChanged => const Stream<bool>.empty();
}

class _FakeSensorService implements ISensorService {
  @override
  Stream<SensorReading> get readings => const Stream<SensorReading>.empty();

  @override
  Stream<SensorConnectionStatus> get statuses =>
      const Stream<SensorConnectionStatus>.empty();

  @override
  SensorConnectionStatus get status => SensorConnectionStatus.disconnected;

  @override
  Future<void> connect() async {}

  @override
  Future<void> disconnect() async {}

  @override
  Future<void> dispose() async {}
}

Widget _buildApp({required bool online}) {
  final INetworkService network = _FakeNetworkService(online: online);
  return MyApp(
    flashlightService: const PluginFlashlightService(),
    authRepository: _FakeAuthRepository(),
    scheduleRepository: _FakeScheduleRepository(),
    networkService: network,
    sensorMonitor: SensorMonitor(
      network: network,
      sensor: _FakeSensorService(),
    ),
    initialRoute: AppRoutes.login,
  );
}

void main() {
  testWidgets('empty login form shows validation errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildApp(online: true));

    await tester.tap(find.text('Увійти'));
    await tester.pump();

    expect(find.text('Введіть електронну пошту'), findsOneWidget);
    expect(find.text('Введіть пароль'), findsOneWidget);
  });

  testWidgets('login is blocked when there is no internet', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildApp(online: false));

    await tester.enterText(find.byType(TextFormField).at(0), 'a@mail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.text('Увійти'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      find.text('Немає підключення до інтернету. Вхід неможливий.'),
      findsOneWidget,
    );
    expect(find.text('Мій котик'), findsNothing);
  });
}

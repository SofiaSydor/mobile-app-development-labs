import 'package:flutter_test/flutter_test.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/main.dart';

/// In-memory fake: proves the UI depends on the contract, not on storage.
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

void main() {
  testWidgets('empty login form shows validation errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MyApp(
        authRepository: _FakeAuthRepository(),
        scheduleRepository: _FakeScheduleRepository(),
        initialRoute: AppRoutes.login,
      ),
    );

    await tester.tap(find.text('Увійти'));
    await tester.pump();

    expect(find.text('Введіть електронну пошту'), findsOneWidget);
    expect(find.text('Введіть пароль'), findsOneWidget);
  });
}

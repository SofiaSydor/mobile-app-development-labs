import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/services/flashlight_service.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/features/auth/login_screen.dart';
import 'package:lab_01/features/auth/registration_screen.dart';
import 'package:lab_01/features/dashboard/dashboard_screen.dart';
import 'package:lab_01/features/profile/user_profile_screen.dart';
import 'package:lab_01/logic/auth/auth_cubit.dart';
import 'package:lab_01/logic/flashlight/flashlight_cubit.dart';
import 'package:lab_01/logic/network/network_cubit.dart';
import 'package:lab_01/logic/schedule/schedule_cubit.dart';
import 'package:lab_01/logic/sensor/sensor_cubit.dart';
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
    required this.flashlightService,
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

  /// Flashlight used by the secret trigger.
  final IFlashlightService flashlightService;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NetworkCubit>(
      create: (_) => NetworkCubit(networkService),
      child: MaterialApp(
        title: 'CatFeeder',
        theme: AppTheme.light(),
        initialRoute: initialRoute,
        routes: <String, WidgetBuilder>{
          AppRoutes.login: (_) => _withAuth(const LoginScreen()),
          AppRoutes.register: (_) => _withAuth(const RegistrationScreen()),
          AppRoutes.profile: (_) => MultiBlocProvider(
            providers: <BlocProvider<dynamic>>[
              BlocProvider<AuthCubit>(
                create: (_) =>
                    AuthCubit(authRepository, networkService)..loadUser(),
              ),
              BlocProvider<FlashlightCubit>(
                create: (_) => FlashlightCubit(flashlightService),
              ),
            ],
            child: const UserProfileScreen(),
          ),
          AppRoutes.dashboard: (_) => MultiBlocProvider(
            providers: <BlocProvider<dynamic>>[
              BlocProvider<ScheduleCubit>(
                create: (_) => ScheduleCubit(scheduleRepository)..load(),
              ),
              BlocProvider<SensorCubit>(
                lazy: false,
                create: (_) => SensorCubit(sensorMonitor),
              ),
            ],
            child: const DashboardScreen(),
          ),
        },
      ),
    );
  }

  Widget _withAuth(Widget screen) {
    return BlocProvider<AuthCubit>(
      create: (_) => AuthCubit(authRepository, networkService),
      child: screen,
    );
  }
}

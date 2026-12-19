import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/features/common/confirm_dialog.dart';
import 'package:lab_01/features/common/network_banner.dart';
import 'package:lab_01/features/common/primary_button.dart';
import 'package:lab_01/features/common/profile_header.dart';
import 'package:lab_01/features/common/responsive_body.dart';
import 'package:lab_01/features/common/settings_tile.dart';
import 'package:lab_01/features/profile/flashlight_easter_egg.dart';
import 'package:lab_01/logic/auth/auth_cubit.dart';
import 'package:lab_01/logic/auth/auth_state.dart';
import 'package:material_ui/material_ui.dart';

/// Profile of the signed-in user with a list of settings.
class UserProfileScreen extends StatelessWidget {
  /// Creates the screen.
  const UserProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final AuthCubit cubit = context.read<AuthCubit>();
    if (await confirmLogout(context)) {
      await cubit.logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: NetworkBanner(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (BuildContext context, AuthState state) {
            if (state is AuthSignedOut) {
              AppRoutes.replaceAll(context, AppRoutes.login);
            }
          },
          builder: (BuildContext context, AuthState state) {
            return state is AuthSuccess
                ? ResponsiveBody(child: _buildContent(context, state.user))
                : const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AppUser user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.medium,
        children: <Widget>[
          FlashlightEasterEgg(
            child: ProfileHeader(name: user.name, email: user.email),
          ),
          Card(
            child: Column(
              children: <Widget>[
                const SettingsTile(
                  icon: Icons.pets,
                  title: 'Улюбленець',
                  trailing: Text('Мурчик'),
                ),
                const SettingsTile(
                  icon: Icons.notifications_outlined,
                  title: 'Сповіщення',
                  trailing: Text('Увімкнено'),
                ),
                SettingsTile(
                  icon: Icons.info_outline,
                  title: 'Про застосунок',
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'CatFeeder',
                    applicationVersion: '1.0.0',
                    applicationIcon: const Icon(Icons.pets),
                  ),
                ),
              ],
            ),
          ),
          PrimaryButton(label: 'Вийти', onPressed: () => _logout(context)),
        ],
      ),
    );
  }
}

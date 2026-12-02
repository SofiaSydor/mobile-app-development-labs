import 'package:lab_01/app_routes.dart';
import 'package:lab_01/theme/app_theme.dart';
import 'package:lab_01/widgets/primary_button.dart';
import 'package:lab_01/widgets/profile_header.dart';
import 'package:lab_01/widgets/responsive_body.dart';
import 'package:lab_01/widgets/settings_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Profile of the user with a list of settings.
class UserProfileScreen extends StatelessWidget {
  /// Creates the screen.
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: ResponsiveBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.medium,
            children: <Widget>[
              const ProfileHeader(
                name: 'Софія Сидор',
                email: 'sofia@example.com',
              ),
              const Card(
                child: Column(
                  children: <Widget>[
                    SettingsTile(
                      icon: Icons.pets,
                      title: 'Улюбленець',
                      trailing: Text('Мурчик'),
                    ),
                    SettingsTile(
                      icon: Icons.notifications_outlined,
                      title: 'Сповіщення',
                      trailing: Text('Увімкнено'),
                    ),
                    SettingsTile(
                      icon: Icons.language,
                      title: 'Мова',
                      trailing: Text('Українська'),
                    ),
                    SettingsTile(
                      icon: Icons.info_outline,
                      title: 'Про застосунок',
                    ),
                  ],
                ),
              ),
              PrimaryButton(
                label: 'Вийти',
                onPressed: () => AppRoutes.replaceAll(context, AppRoutes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

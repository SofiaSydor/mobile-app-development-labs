import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/features/common/confirm_dialog.dart';
import 'package:lab_01/features/common/network_banner.dart';
import 'package:lab_01/features/common/primary_button.dart';
import 'package:lab_01/features/common/profile_header.dart';
import 'package:lab_01/features/common/responsive_body.dart';
import 'package:lab_01/features/common/settings_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Profile of the signed-in user with a list of settings.
class UserProfileScreen extends StatefulWidget {
  /// Creates the screen.
  const UserProfileScreen({
    required this.authRepository,
    required this.networkService,
    super.key,
  });

  /// Contract for authorization, the screen does not know the storage.
  final IAuthRepository authRepository;

  /// Contract for the network state, used by the warning bar.
  final INetworkService networkService;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  AppUser? _user;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final AppUser? user = await widget.authRepository.currentUser();
    if (!mounted) {
      return;
    }
    setState(() => _user = user);
  }

  Future<void> _logout() async {
    final bool confirmed = await confirmLogout(context);
    if (!confirmed || !mounted) {
      return;
    }
    await widget.authRepository.logout();
    if (!mounted) {
      return;
    }
    AppRoutes.replaceAll(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final AppUser? user = _user;
    return Scaffold(
      appBar: AppBar(title: const Text('Профіль')),
      body: NetworkBanner(
        networkService: widget.networkService,
        child: user == null
            ? const Center(child: CircularProgressIndicator())
            : ResponsiveBody(child: _buildContent(user)),
      ),
    );
  }

  Widget _buildContent(AppUser user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.medium,
        children: <Widget>[
          ProfileHeader(name: user.name, email: user.email),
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
          PrimaryButton(label: 'Вийти', onPressed: _logout),
        ],
      ),
    );
  }
}

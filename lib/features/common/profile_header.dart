import 'package:lab_01/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar with the name and the e-mail of the user.
class ProfileHeader extends StatelessWidget {
  /// Creates the header.
  const ProfileHeader({required this.name, required this.email, super.key});

  /// Name of the user.
  final String name;

  /// E-mail of the user.
  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.small,
      children: <Widget>[
        const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        Text(name, style: Theme.of(context).textTheme.headlineSmall),
        Text(email),
      ],
    );
  }
}

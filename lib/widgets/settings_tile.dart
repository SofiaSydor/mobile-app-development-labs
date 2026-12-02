import 'package:material_ui/material_ui.dart';

/// One row of the settings list.
class SettingsTile extends StatelessWidget {
  /// Creates the row.
  const SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    super.key,
  });

  /// Icon at the start of the row.
  final IconData icon;

  /// Name of the setting.
  final String title;

  /// Widget at the end of the row, an arrow by default.
  final Widget? trailing;

  /// Called when the row is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

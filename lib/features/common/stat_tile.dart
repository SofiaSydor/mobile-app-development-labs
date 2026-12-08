import 'package:lab_01/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Card with one value (for example the number of feedings).
class StatTile extends StatelessWidget {
  /// Creates the card.
  const StatTile({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  /// Icon of the value.
  final IconData icon;

  /// Name of the value.
  final String label;

  /// The value itself, already formatted as text.
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          spacing: AppSpacing.medium,
          children: <Widget>[
            Icon(icon, size: 32, color: theme.colorScheme.primary),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(label),
                  Text(value, style: theme.textTheme.headlineSmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

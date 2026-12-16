import 'package:lab_01/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Shows an error text and a button to try again.
class ErrorView extends StatelessWidget {
  /// Creates the view.
  const ErrorView({required this.message, required this.onRetry, super.key});

  /// Text of the error for the user.
  final String message;

  /// Called when the user presses the retry button.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.medium,
          children: <Widget>[
            Icon(
              Icons.cloud_off,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            Text(message, textAlign: TextAlign.center),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Повторити'),
            ),
          ],
        ),
      ),
    );
  }
}

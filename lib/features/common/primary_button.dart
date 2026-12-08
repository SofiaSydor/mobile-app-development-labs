import 'package:material_ui/material_ui.dart';

/// Full-width filled button, shows a spinner while [isLoading] is true.
class PrimaryButton extends StatelessWidget {
  /// Creates the button.
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  /// Text on the button.
  final String label;

  /// Called when the button is pressed.
  final VoidCallback onPressed;

  /// Blocks the button and shows a spinner.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(label),
      ),
    );
  }
}

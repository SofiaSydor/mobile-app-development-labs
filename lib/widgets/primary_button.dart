import 'package:material_ui/material_ui.dart';

/// Full-width filled button for the main action of a screen.
class PrimaryButton extends StatelessWidget {
  /// Creates the button.
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  /// Text on the button.
  final String label;

  /// Called when the button is pressed.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: FilledButton(onPressed: onPressed, child: Text(label)),
    );
  }
}

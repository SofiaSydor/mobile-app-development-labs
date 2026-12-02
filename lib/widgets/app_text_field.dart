import 'package:material_ui/material_ui.dart';

/// Reusable text input with a label and a leading icon.
class AppTextField extends StatelessWidget {
  /// Creates a text field.
  const AppTextField({
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    super.key,
  });

  /// Text of the label.
  final String label;

  /// Icon at the start of the field.
  final IconData icon;

  /// Hides the typed text (for passwords).
  final bool obscureText;

  /// Type of the keyboard.
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}

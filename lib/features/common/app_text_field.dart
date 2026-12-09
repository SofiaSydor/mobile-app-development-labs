import 'package:material_ui/material_ui.dart';

/// Reusable form field with a label, a leading icon and a validator.
class AppTextField extends StatelessWidget {
  /// Creates a text field.
  const AppTextField({
    required this.label,
    required this.icon,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    super.key,
  });

  /// Text of the label.
  final String label;

  /// Icon at the start of the field.
  final IconData icon;

  /// Controller that gives access to the typed text.
  final TextEditingController controller;

  /// Returns an error text or null if the value is correct.
  final FormFieldValidator<String>? validator;

  /// Hides the typed text (for passwords).
  final bool obscureText;

  /// Type of the keyboard.
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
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

import 'package:material_ui/material_ui.dart';

/// Shows a short message at the bottom of the screen.
void showAppMessage(BuildContext context, String message) {
  final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(SnackBar(content: Text(message)));
}

import 'package:material_ui/material_ui.dart';

/// Asks the user to confirm the deletion, returns true if confirmed.
Future<bool> confirmDelete(BuildContext context, String title) {
  return _confirm(
    context,
    title: 'Видалити запис?',
    content: title,
    action: 'Видалити',
  );
}

/// Asks the user to confirm the sign out, returns true if confirmed.
Future<bool> confirmLogout(BuildContext context) {
  return _confirm(
    context,
    title: 'Вийти з акаунта?',
    content: 'Для повторного входу знадобляться пошта і пароль.',
    action: 'Вийти',
  );
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String content,
  required String action,
}) async {
  final bool? result = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Скасувати'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(action),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

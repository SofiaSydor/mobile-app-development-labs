import 'package:material_ui/material_ui.dart';

/// Asks the user to confirm the deletion, returns true if confirmed.
Future<bool> confirmDelete(BuildContext context, String title) async {
  final bool? result = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: const Text('Видалити запис?'),
        content: Text(title),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Скасувати'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Видалити'),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:material_ui/material_ui.dart';

/// Card of one feeding with the buttons "edit" and "delete".
class ScheduleTile extends StatelessWidget {
  /// Creates the card.
  const ScheduleTile({
    required this.schedule,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  /// Record to show.
  final FeedingSchedule schedule;

  /// Called when the user wants to edit the record.
  final VoidCallback onEdit;

  /// Called when the user wants to delete the record.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.schedule),
        title: Text('${schedule.time} · ${schedule.title}'),
        subtitle: Text('${schedule.grams} г'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            IconButton(
              tooltip: 'Редагувати',
              icon: const Icon(Icons.edit_outlined),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'Видалити',
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/validators/validators.dart';
import 'package:lab_01/features/common/app_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// Dialog for creating or editing a feeding, returns the new record.
class ScheduleFormDialog extends StatefulWidget {
  /// Creates the dialog, [initial] is set when a record is edited.
  const ScheduleFormDialog({this.initial, super.key});

  /// Record to edit or null for a new record.
  final FeedingSchedule? initial;

  @override
  State<ScheduleFormDialog> createState() => _ScheduleFormDialogState();
}

class _ScheduleFormDialogState extends State<ScheduleFormDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _title = TextEditingController(
    text: widget.initial?.title,
  );
  late final TextEditingController _time = TextEditingController(
    text: widget.initial?.time,
  );
  late final TextEditingController _grams = TextEditingController(
    text: widget.initial?.grams.toString(),
  );

  @override
  void dispose() {
    _title.dispose();
    _time.dispose();
    _grams.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final String id =
        widget.initial?.id ?? DateTime.now().microsecondsSinceEpoch.toString();
    Navigator.pop(
      context,
      FeedingSchedule(
        id: id,
        title: _title.text.trim(),
        time: _time.text.trim(),
        grams: int.parse(_grams.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isNew = widget.initial == null;
    return AlertDialog(
      title: Text(isNew ? 'Нове годування' : 'Редагувати годування'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.medium,
            children: <Widget>[
              AppTextField(
                label: 'Назва',
                icon: Icons.label_outline,
                controller: _title,
                validator: Validators.title,
              ),
              AppTextField(
                label: 'Час (ГГ:ХХ)',
                icon: Icons.schedule,
                controller: _time,
                validator: Validators.time,
                keyboardType: TextInputType.datetime,
              ),
              AppTextField(
                label: 'Порція, г',
                icon: Icons.scale,
                controller: _grams,
                validator: Validators.grams,
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Скасувати'),
        ),
        FilledButton(onPressed: _save, child: const Text('Зберегти')),
      ],
    );
  }
}

import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/features/common/responsive_body.dart';
import 'package:lab_01/features/common/responsive_wrap.dart';
import 'package:lab_01/features/common/section_title.dart';
import 'package:lab_01/features/dashboard/dashboard_stats.dart';
import 'package:lab_01/features/dashboard/schedule_tile.dart';
import 'package:lab_01/features/dashboard/sensor_card.dart';
import 'package:material_ui/material_ui.dart';

/// Content of the main screen when the data is loaded.
class DashboardContent extends StatelessWidget {
  /// Creates the content.
  const DashboardContent({
    required this.items,
    required this.sensorMonitor,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  /// Records of the schedule.
  final List<FeedingSchedule> items;

  /// Source of the sensor data.
  final SensorMonitor sensorMonitor;

  /// Called when the user wants to edit a record.
  final ValueChanged<FeedingSchedule> onEdit;

  /// Called when the user wants to delete a record.
  final ValueChanged<FeedingSchedule> onDelete;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBody(
      maxWidth: 1000,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.medium,
          AppSpacing.medium,
          AppSpacing.medium,
          88,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.medium,
          children: <Widget>[
            const SectionTitle('Показники'),
            DashboardStats(items: items),
            const SectionTitle('Датчик'),
            SensorCard(monitor: sensorMonitor),
            const SectionTitle('Розклад годувань'),
            if (items.isEmpty)
              const Text('Розклад порожній. Натисніть «Додати».')
            else
              ResponsiveWrap(
                children: <Widget>[
                  for (final FeedingSchedule item in items)
                    ScheduleTile(
                      schedule: item,
                      onEdit: () => onEdit(item),
                      onDelete: () => onDelete(item),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

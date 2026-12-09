import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/features/common/responsive_wrap.dart';
import 'package:lab_01/features/common/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Numbers calculated from the feeding schedule.
class DashboardStats extends StatelessWidget {
  /// Creates the block.
  const DashboardStats({required this.items, super.key});

  /// Records of the schedule.
  final List<FeedingSchedule> items;

  @override
  Widget build(BuildContext context) {
    final int total = items.fold<int>(
      0,
      (int sum, FeedingSchedule item) => sum + item.grams,
    );
    return ResponsiveWrap(
      minItemWidth: 200,
      children: <Widget>[
        StatTile(
          icon: Icons.schedule,
          label: 'Годувань у розкладі',
          value: '${items.length}',
        ),
        StatTile(
          icon: Icons.restaurant,
          label: 'Корму за добу',
          value: '$total г',
        ),
      ],
    );
  }
}

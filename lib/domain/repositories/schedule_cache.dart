import 'package:lab_01/domain/entities/feeding_schedule.dart';

/// Contract for the local copy of the schedule (the offline cache).
abstract interface class IScheduleCache {
  /// Returns the saved copy or null if nothing was saved yet.
  Future<List<FeedingSchedule>?> read();

  /// Replaces the saved copy with [items].
  Future<void> write(List<FeedingSchedule> items);
}

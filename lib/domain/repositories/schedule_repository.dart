import 'package:lab_01/domain/entities/feeding_schedule.dart';

/// Contract for CRUD operations with the feeding schedule.
abstract interface class IScheduleRepository {
  /// Returns all records sorted by time.
  Future<List<FeedingSchedule>> getAll();

  /// Saves a new record.
  Future<void> add(FeedingSchedule item);

  /// Replaces the record with the same id.
  Future<void> update(FeedingSchedule item);

  /// Removes the record with the given id.
  Future<void> delete(String id);
}

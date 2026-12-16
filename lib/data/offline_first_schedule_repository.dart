import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/domain/repositories/schedule_cache.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';

/// Offline-first schedule: the server first, the local copy as a fallback.
///
/// Reading: ask the server, save the answer, return it. If the network
/// fails, return the last saved copy. Changes go to the server only.
class OfflineFirstScheduleRepository implements IScheduleRepository {
  /// Creates the repository.
  const OfflineFirstScheduleRepository({
    required this.remote,
    required this.cache,
  });

  /// The server side (any implementation of the contract).
  final IScheduleRepository remote;

  /// The local copy of the data.
  final IScheduleCache cache;

  @override
  Future<List<FeedingSchedule>> getAll() async {
    try {
      final List<FeedingSchedule> items = await remote.getAll();
      await cache.write(items);
      return items;
    } on NetworkException {
      final List<FeedingSchedule>? saved = await cache.read();
      if (saved == null) {
        rethrow;
      }
      return saved;
    }
  }

  @override
  Future<void> add(FeedingSchedule item) => remote.add(item);

  @override
  Future<void> update(FeedingSchedule item) => remote.update(item);

  @override
  Future<void> delete(String id) => remote.delete(id);
}

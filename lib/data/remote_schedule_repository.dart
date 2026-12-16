import 'package:lab_01/data/network/api_client.dart';
import 'package:lab_01/data/network/schedule_dto.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';

/// Works with the schedule on the server through the REST API.
class RemoteScheduleRepository implements IScheduleRepository {
  /// Creates the repository.
  const RemoteScheduleRepository(this._api);

  static const String _path = 'schedules';

  final ApiClient _api;

  @override
  Future<List<FeedingSchedule>> getAll() async {
    final Object? json = await _api.get(_path);
    if (json is! List<dynamic>) {
      throw const NetworkException('Сервер надіслав некоректну відповідь.');
    }
    final List<FeedingSchedule> items = json
        .whereType<Map<String, dynamic>>()
        .map(ScheduleDto.fromJson)
        .map((ScheduleDto dto) => dto.toEntity())
        .toList();
    items.sort(
      (FeedingSchedule a, FeedingSchedule b) => a.time.compareTo(b.time),
    );
    return items;
  }

  @override
  Future<void> add(FeedingSchedule item) async {
    await _api.post(_path, ScheduleDto.fromEntity(item).toJson());
  }

  @override
  Future<void> update(FeedingSchedule item) async {
    await _api.put('$_path/${item.id}', ScheduleDto.fromEntity(item).toJson());
  }

  @override
  Future<void> delete(String id) async {
    await _api.delete('$_path/$id');
  }
}

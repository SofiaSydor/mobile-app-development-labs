import 'dart:convert';

import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores the feeding schedule on the device with shared_preferences.
class LocalScheduleRepository implements IScheduleRepository {
  /// Creates the repository.
  LocalScheduleRepository(this._prefs);

  static const String _key = 'feeding_schedules';

  final SharedPreferencesAsync _prefs;

  @override
  Future<List<FeedingSchedule>> getAll() async {
    final String? raw = await _prefs.getString(_key);
    if (raw == null) {
      return <FeedingSchedule>[];
    }
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    final List<FeedingSchedule> items = decoded
        .cast<Map<String, dynamic>>()
        .map(_fromMap)
        .toList();
    items.sort(
      (FeedingSchedule a, FeedingSchedule b) => a.time.compareTo(b.time),
    );
    return items;
  }

  @override
  Future<void> add(FeedingSchedule item) async {
    final List<FeedingSchedule> items = await getAll();
    await _save(<FeedingSchedule>[...items, item]);
  }

  @override
  Future<void> update(FeedingSchedule item) async {
    final List<FeedingSchedule> items = await getAll();
    await _save(
      items
          .map((FeedingSchedule old) => old.id == item.id ? item : old)
          .toList(),
    );
  }

  @override
  Future<void> delete(String id) async {
    final List<FeedingSchedule> items = await getAll();
    await _save(
      items.where((FeedingSchedule item) => item.id != id).toList(),
    );
  }

  Future<void> _save(List<FeedingSchedule> items) {
    final String raw = jsonEncode(items.map(_toMap).toList());
    return _prefs.setString(_key, raw);
  }

  Map<String, dynamic> _toMap(FeedingSchedule item) {
    return <String, dynamic>{
      'id': item.id,
      'title': item.title,
      'time': item.time,
      'grams': item.grams,
    };
  }

  FeedingSchedule _fromMap(Map<String, dynamic> map) {
    return FeedingSchedule(
      id: map['id'] as String,
      title: map['title'] as String,
      time: map['time'] as String,
      grams: map['grams'] as int,
    );
  }
}

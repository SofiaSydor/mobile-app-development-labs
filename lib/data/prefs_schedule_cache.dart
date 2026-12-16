import 'dart:convert';

import 'package:lab_01/data/network/schedule_dto.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/repositories/schedule_cache.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the last copy of the schedule on the device.
class PrefsScheduleCache implements IScheduleCache {
  /// Creates the cache.
  const PrefsScheduleCache(this._prefs);

  static const String _key = 'schedule_cache';

  final SharedPreferencesAsync _prefs;

  @override
  Future<List<FeedingSchedule>?> read() async {
    final String? raw = await _prefs.getString(_key);
    if (raw == null) {
      return null;
    }
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .cast<Map<String, dynamic>>()
          .map(ScheduleDto.fromJson)
          .map((ScheduleDto dto) => dto.toEntity())
          .toList();
    } on FormatException {
      return null;
    }
  }

  @override
  Future<void> write(List<FeedingSchedule> items) {
    final List<Map<String, dynamic>> json = items
        .map(ScheduleDto.fromEntity)
        .map((ScheduleDto dto) => dto.toJson(withId: true))
        .toList();
    return _prefs.setString(_key, jsonEncode(json));
  }
}

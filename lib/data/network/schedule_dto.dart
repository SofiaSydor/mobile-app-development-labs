import 'package:lab_01/domain/entities/feeding_schedule.dart';

/// Data Transfer Object: how a schedule record looks in JSON.
class ScheduleDto {
  /// Creates the object.
  const ScheduleDto({
    required this.id,
    required this.title,
    required this.time,
    required this.grams,
  });

  /// Builds the object from the entity.
  factory ScheduleDto.fromEntity(FeedingSchedule item) {
    return ScheduleDto(
      id: item.id,
      title: item.title,
      time: item.time,
      grams: item.grams,
    );
  }

  /// Parses one JSON object, tolerates numbers sent as text.
  factory ScheduleDto.fromJson(Map<String, dynamic> json) {
    return ScheduleDto(
      id: '${json['id']}',
      title: json['title'] as String? ?? '',
      time: json['time'] as String? ?? '',
      grams: _toInt(json['grams']),
    );
  }

  /// Identifier of the record.
  final String id;

  /// Name of the feeding.
  final String title;

  /// Time in the format HH:mm.
  final String time;

  /// Size of the portion in grams.
  final int grams;

  /// Converts the object to JSON, the server creates the id itself.
  Map<String, dynamic> toJson({bool withId = false}) {
    return <String, dynamic>{
      if (withId) 'id': id,
      'title': title,
      'time': time,
      'grams': grams,
    };
  }

  /// Converts the object to the entity used by the application.
  FeedingSchedule toEntity() {
    return FeedingSchedule(id: id, title: title, time: time, grams: grams);
  }

  static int _toInt(Object? value) {
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse('$value') ?? 0;
  }
}

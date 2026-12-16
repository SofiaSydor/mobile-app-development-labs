import 'package:flutter_test/flutter_test.dart';
import 'package:lab_01/data/network/schedule_dto.dart';

void main() {
  test('fromJson accepts a numeric id and grams sent as text', () {
    final ScheduleDto dto = ScheduleDto.fromJson(<String, dynamic>{
      'id': 5,
      'title': 'Обід',
      'time': '13:00',
      'grams': '45',
    });

    expect(dto.id, '5');
    expect(dto.grams, 45);
  });

  test('toJson does not send the id by default', () {
    const ScheduleDto dto = ScheduleDto(
      id: '7',
      title: 'Вечеря',
      time: '19:00',
      grams: 50,
    );

    expect(dto.toJson().containsKey('id'), isFalse);
    expect(dto.toJson(withId: true)['id'], '7');
  });
}

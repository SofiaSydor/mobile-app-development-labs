import 'package:flutter_test/flutter_test.dart';
import 'package:lab_01/data/offline_first_schedule_repository.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/domain/repositories/schedule_cache.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';

const FeedingSchedule _item = FeedingSchedule(
  id: '1',
  title: 'Сніданок',
  time: '08:00',
  grams: 40,
);

class _FakeRemote implements IScheduleRepository {
  const _FakeRemote({this.items, this.error});

  final List<FeedingSchedule>? items;
  final NetworkException? error;

  @override
  Future<List<FeedingSchedule>> getAll() async {
    final NetworkException? failure = error;
    if (failure != null) {
      throw failure;
    }
    return items ?? <FeedingSchedule>[];
  }

  @override
  Future<void> add(FeedingSchedule item) async {}

  @override
  Future<void> update(FeedingSchedule item) async {}

  @override
  Future<void> delete(String id) async {}
}

class _MemoryCache implements IScheduleCache {
  List<FeedingSchedule>? saved;

  @override
  Future<List<FeedingSchedule>?> read() async => saved;

  @override
  Future<void> write(List<FeedingSchedule> items) async => saved = items;
}

void main() {
  const NetworkException offline = NetworkException('offline');

  test('returns server data and saves it to the cache', () async {
    final _MemoryCache cache = _MemoryCache();
    final OfflineFirstScheduleRepository repository =
        OfflineFirstScheduleRepository(
          remote: const _FakeRemote(items: <FeedingSchedule>[_item]),
          cache: cache,
        );

    final List<FeedingSchedule> result = await repository.getAll();

    expect(result, hasLength(1));
    expect(cache.saved, hasLength(1));
  });

  test('returns the cached copy when the network fails', () async {
    final _MemoryCache cache = _MemoryCache()..saved = <FeedingSchedule>[_item];
    final OfflineFirstScheduleRepository repository =
        OfflineFirstScheduleRepository(
          remote: const _FakeRemote(error: offline),
          cache: cache,
        );

    final List<FeedingSchedule> result = await repository.getAll();

    expect(result.single.title, 'Сніданок');
  });

  test('throws when the network fails and the cache is empty', () async {
    final OfflineFirstScheduleRepository repository =
        OfflineFirstScheduleRepository(
          remote: const _FakeRemote(error: offline),
          cache: _MemoryCache(),
        );

    expect(repository.getAll(), throwsA(isA<NetworkException>()));
  });
}

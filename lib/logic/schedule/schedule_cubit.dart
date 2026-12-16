import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/logic/schedule/schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit(this._repository) : super(const ScheduleInitial());

  final IScheduleRepository _repository;

  Future<void> load() {
    emit(const ScheduleLoading());
    return _refresh();
  }

  Future<void> add(FeedingSchedule item) =>
      _change(() => _repository.add(item));

  Future<void> update(FeedingSchedule item) =>
      _change(() => _repository.update(item));

  Future<void> delete(String id) => _change(() => _repository.delete(id));

  Future<void> _change(Future<void> Function() action) async {
    try {
      await action();
    } on NetworkException catch (error) {
      final ScheduleState current = state;
      if (!isClosed) {
        emit(
          current is ScheduleLoaded
              ? ScheduleLoaded(current.items, message: error.message)
              : ScheduleError(error.message),
        );
      }
      return;
    }
    await _refresh();
  }

  Future<void> _refresh() async {
    try {
      final List<FeedingSchedule> items = await _repository.getAll();
      if (!isClosed) {
        emit(ScheduleLoaded(List<FeedingSchedule>.unmodifiable(items)));
      }
    } on NetworkException catch (error) {
      if (!isClosed) {
        emit(ScheduleError(error.message));
      }
    }
  }
}

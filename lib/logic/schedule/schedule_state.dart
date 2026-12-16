import 'package:lab_01/domain/entities/feeding_schedule.dart';

sealed class ScheduleState {
  const ScheduleState();
}

final class ScheduleInitial extends ScheduleState {
  const ScheduleInitial();
}

final class ScheduleLoading extends ScheduleState {
  const ScheduleLoading();
}

final class ScheduleLoaded extends ScheduleState {
  const ScheduleLoaded(this.items, {this.message});
  final List<FeedingSchedule> items;

  /// Error of the last change, the list stays on the screen.
  final String? message;
}

final class ScheduleError extends ScheduleState {
  const ScheduleError(this.message);
  final String message;
}

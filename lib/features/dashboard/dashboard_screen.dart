import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/features/common/app_message.dart';
import 'package:lab_01/features/common/confirm_dialog.dart';
import 'package:lab_01/features/common/error_view.dart';
import 'package:lab_01/features/common/network_banner.dart';
import 'package:lab_01/features/dashboard/dashboard_content.dart';
import 'package:lab_01/features/dashboard/schedule_form_dialog.dart';
import 'package:lab_01/logic/schedule/schedule_cubit.dart';
import 'package:lab_01/logic/schedule/schedule_state.dart';
import 'package:material_ui/material_ui.dart';

/// Main screen: the feeding schedule with create, edit and delete.
class DashboardScreen extends StatelessWidget {
  /// Creates the screen.
  const DashboardScreen({super.key});

  Future<void> _openForm(
    BuildContext context, {
    FeedingSchedule? initial,
  }) async {
    final ScheduleCubit cubit = context.read<ScheduleCubit>();
    final FeedingSchedule? result = await showDialog<FeedingSchedule>(
      context: context,
      builder: (_) => ScheduleFormDialog(initial: initial),
    );
    if (result != null) {
      await (initial == null ? cubit.add(result) : cubit.update(result));
    }
  }

  Future<void> _delete(BuildContext context, FeedingSchedule item) async {
    final ScheduleCubit cubit = context.read<ScheduleCubit>();
    if (await confirmDelete(context, item.title)) {
      await cubit.delete(item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мій котик'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Профіль',
            onPressed: () =>
                Navigator.pushNamed<void>(context, AppRoutes.profile),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Додати'),
      ),
      body: NetworkBanner(
        child: BlocConsumer<ScheduleCubit, ScheduleState>(
          listener: (BuildContext context, ScheduleState state) {
            if (state is ScheduleLoaded && state.message != null) {
              showAppMessage(context, state.message!);
            }
          },
          builder: (BuildContext context, ScheduleState state) {
            return switch (state) {
              ScheduleInitial() || ScheduleLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              ScheduleError(:final String message) => ErrorView(
                message: message,
                onRetry: context.read<ScheduleCubit>().load,
              ),
              ScheduleLoaded(:final List<FeedingSchedule> items) =>
                DashboardContent(
                  items: items,
                  onEdit: (FeedingSchedule item) =>
                      _openForm(context, initial: item),
                  onDelete: (FeedingSchedule item) => _delete(context, item),
                ),
            };
          },
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/features/common/app_message.dart';
import 'package:lab_01/features/common/async_view.dart';
import 'package:lab_01/features/common/confirm_dialog.dart';
import 'package:lab_01/features/common/network_banner.dart';
import 'package:lab_01/features/dashboard/dashboard_content.dart';
import 'package:lab_01/features/dashboard/schedule_form_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Main screen: the feeding schedule with create, edit and delete.
class DashboardScreen extends StatefulWidget {
  /// Creates the screen.
  const DashboardScreen({
    required this.scheduleRepository,
    required this.networkService,
    required this.sensorMonitor,
    super.key,
  });

  /// Contract for the schedule, the screen does not know the source.
  final IScheduleRepository scheduleRepository;

  /// Contract for the network state, used by the warning bar.
  final INetworkService networkService;

  /// Keeps the MQTT connection in line with the network state.
  final SensorMonitor sensorMonitor;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<List<FeedingSchedule>> _future = _load();

  @override
  void initState() {
    super.initState();
    unawaited(widget.sensorMonitor.start());
  }

  @override
  void dispose() {
    unawaited(widget.sensorMonitor.stop());
    super.dispose();
  }

  Future<List<FeedingSchedule>> _load() => widget.scheduleRepository.getAll();

  void _reload() {
    setState(() {
      _future = _load();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } on NetworkException catch (error) {
      if (mounted) {
        showAppMessage(context, error.message);
      }
      return;
    }
    if (mounted) {
      _reload();
    }
  }

  Future<void> _openForm({FeedingSchedule? initial}) async {
    final FeedingSchedule? result = await showDialog<FeedingSchedule>(
      context: context,
      builder: (BuildContext dialogContext) {
        return ScheduleFormDialog(initial: initial);
      },
    );
    if (result == null) {
      return;
    }
    final IScheduleRepository repository = widget.scheduleRepository;
    await _run(() {
      return initial == null
          ? repository.add(result)
          : repository.update(result);
    });
  }

  Future<void> _delete(FeedingSchedule item) async {
    if (await confirmDelete(context, item.title)) {
      await _run(() => widget.scheduleRepository.delete(item.id));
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
        onPressed: _openForm,
        icon: const Icon(Icons.add),
        label: const Text('Додати'),
      ),
      body: NetworkBanner(
        networkService: widget.networkService,
        child: AsyncView<List<FeedingSchedule>>(
          future: _future,
          onRetry: _reload,
          builder: (List<FeedingSchedule> items) {
            return DashboardContent(
              items: items,
              sensorMonitor: widget.sensorMonitor,
              onEdit: (FeedingSchedule item) => _openForm(initial: item),
              onDelete: _delete,
            );
          },
        ),
      ),
    );
  }
}

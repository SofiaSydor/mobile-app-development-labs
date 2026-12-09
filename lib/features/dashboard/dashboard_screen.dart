import 'dart:async';

import 'package:lab_01/core/app_routes.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/entities/feeding_schedule.dart';
import 'package:lab_01/domain/repositories/schedule_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/domain/services/sensor_monitor.dart';
import 'package:lab_01/features/common/confirm_dialog.dart';
import 'package:lab_01/features/common/network_banner.dart';
import 'package:lab_01/features/common/responsive_body.dart';
import 'package:lab_01/features/common/responsive_wrap.dart';
import 'package:lab_01/features/common/section_title.dart';
import 'package:lab_01/features/dashboard/dashboard_stats.dart';
import 'package:lab_01/features/dashboard/schedule_form_dialog.dart';
import 'package:lab_01/features/dashboard/schedule_tile.dart';
import 'package:lab_01/features/dashboard/sensor_card.dart';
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

  /// Contract for the schedule, the screen does not know the storage.
  final IScheduleRepository scheduleRepository;

  /// Contract for the network state, used by the warning bar.
  final INetworkService networkService;

  /// Keeps the MQTT connection in line with the network state.
  final SensorMonitor sensorMonitor;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<FeedingSchedule> _items = <FeedingSchedule>[];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
    unawaited(widget.sensorMonitor.start());
  }

  @override
  void dispose() {
    unawaited(widget.sensorMonitor.stop());
    super.dispose();
  }

  Future<void> _load() async {
    final List<FeedingSchedule> items = await widget.scheduleRepository
        .getAll();
    if (!mounted) {
      return;
    }
    setState(() {
      _items = items;
      _isLoading = false;
    });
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
    if (initial == null) {
      await widget.scheduleRepository.add(result);
    } else {
      await widget.scheduleRepository.update(result);
    }
    await _load();
  }

  Future<void> _delete(FeedingSchedule item) async {
    final bool confirmed = await confirmDelete(context, item.title);
    if (!confirmed) {
      return;
    }
    await widget.scheduleRepository.delete(item.id);
    await _load();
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
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ResponsiveBody(maxWidth: 1000, child: _buildContent()),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.medium,
        88,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.medium,
        children: <Widget>[
          const SectionTitle('Показники'),
          DashboardStats(items: _items),
          const SectionTitle('Датчик'),
          SensorCard(monitor: widget.sensorMonitor),
          const SectionTitle('Розклад годувань'),
          if (_items.isEmpty)
            const Text('Розклад порожній. Натисніть «Додати».')
          else
            ResponsiveWrap(
              children: <Widget>[
                for (final FeedingSchedule item in _items)
                  ScheduleTile(
                    schedule: item,
                    onEdit: () => _openForm(initial: item),
                    onDelete: () => _delete(item),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a red bar above [child] while there is no network connection.
class NetworkBanner extends StatefulWidget {
  /// Creates the banner.
  const NetworkBanner({
    required this.networkService,
    required this.child,
    super.key,
  });

  /// Contract for the network state, the widget does not know the plugin.
  final INetworkService networkService;

  /// Content of the screen.
  final Widget child;

  @override
  State<NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends State<NetworkBanner> {
  StreamSubscription<bool>? _subscription;
  bool _isOnline = true;

  @override
  void initState() {
    super.initState();
    _subscription = widget.networkService.onStatusChanged.listen(_update);
    unawaited(widget.networkService.isOnline().then(_update));
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _update(bool isOnline) {
    if (!mounted || isOnline == _isOnline) {
      return;
    }
    setState(() => _isOnline = isOnline);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Column(
      children: <Widget>[
        if (!_isOnline)
          Container(
            width: double.infinity,
            color: colors.error,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.medium,
              vertical: AppSpacing.small,
            ),
            child: Row(
              spacing: AppSpacing.small,
              children: <Widget>[
                Icon(Icons.wifi_off, color: colors.onError),
                Expanded(
                  child: Text(
                    'Немає інтернету. Режим обмеженої функціональності.',
                    style: TextStyle(color: colors.onError),
                  ),
                ),
              ],
            ),
          ),
        Expanded(child: widget.child),
      ],
    );
  }
}

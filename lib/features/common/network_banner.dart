import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/core/theme/app_theme.dart';
import 'package:lab_01/logic/network/network_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a red bar above [child] while there is no network connection.
class NetworkBanner extends StatelessWidget {
  /// Creates the banner.
  const NetworkBanner({required this.child, super.key});

  /// Content of the screen.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool isOnline = context.watch<NetworkCubit>().state;
    return Column(
      children: <Widget>[
        if (!isOnline)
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
        Expanded(child: child),
      ],
    );
  }
}

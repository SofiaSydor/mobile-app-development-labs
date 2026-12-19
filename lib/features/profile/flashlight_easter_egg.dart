import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/logic/flashlight/flashlight_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Secret trigger: holding [child] for [holdDuration] switches the flashlight.
class FlashlightEasterEgg extends StatelessWidget {
  /// Creates the trigger.
  const FlashlightEasterEgg({required this.child, super.key});

  /// How long the finger must stay down. Change to 4 seconds if needed.
  static const Duration holdDuration = Duration(seconds: 3);

  /// Visible content.
  final Widget child;

  void _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text), duration: const Duration(seconds: 2)),
      );
  }

  void _showUnavailable(BuildContext context, String message) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Ліхтарик недоступний'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Зрозуміло'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FlashlightCubit cubit = context.read<FlashlightCubit>();
    return BlocListener<FlashlightCubit, FlashlightState>(
      listener: (BuildContext context, FlashlightState state) {
        switch (state) {
          case FlashlightToggled(:final bool isOn):
            _showMessage(
              context,
              isOn ? 'Ліхтарик увімкнено' : 'Ліхтарик вимкнено',
            );
          case FlashlightUnavailable(:final String message):
            _showUnavailable(context, message);
          case FlashlightIdle():
            break;
        }
      },
      child: RawGestureDetector(
        behavior: HitTestBehavior.opaque,
        gestures: <Type, GestureRecognizerFactory>{
          LongPressGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
                () => LongPressGestureRecognizer(duration: holdDuration),
                (LongPressGestureRecognizer instance) {
                  instance.onLongPress = cubit.toggle;
                },
              ),
        },
        child: child,
      ),
    );
  }
}

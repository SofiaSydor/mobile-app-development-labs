import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/domain/services/flashlight_service.dart';

sealed class FlashlightState {
  const FlashlightState();
}

final class FlashlightIdle extends FlashlightState {
  const FlashlightIdle();
}

final class FlashlightToggled extends FlashlightState {
  const FlashlightToggled({required this.isOn});
  final bool isOn;
}

final class FlashlightUnavailable extends FlashlightState {
  const FlashlightUnavailable(this.message);
  final String message;
}

class FlashlightCubit extends Cubit<FlashlightState> {
  FlashlightCubit(this._service) : super(const FlashlightIdle());

  final IFlashlightService _service;

  Future<void> toggle() async {
    try {
      final bool isOn = await _service.toggle();
      if (!isClosed) {
        emit(FlashlightToggled(isOn: isOn));
      }
    } on FlashlightException catch (error) {
      if (!isClosed) {
        emit(FlashlightUnavailable(error.message));
      }
    }
  }
}

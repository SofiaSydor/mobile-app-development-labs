import 'package:lab_01/domain/services/flashlight_service.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';

/// Flashlight through the native plugin.
class PluginFlashlightService implements IFlashlightService {
  /// Creates the service.
  const PluginFlashlightService();

  @override
  Future<bool> toggle() async {
    try {
      return await MyFlashlightPlugin.toggle();
    } on FlashlightUnsupportedException catch (error) {
      throw FlashlightException(error.message);
    }
  }
}

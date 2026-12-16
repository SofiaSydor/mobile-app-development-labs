import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/domain/services/network_service.dart';

/// State is true while the device is online.
class NetworkCubit extends Cubit<bool> {
  NetworkCubit(INetworkService network) : super(true) {
    _subscription = network.onStatusChanged.listen(emit);
    unawaited(
      network.isOnline().then((bool online) {
        if (!isClosed) {
          emit(online);
        }
      }),
    );
  }

  late final StreamSubscription<bool> _subscription;

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}

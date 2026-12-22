import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:saweather/core/location/location_service.dart';

import 'weather_providers.dart';

enum StartupLocationState {
  checking, 
  needsPrimer, 
  serviceOff, 
  denied, 
  deniedForever,
  error, 
}

final startupLocationProvider =
    NotifierProvider<StartupLocationController, StartupLocationState>(
  StartupLocationController.new,
);

class StartupLocationController extends Notifier<StartupLocationState> {
  LocationService get _service => ref.read(locationServiceProvider);

  @override
  StartupLocationState build() {
    Future.microtask(resolve);
    return StartupLocationState.checking;
  }

  Future<void> resolve() async {
    if (!await _service.isServiceEnabled()) {
      state = StartupLocationState.serviceOff;
      return;
    }
    final permission = await _service.checkPermission();
    await _handle(permission, afterRequest: false);
  }

  Future<void> requestPermission() async {
    if (!await _service.isServiceEnabled()) {
      state = StartupLocationState.serviceOff;
      return;
    }
    final permission = await _service.requestPermission();
    await _handle(permission, afterRequest: true);
  }

  Future<void> _handle(
    LocationPermission permission, {
    required bool afterRequest,
  }) async {
    switch (permission) {
      case LocationPermission.deniedForever:
        state = StartupLocationState.deniedForever;
      case LocationPermission.denied:
      case LocationPermission.unableToDetermine:
        state = afterRequest
            ? StartupLocationState.denied
            : StartupLocationState.needsPrimer;
      case LocationPermission.whileInUse:
      case LocationPermission.always:
        state = StartupLocationState.checking;
        final pos = await _service.getPosition();
        if (pos == null) {
          state = StartupLocationState.error;
        } else {

          ref
              .read(selectedLocationProvider.notifier)
              .select(pos.latitude, pos.longitude);
        }
    }
  }
}
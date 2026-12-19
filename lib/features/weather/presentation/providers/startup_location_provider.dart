import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:saweather/core/location/location_service.dart';

import 'weather_providers.dart';

enum StartupLocationState {
  checking, // খোঁজা হচ্ছে
  needsPrimer, // permission চাওয়ার আগে ব্যাখ্যা দেখাও
  serviceOff, // GPS বন্ধ
  denied, // Deny করেছে (আবার চাওয়া যায়)
  deniedForever, // চিরতরে বন্ধ (শুধু Settings থেকে)
  error, // অবস্থান পাওয়া গেল না
}

final startupLocationProvider =
    NotifierProvider<StartupLocationController, StartupLocationState>(
  StartupLocationController.new,
);

class StartupLocationController extends Notifier<StartupLocationState> {
  LocationService get _service => ref.read(locationServiceProvider);

  @override
  StartupLocationState build() {
    Future.microtask(resolve); // তৈরি হওয়ার সাথে সাথে যাচাই শুরু
    return StartupLocationState.checking;
  }

  /// অ্যাপ চালুতে এবং Settings থেকে ফিরলে চলে। কখনো dialog দেখায় না।
  Future<void> resolve() async {
    if (!await _service.isServiceEnabled()) {
      state = StartupLocationState.serviceOff;
      return;
    }
    final permission = await _service.checkPermission();
    await _handle(permission, afterRequest: false);
  }

  /// "Allow location" বাটন চাপলে চলে। এখানেই system dialog আসে।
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
          // এটা বসলেই HomeScreen নিজে weather দেখাতে শুরু করবে
          ref
              .read(selectedLocationProvider.notifier)
              .select(pos.latitude, pos.longitude);
        }
    }
  }
}
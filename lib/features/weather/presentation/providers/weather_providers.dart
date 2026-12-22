import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saweather/core/errors/error.dart'; 
import 'package:saweather/core/location/location_service.dart';
import 'package:saweather/core/network/dio_client.dart';

import '../../data/models/forecast_response.dart';
import '../../data/repositories/weather_repository.dart';
class SelectedLocation {
  const SelectedLocation({required this.lat, required this.lon});
  final double lat;
  final double lon;
}

class SelectedLocationNotifier extends Notifier<SelectedLocation?> {
  @override
  SelectedLocation? build() => null;

  void select(double lat, double lon) =>
      state = SelectedLocation(lat: lat, lon: lon);
}

final selectedLocationProvider =
    NotifierProvider<SelectedLocationNotifier, SelectedLocation?>(
  SelectedLocationNotifier.new,
);

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepository(ref.watch(dioProvider));
});

final forecastProvider = FutureProvider<ForecastResponse>((ref) {
  final loc = ref.watch(selectedLocationProvider);
  if (loc == null) throw const InvalidLocation('No location selected.');

  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);

  return ref.watch(weatherRepositoryProvider).getForecast(
        lat: loc.lat,
        lon: loc.lon,
        cancelToken: cancelToken,
      );
});
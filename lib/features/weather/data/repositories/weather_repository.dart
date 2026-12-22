import 'package:dio/dio.dart';
import 'package:saweather/core/network/api_endpoints.dart';
import 'package:saweather/core/network/api_error_mapper.dart';
import 'package:saweather/app/config/app_config.dart';
import 'package:saweather/core/errors/error.dart';

import '../models/forecast_response.dart';

class WeatherRepository {
  WeatherRepository(this._dio);
  final Dio _dio;

  Future<ForecastResponse> getForecast({
    required double lat,
    required double lon,
    int days = 7,
    CancelToken? cancelToken,
  }) async {
    if (AppConfig.weatherApiKey.isEmpty) {
      throw const InvalidApiKey();
    }

    try {
      final res = await _dio.get(
        ApiEndpoints.forecast,
        queryParameters: {
          'q': '$lat,$lon',
          'days': days,
          'aqi': 'no',
          'alerts': 'no',
        },
        cancelToken: cancelToken,
      );
      return ForecastResponse.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
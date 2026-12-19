import 'package:dio/dio.dart';
import 'package:saweather/core/network/api_endpoints.dart';
import 'package:saweather/core/network/api_error_mapper.dart';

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
      throw mapDioException(e); // UI পর্যন্ত শুধু Failure পৌঁছাবে
    }
  }
}
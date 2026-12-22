import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saweather/core/errors/error.dart';
import 'package:saweather/core/network/api_error_mapper.dart';

void main() {
  test('maps WeatherAPI quota error code correctly', () {
    final response = Response<dynamic>(
      requestOptions: RequestOptions(path: '/forecast.json'),
      statusCode: 429,
      data: {
        'error': {
          'code': 2007,
          'message': 'API monthly quota exceeded',
        },
      },
    );

    final failure = mapDioException(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      ),
    );

    expect(failure, isA<ApiQuotaExceeded>());
  });

  test('maps WeatherAPI invalid key code correctly', () {
    final response = Response<dynamic>(
      requestOptions: RequestOptions(path: '/forecast.json'),
      statusCode: 401,
      data: {
        'error': {
          'code': 2006,
          'message': 'API key is invalid',
        },
      },
    );

    final failure = mapDioException(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      ),
    );

    expect(failure, isA<InvalidApiKey>());
  });
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saweather/core/network/interceptors/api_key_interceptor.dart';

import '../../app/config/app_config.dart';
import 'interceptors/logging_interceptor.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.weatherApiBaseUrl,
      connectTimeout: AppConfig.connectionTimeOut,
      receiveTimeout: AppConfig.receiveTimeOut,
      responseType: ResponseType.json,
    ),
  );

  dio.interceptors.add(ApiKeyInterceptor(AppConfig.weatherApiKey));
  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }

  ref.onDispose(dio.close);
  return dio;
});
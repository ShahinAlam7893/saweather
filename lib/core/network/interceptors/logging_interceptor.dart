import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('${options.method} ${_safeUri(options)}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('${response.statusCode} ${_safeUri(response.requestOptions)}');
    debugPrint("Response from api-> $response");
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('${err.type} ${_safeUri(err.requestOptions)}');
    handler.next(err);
  }

  String _safeUri(RequestOptions o) {
    final params = Map<String, dynamic>.from(o.queryParameters)
      ..remove('key');
    return Uri.parse(o.baseUrl + o.path)
        .replace(queryParameters: params.map((k, v) => MapEntry(k, '$v')))
        .toString();
  }

  
}
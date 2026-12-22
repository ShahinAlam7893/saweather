import 'package:dio/dio.dart';
import 'package:saweather/core/errors/error.dart';

Failure mapDioException(DioException e){
  switch(e.type){
    case DioExceptionType.connectionTimeout: 
    case DioExceptionType.receiveTimeout:
      return const TimeoutFailure();
    case DioExceptionType.sendTimeout:

    case DioExceptionType.connectionError:
      return const NetworkFailure();

    case DioExceptionType.cancel:
      return const RequestCancelled();

    case DioExceptionType.badResponse:
      return _fromResponse(e.response);
    
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return const UnknownFailure();

    case DioExceptionType.transformTimeout:
      // TODO: Handle this case.
      throw UnimplementedError();
  }
}

Failure _fromResponse(Response<dynamic>? response){
  final statusCode = response?.statusCode;
  final data = response?.data;

  int? apiCode;
  String? apiMessage;

  if(data is Map && data['error'] is Map){
    final error = data['error'] as Map;
    final code = error['code'];
    apiCode = code is int ? code : int.tryParse('$code');
    final message = error['message'];
    apiMessage = message is String ? message : null;
  }


  switch (apiCode) {
    case 1006:
      return const LocationNotFound();
    case 1003:
      return const InvalidLocation('Please provide a location.');
    case 1002: 
    case 2006: 
    case 2008: 
      return const InvalidApiKey();
    case 2007:
      return const ApiQuotaExceeded();
    case 2009: 
      return ServerFailure(
        apiMessage ?? 'Your plan does not include this feature.',
        statusCode,
      );
    default:
      return ServerFailure(
        apiMessage ?? 'Something went wrong on the server.',
        statusCode,
      );
  }
}
sealed class Failure implements Exception {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkFailure extends Failure {
  const NetworkFailure() : super('No internet connection.');
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure() : super('The request timed out. Please try again.');
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Something went wrong on the server.', this.statusCode]);
  final int? statusCode;
}

final class InvalidApiKey extends Failure {
  const InvalidApiKey() : super('Weather service key is invalid or disabled.');
}

final class ApiQuotaExceeded extends Failure {
  const ApiQuotaExceeded() : super('Weather service limit reached. Try again later.');
}

final class LocationNotFound extends Failure {
  const LocationNotFound() : super('We could not find that location.');
}

final class InvalidLocation extends Failure {
  const InvalidLocation([super.message = 'This location is not valid.']);
}

final class PermissionDenied extends Failure {
  const PermissionDenied() : super('Location permission was denied.');
}

final class CacheFailure extends Failure {
  const CacheFailure() : super('Could not read saved data.');
}

final class RequestCancelled extends Failure {
  const RequestCancelled() : super('Request was cancelled.');
}

final class UnknownFailure extends Failure {
  const UnknownFailure() : super('An unexpected error occurred.');
}
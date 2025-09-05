/// Самописный ловец исключений
class ApiException implements Exception {
  final ApiErrorType type;
  final int? statusCode;
  final String message;
  final Object? cause;

  ApiException({
    required this.type,
    this.statusCode,
    this.message = '',
    this.cause,
  });

  @override
  String toString() =>
      'ApiException(type: $type, statusCode: $statusCode, message: $message, cause: $cause)';
}

enum ApiErrorType { network, timeout, server, client, serialization, unknown }

/// Custom exception for API errors
class ApiException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;
  final StackTrace? stackTrace;

  ApiException({
    required this.message,
    this.code,
    this.originalException,
    this.stackTrace,
  });

  @override
  String toString() => message;

  /// Parse API error response and create exception
  factory ApiException.fromResponse({
    required int statusCode,
    required dynamic responseData,
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    String message = 'API Error: $statusCode';
    String? code;

    // Try to extract error message from response
    if (responseData is Map<String, dynamic>) {
      for (final key in const ['message', 'error', 'detail']) {
        final text = _readMessage(responseData[key]);
        if (text != null) {
          message = text;
          break;
        }
      }

      code = responseData['code']?.toString();
    } else if (responseData is String) {
      message = responseData;
    }

    return ApiException(
      message: message,
      code: code ?? statusCode.toString(),
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Reads an error description. FastAPI sends `detail` as a plain string for
  /// most errors but as a list of `{loc, msg, type}` for validation errors (422).
  static String? _readMessage(dynamic value) {
    if (value is String) {
      return value.trim().isEmpty ? null : value;
    }
    if (value is Map) {
      return _readMessage(value['msg'] ?? value['message']);
    }
    if (value is List) {
      final parts = value.map(_readMessage).whereType<String>().toList();
      return parts.isEmpty ? null : parts.join('\n');
    }
    return null;
  }

  /// Network error exception
  factory ApiException.networkError({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: 'Network Error: $message',
      code: 'NETWORK_ERROR',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Timeout error exception
  factory ApiException.timeoutError({
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: 'Request timeout. Please check your connection and try again.',
      code: 'TIMEOUT',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Parse error exception
  factory ApiException.parseError({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: 'Failed to parse response: $message',
      code: 'PARSE_ERROR',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Unknown error exception
  factory ApiException.unknownError({
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: 'An unexpected error occurred. Please try again.',
      code: 'UNKNOWN_ERROR',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Validation error exception
  factory ApiException.validationError({
    required String message,
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: 'Validation Error: $message',
      code: 'VALIDATION_ERROR',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }

  /// Backend-declared failure while still returning a valid JSON body.
  factory ApiException.backendError({
    required String message,
    String? code,
    dynamic originalException,
    StackTrace? stackTrace,
  }) {
    return ApiException(
      message: message,
      code: code ?? 'BACKEND_ERROR',
      originalException: originalException,
      stackTrace: stackTrace,
    );
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';
import 'retry_interceptor.dart';
import '../config/app_config.dart';
import '../utils/app_logger.dart';

/// Centralized Dio HTTP client with interceptors and configuration
class DioClient {
  static final DioClient _instance = DioClient._internal();
  late Dio _dio;
  late AuthInterceptor _authInterceptor;

  factory DioClient() {
    return _instance;
  }

  DioClient._internal() {
    _initializeDio();
  }

  Dio get dio => _dio;

  /// Auth interceptor, exposed so the auth state holder can register a
  /// session-expired callback.
  AuthInterceptor get authInterceptor => _authInterceptor;

  /// Initialize Dio with base configuration and interceptors
  void _initializeDio({String? baseUrl}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? AppConfig.getBaseUrl(),
        connectTimeout: const Duration(seconds: AppConfig.requestTimeout),
        receiveTimeout: const Duration(seconds: AppConfig.requestTimeout),
        contentType: 'application/json',
        responseType: ResponseType.json,
      ),
    );

    _authInterceptor = AuthInterceptor(dioProvider: () => _dio);

    // Add interceptors. Auth goes first so it handles 401 refresh before
    // anything else; retry then handles transient network/5xx failures; the
    // error interceptor wraps whatever remains into a typed ApiException.
    _dio.interceptors.addAll([
      _authInterceptor,
      RetryInterceptor(dioProvider: () => _dio),
      _LoggingInterceptor(),
      _ErrorInterceptor(),
    ]);
  }

  /// Update base URL (for custom server configuration)
  void setBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  /// Get current base URL
  String getBaseUrl() {
    return _dio.options.baseUrl;
  }
}

const Set<String> _secretKeys = {
  'authorization',
  'password',
  'new_password',
  'access_token',
  'refresh_token',
  'id_token',
  'token',
};

/// Copy of [value] that is safe to log: credentials are masked at any depth.
dynamic redactSecrets(dynamic value) {
  if (value is Map) {
    return value.map<String, dynamic>(
      (dynamic key, dynamic item) => MapEntry(
        '$key',
        _secretKeys.contains('$key'.toLowerCase())
            ? '***'
            : redactSecrets(item),
      ),
    );
  }
  if (value is List) {
    return value.map(redactSecrets).toList();
  }
  return value;
}

/// Logging interceptor for debugging
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      AppLogger.debug(
        'REQUEST: ${options.method} ${options.path}\n'
        'Headers: ${redactSecrets(options.headers)}'
        '${options.data != null ? '\nData: ${redactSecrets(options.data)}' : ''}',
        name: 'http',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      AppLogger.debug(
        'RESPONSE: ${response.statusCode} ${response.requestOptions.path}\n'
        'Data: ${redactSecrets(response.data)}',
        name: 'http',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      AppLogger.warning(
        'ERROR: ${err.message}\n'
        'Status Code: ${err.response?.statusCode}\n'
        'Response: ${redactSecrets(err.response?.data)}',
        name: 'http',
      );
    }
    handler.next(err);
  }
}

/// Error interceptor for centralized error handling
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    late ApiException apiException;

    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout) {
      apiException = ApiException.timeoutError(
        originalException: err,
        stackTrace: err.stackTrace,
      );
    } else if (err.type == DioExceptionType.badResponse) {
      apiException = ApiException.fromResponse(
        statusCode: err.response?.statusCode ?? 0,
        responseData: err.response?.data,
        originalException: err,
        stackTrace: err.stackTrace,
      );
    } else if (err.type == DioExceptionType.connectionError) {
      apiException = ApiException.networkError(
        message: 'Failed to connect to the server',
        originalException: err,
        stackTrace: err.stackTrace,
      );
    } else if (err.type == DioExceptionType.badCertificate) {
      apiException = ApiException.networkError(
        message: 'SSL certificate error',
        originalException: err,
        stackTrace: err.stackTrace,
      );
    } else {
      apiException = ApiException.unknownError(
        originalException: err,
        stackTrace: err.stackTrace,
      );
    }

    handler.reject(DioException(
      requestOptions: err.requestOptions,
      error: apiException,
      response: err.response,
      type: err.type,
      stackTrace: err.stackTrace,
    ));
  }
}

/// Extension methods for easier API calls with error handling
extension DioExtension on Dio {
  /// Wrapper for GET with error handling
  Future<T> getWithErrorHandling<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data as T;
    } catch (e) {
      if (e is ApiException) {
        rethrow;
      }
      rethrow;
    }
  }

  /// Wrapper for POST with error handling
  Future<T> postWithErrorHandling<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data as T;
    } catch (e) {
      if (e is ApiException) {
        rethrow;
      }
      rethrow;
    }
  }
}

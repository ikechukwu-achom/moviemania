import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

/// Configured Dio HTTP client for TMDB API
/// 
/// This class provides a pre-configured Dio instance with:
/// - Base URL
/// - API key authentication
/// - Timeouts
/// - Interceptors for logging and error handling
/// 
/// Why a separate class?
/// - Single configuration point
/// - Easy to add interceptors (logging, auth refresh, etc.)
/// - Testable (can mock Dio)
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        
        // Default query parameters (API key on every request)
        queryParameters: {
          'api_key': ApiConstants.apiKey,
        },
        
        // Response type
        responseType: ResponseType.json,
        
        // Content type
        contentType: Headers.jsonContentType,
        
        // Headers
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_loggingInterceptor());
    _dio.interceptors.add(_errorInterceptor());
  }

  /// Get the configured Dio instance
  Dio get instance => _dio;

  /// Logging interceptor - logs all requests and responses
  /// Remove or disable in production for performance
  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        print('┌─────────────────────────────────────────────────');
        print('│ 🌐 REQUEST: ${options.method} ${options.path}');
        print('│ Query Parameters: ${options.queryParameters}');
        print('│ Headers: ${options.headers}');
        if (options.data != null) {
          print('│ Body: ${options.data}');
        }
        print('└─────────────────────────────────────────────────');
        handler.next(options);
      },
      onResponse: (response, handler) {
        print('┌─────────────────────────────────────────────────');
        print('│ ✅ RESPONSE: ${response.statusCode} ${response.requestOptions.path}');
        print('│ Data: ${response.data}');
        print('└─────────────────────────────────────────────────');
        handler.next(response);
      },
      onError: (error, handler) {
        print('┌─────────────────────────────────────────────────');
        print('│ ❌ ERROR: ${error.requestOptions.path}');
        print('│ Status Code: ${error.response?.statusCode}');
        print('│ Message: ${error.message}');
        print('│ Response: ${error.response?.data}');
        print('└─────────────────────────────────────────────────');
        handler.next(error);
      },
    );
  }

  /// Error interceptor - transforms DioErrors into user-friendly messages
  Interceptor _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        // You can transform errors here before they reach the repository
        // For now, we just pass them through
        handler.next(error);
      },
    );
  }
}

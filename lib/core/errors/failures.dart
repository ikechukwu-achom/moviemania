/// Base class for all failures in the application
/// 
/// In Clean Architecture, we don't throw exceptions across layers.
/// Instead, we return Failure objects that represent errors.
/// This makes error handling explicit and testable.
/// 
/// Why sealed classes?
/// - Exhaustive pattern matching (compiler ensures we handle all cases)
/// - Clear type hierarchy
/// - Better than error codes or string messages
abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

/// Server-side failures (API errors, network issues)
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.statusCode,
  });

  /// Factory constructors for common server errors
  factory ServerFailure.fromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return const ServerFailure(
          message: 'Bad request. Please check your input.',
          statusCode: 400,
        );
      case 401:
        return const ServerFailure(
          message: 'Unauthorized. Please check your API key.',
          statusCode: 401,
        );
      case 404:
        return const ServerFailure(
          message: 'Resource not found.',
          statusCode: 404,
        );
      case 500:
        return const ServerFailure(
          message: 'Internal server error. Please try again later.',
          statusCode: 500,
        );
      default:
        return ServerFailure(
          message: 'Server error occurred (Code: $statusCode)',
          statusCode: statusCode,
        );
    }
  }

  factory ServerFailure.networkError() {
    return const ServerFailure(
      message: 'No internet connection. Please check your network.',
    );
  }

  factory ServerFailure.timeout() {
    return const ServerFailure(
      message: 'Request timeout. Please try again.',
    );
  }
}

/// Client-side failures (cache misses, parsing errors)
class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
  });

  factory CacheFailure.notFound() {
    return const CacheFailure(
      message: 'Data not found in cache.',
    );
  }

  factory CacheFailure.saveFailed() {
    return const CacheFailure(
      message: 'Failed to save data to cache.',
    );
  }
}

/// Validation failures (user input errors)
class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
  });

  factory ValidationFailure.emptyField(String fieldName) {
    return ValidationFailure(
      message: '$fieldName cannot be empty.',
    );
  }

  factory ValidationFailure.invalidFormat(String fieldName) {
    return ValidationFailure(
      message: '$fieldName has an invalid format.',
    );
  }
}

/// Unexpected failures (programming errors, should rarely happen in production)
class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    required super.message,
  });

  factory UnexpectedFailure.fromException(Exception exception) {
    return UnexpectedFailure(
      message: 'An unexpected error occurred: ${exception.toString()}',
    );
  }
}

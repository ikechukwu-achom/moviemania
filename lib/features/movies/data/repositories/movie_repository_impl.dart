import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import '../../domain/entities/movie.dart';
import '../../domain/entities/movie_details.dart';
import '../../domain/entities/cast_member.dart';
import '../../domain/entities/crew_member.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';
import '../datasources/movie_remote_datasource.dart';

/// Implementation of MovieRepository contract
///
/// This class:
/// 1. Calls the remote data source
/// 2. Handles errors and converts them to Failures
/// 3. Converts Models (data layer) → Entities (domain layer)
/// 4. Returns Either<Failure, Success>
///
/// The domain layer only knows about the interface (MovieRepository).
/// This implementation can be swapped without affecting domain logic.
class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  const MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies({
    int page = 1,
  }) async {
    try {
      // 1. Call data source
      final response = await remoteDataSource.getPopularMovies(page: page);

      // 2. Convert models → entities
      final movies = response.results
          .map((model) => model.toEntity())
          .toList();

      // 3. Return success
      return Right(movies);
    } on DioException catch (e) {
      // 4. Handle errors and convert to Failures
      return Left(_handleDioException(e));
    } catch (e) {
      // 5. Handle unexpected errors
      return Left(
        UnexpectedFailure(message: 'An unexpected error occurred: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> getTopRatedMovies({
    int page = 1,
  }) async {
    try {
      final response = await remoteDataSource.getTopRatedMovies(page: page);
      final movies = response.results
          .map((model) => model.toEntity())
          .toList();
      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(
        UnexpectedFailure(message: 'An unexpected error occurred: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, MovieDetails>> getMovieDetails(int id) async {
    try {
      final model = await remoteDataSource.getMovieDetails(id);
      return Right(model.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(
        UnexpectedFailure(message: 'An unexpected error occurred: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, ({List<CastMember> cast, List<CrewMember> crew})>>
  getMovieCredits(int id) async {
    try {
      final response = await remoteDataSource.getMovieCredits(id);

      // Convert models → entities
      final cast = response.cast
          .map((model) => model.toEntity())
          .toList();

      final crew = response.crew
          .map((model) => model.toEntity())
          .toList();

      // Return named record
      return Right((cast: cast, crew: crew));
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(
        UnexpectedFailure(message: 'An unexpected error occurred: $e'),
      );
    }
  }

  @override
  Future<Either<Failure, List<Movie>>> searchMovies({
    required String query,
    int page = 1,
  }) async {
    try {
      final response = await remoteDataSource.searchMovies(
        query: query,
        page: page,
      );

      final movies = response.results
          .map((model) => model.toEntity())
          .toList();

      return Right(movies);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(
        UnexpectedFailure(message: 'An unexpected error occurred: $e'),
      );
    }
  }

  /// Convert DioException → Failure
  ///
  /// This centralizes error handling logic. All network errors
  /// are converted to user-friendly Failure objects.
  Failure _handleDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ServerFailure.timeout();

      case DioExceptionType.connectionError:
        return ServerFailure.networkError();

      case DioExceptionType.badResponse:
      // Handle HTTP status codes
        final statusCode = exception.response?.statusCode;
        if (statusCode != null) {
          return ServerFailure.fromStatusCode(statusCode);
        }
        return const ServerFailure(
          message: 'Received invalid response from server',
        );

      case DioExceptionType.cancel:
        return const ServerFailure(message: 'Request was cancelled');

      case DioExceptionType.unknown:
      case DioExceptionType.badCertificate:
      default:
        return ServerFailure(
          message: 'Network error: ${exception.message ?? "Unknown error"}',
        );
    }
  }
}

import 'package:fpdart/fpdart.dart';
import 'package:moviemania/features/movies/domain/entities/movie.dart';

import '../../../../core/errors/failures.dart';
import '../entities/cast_member.dart';
import '../entities/crew_member.dart';
import '../entities/movie_details.dart';

/// Contract for movie data access
/// 
/// This interface defines all operations related to fetching movie data.
/// The actual implementation (REST API, GraphQL, local DB, mock) is in
/// the Data layer. The Domain layer only knows about this contract.
/// 
/// Why an abstract class instead of concrete implementation?
/// - Dependency Inversion: High-level business logic doesn't depend on
///   low-level details (HTTP, JSON, etc.)
/// - Testability: Easy to create mock implementations for testing
/// - Flexibility: Can swap implementations without changing business logic
/// 
/// Return type pattern: Either<Failure, Success>
/// - Left side: Error case (Failure object)
/// - Right side: Success case (data)
/// - Forces explicit error handling
/// - No exceptions thrown across layer boundaries
abstract class MovieRepository {
  /// Fetch popular movies
  /// 
  /// @param page: Page number for pagination (default: 1)
  /// @returns: Either a Failure or a List of Movies
  /// 
  /// Possible failures:
  /// - ServerFailure: Network error, API error, timeout
  /// - CacheFailure: If trying to fetch from cache and it fails
  Future<Either<Failure, List<Movie>>> getPopularMovies({
    int page = 1,
  });

  /// Fetch top-rated movies
  Future<Either<Failure, List<Movie>>> getTopRatedMovies({
    int page = 1,
  });

  /// Fetch complete details for a specific movie
  /// 
  /// @param id: Movie ID from TMDB
  /// @returns: Either a Failure or MovieDetails
  Future<Either<Failure, MovieDetails>> getMovieDetails(int id);

  /// Fetch cast and crew for a specific movie
  /// 
  /// @param id: Movie ID from TMDB
  /// @returns: Either a Failure or a record containing cast and crew lists
  /// 
  /// Why a record instead of a custom class?
  /// - Lightweight for simple data grouping
  /// - Named fields: result.cast, result.crew
  /// - No need for a dedicated MovieCredits class
  Future<Either<Failure, ({List<CastMember> cast, List<CrewMember> crew})>>
      getMovieCredits(int id);

  /// Search movies by query
  /// 
  /// @param query: Search term (e.g., "shawshank")
  /// @param page: Page number for pagination
  /// @returns: Either a Failure or a List of Movies
  Future<Either<Failure, List<Movie>>> searchMovies({
    required String query,
    int page = 1,
  });
}

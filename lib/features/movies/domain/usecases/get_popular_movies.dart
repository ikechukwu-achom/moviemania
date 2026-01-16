import 'package:fpdart/fpdart.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';

/// Use Case: Get popular movies
///
/// Encapsulates the business operation of fetching popular movies.
///
/// Why a class instead of just calling the repository?
/// - Single Responsibility: This class has ONE job
/// - Reusability: Can be used from multiple places
/// - Testability: Easy to test without UI or real repository
/// - Business logic: Can add caching, validation, logging here
/// - Composability: Can combine multiple repository calls
///
/// The call() method makes instances callable like functions:
/// ```dart
/// final useCase = GetPopularMovies(repository);
/// final result = await useCase(page: 2);  // Calls call() method
/// ```
class GetPopularMovies {
  final MovieRepository repository;

  const GetPopularMovies(this.repository);

  /// Execute the use case
  ///
  /// @param page: Page number for pagination (default: 1)
  /// @returns: Either a Failure or List of Movies
  ///
  /// This method could contain business logic like:
  /// - Filtering inappropriate movies for kids mode
  /// - Caching to reduce API calls
  /// - Combining with user preferences
  /// - Analytics/logging
  Future<Either<Failure, List<Movie>>> call({
    int page = 1,
  }) async {
    // Validation (business rule)
    if (page < 1) {
      return Left(
        ValidationFailure(message: 'Page number must be at least 1'),
      );
    }

    // Delegate to repository
    return repository.getPopularMovies(page: page);

    // Future enhancements could go here:
    // - Cache the result
    // - Filter results based on user preferences
    // - Log analytics
    // - Transform the data
  }
}

import 'package:fpdart/fpdart.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';

/// Use Case: Search for movies
class SearchMovies {
  final MovieRepository repository;

  const SearchMovies(this.repository);

  Future<Either<Failure, List<Movie>>> call({
    required String query,
    int page = 1,
  }) async {
    // Business rule: Query must have at least 2 characters
    if (query.trim().length < 2) {
      return Left(
        ValidationFailure(
          message: 'Search query must be at least 2 characters',
        ),
      );
    }

    if (page < 1) {
      return Left(
        ValidationFailure(message: 'Page number must be at least 1'),
      );
    }

    return repository.searchMovies(query: query.trim(), page: page);
  }
}

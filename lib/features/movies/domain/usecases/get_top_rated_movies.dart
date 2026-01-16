import 'package:fpdart/fpdart.dart';
import '../entities/movie.dart';
import '../repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';

/// Use Case: Get top-rated movies
class GetTopRatedMovies {
  final MovieRepository repository;

  const GetTopRatedMovies(this.repository);

  Future<Either<Failure, List<Movie>>> call({
    int page = 1,
  }) async {
    if (page < 1) {
      return Left(
        ValidationFailure(message: 'Page number must be at least 1'),
      );
    }

    return repository.getTopRatedMovies(page: page);
  }
}

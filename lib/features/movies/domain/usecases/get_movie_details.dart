import 'package:fpdart/fpdart.dart';
import '../entities/movie_details.dart';
import '../repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';

/// Use Case: Get complete movie details
class GetMovieDetails {
  final MovieRepository repository;

  const GetMovieDetails(this.repository);

  /// Execute the use case
  ///
  /// @param id: Movie ID from TMDB
  /// @returns: Either a Failure or MovieDetails
  Future<Either<Failure, MovieDetails>> call(int id) async {
    // Validation
    if (id <= 0) {
      return Left(
        ValidationFailure(message: 'Invalid movie ID'),
      );
    }

    return repository.getMovieDetails(id);
  }
}

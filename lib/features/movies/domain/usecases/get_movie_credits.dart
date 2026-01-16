import 'package:fpdart/fpdart.dart';
import '../entities/cast_member.dart';
import '../entities/crew_member.dart';
import '../repositories/movie_repository.dart';
import '../../../../core/errors/failures.dart';

/// Use Case: Get cast and crew for a movie
class GetMovieCredits {
  final MovieRepository repository;

  const GetMovieCredits(this.repository);

  Future<Either<Failure, ({List<CastMember> cast, List<CrewMember> crew})>>
  call(int id) async {
    if (id <= 0) {
      return Left(
        ValidationFailure(message: 'Invalid movie ID'),
      );
    }

    return repository.getMovieCredits(id);
  }
}

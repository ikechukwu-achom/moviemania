import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/movie.dart';

part 'movie_model.freezed.dart';
part 'movie_model.g.dart';

@Freezed(fromJson: true, toJson: true)
abstract class MovieModel with _$MovieModel {
  const MovieModel._(); // Private constructor for methods
  
  const factory MovieModel({
    required int id,
    required String title,
    required String overview,
    @JsonKey(name: 'vote_average') required double voteAverage,
    @JsonKey(name: 'release_date') required String releaseDate,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    // API fields we're not using but still need to parse
    double? popularity,
    @JsonKey(name: 'vote_count') int? voteCount,
    @JsonKey(name: 'genre_ids') List<int>? genreIds,
  }) = _MovieModel;
  
  factory MovieModel.fromJson(Map<String, dynamic> json) =>
      _$MovieModelFromJson(json);
  
  // Convert Model → Entity
  Movie toEntity() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      posterPath: posterPath,
      backdropPath: backdropPath,
    );
  }
}

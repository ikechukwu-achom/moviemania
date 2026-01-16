import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/movie_details.dart';
import 'genre_model.dart';

part 'movie_details_model.freezed.dart';
part 'movie_details_model.g.dart';

@Freezed(fromJson: true, toJson: true)
abstract class MovieDetailsModel with _$MovieDetailsModel {
  const MovieDetailsModel._();
  
  const factory MovieDetailsModel({
    required int id,
    required String title,
    required String overview,
    @JsonKey(name: 'vote_average') required double voteAverage,
    @JsonKey(name: 'vote_count') required int voteCount,
    @JsonKey(name: 'release_date') required String releaseDate,
    int? runtime,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    String? tagline,
    required List<GenreModel> genres,
    int? budget,
    int? revenue,
    String? status,
    @JsonKey(name: 'original_language') String? originalLanguage,
  }) = _MovieDetailsModel;
  
  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsModelFromJson(json);
  
  MovieDetails toEntity() {
    return MovieDetails(
      id: id,
      title: title,
      overview: overview,
      voteAverage: voteAverage,
      voteCount: voteCount,
      releaseDate: releaseDate,
      runtime: runtime,
      posterPath: posterPath,
      backdropPath: backdropPath,
      tagline: tagline,
      genres: genres.map((g) => g.toEntity()).toList(),
      budget: budget,
      revenue: revenue,
    );
  }
}

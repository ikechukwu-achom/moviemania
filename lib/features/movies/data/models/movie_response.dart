import 'package:freezed_annotation/freezed_annotation.dart';
import 'movie_model.dart';

part 'movie_response.freezed.dart';
part 'movie_response.g.dart';

@Freezed(fromJson: true, toJson: true)
abstract class MovieResponse with _$MovieResponse {
  const factory MovieResponse({
    required int page,
    required List<MovieModel> results,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'total_results') required int totalResults,
  }) = _MovieResponse;
  
  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);
}

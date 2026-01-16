import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/genre.dart';
part 'genre_model.freezed.dart';
part 'genre_model.g.dart';

@Freezed(fromJson: true, toJson: true)
abstract class GenreModel with _$GenreModel {
  const GenreModel._();
  
  const factory GenreModel({
    required int id,
    required String name,
  }) = _GenreModel;
  
  factory GenreModel.fromJson(Map<String, dynamic> json) =>
      _$GenreModelFromJson(json);
  
  Genre toEntity() => Genre(id: id, name: name);
}

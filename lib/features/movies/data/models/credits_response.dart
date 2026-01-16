import 'package:freezed_annotation/freezed_annotation.dart';
import 'cast_member_model.dart';
import 'crew_member_model.dart';

part 'credits_response.freezed.dart';
part 'credits_response.g.dart';

/// Wrapper for movie credits (cast + crew)
///
/// TMDB returns:
/// {
///   "id": 123,
///   "cast": [...],
///   "crew": [...]
/// }
@freezed
abstract class CreditsResponse with _$CreditsResponse {
  const factory CreditsResponse({
    required int id,
    required List<CastMemberModel> cast,
    required List<CrewMemberModel> crew,
  }) = _CreditsResponse;

  factory CreditsResponse.fromJson(Map<String, dynamic> json) =>
      _$CreditsResponseFromJson(json);
}

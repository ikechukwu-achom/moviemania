import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/cast_member.dart';

part 'cast_member_model.freezed.dart';
part 'cast_member_model.g.dart';

@freezed
abstract class CastMemberModel with _$CastMemberModel {
  const CastMemberModel._();

  const factory CastMemberModel({
    required int id,
    required String name,
    required String character,
    @JsonKey(name: 'profile_path') String? profilePath,
    required int order,

    // Additional fields from API
    bool? adult,
    int? gender,
    @JsonKey(name: 'known_for_department') String? knownForDepartment,
    @JsonKey(name: 'original_name') String? originalName,
    double? popularity,
    @JsonKey(name: 'cast_id') int? castId,
    @JsonKey(name: 'credit_id') String? creditId,
  }) = _CastMemberModel;

  factory CastMemberModel.fromJson(Map<String, dynamic> json) =>
      _$CastMemberModelFromJson(json);

  CastMember toEntity() {
    return CastMember(
      id: id,
      name: name,
      character: character,
      profilePath: profilePath,
      order: order,
    );
  }
}

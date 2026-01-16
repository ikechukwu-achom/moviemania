import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/crew_member.dart';

part 'crew_member_model.freezed.dart';
part 'crew_member_model.g.dart';

@freezed
abstract class CrewMemberModel with _$CrewMemberModel {
  const CrewMemberModel._();

  const factory CrewMemberModel({
    required int id,
    required String name,
    required String job,
    required String department,
    @JsonKey(name: 'profile_path') String? profilePath,

    // Additional fields from API
    bool? adult,
    int? gender,
    @JsonKey(name: 'known_for_department') String? knownForDepartment,
    @JsonKey(name: 'original_name') String? originalName,
    double? popularity,
    @JsonKey(name: 'credit_id') String? creditId,
  }) = _CrewMemberModel;

  factory CrewMemberModel.fromJson(Map<String, dynamic> json) =>
      _$CrewMemberModelFromJson(json);

  CrewMember toEntity() {
    return CrewMember(
      id: id,
      name: name,
      job: job,
      department: department,
      profilePath: profilePath,
    );
  }
}

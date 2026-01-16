// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crew_member_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrewMemberModel {

 int get id; String get name; String get job; String get department;@JsonKey(name: 'profile_path') String? get profilePath;// Additional fields from API
 bool? get adult; int? get gender;@JsonKey(name: 'known_for_department') String? get knownForDepartment;@JsonKey(name: 'original_name') String? get originalName; double? get popularity;@JsonKey(name: 'credit_id') String? get creditId;
/// Create a copy of CrewMemberModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrewMemberModelCopyWith<CrewMemberModel> get copyWith => _$CrewMemberModelCopyWithImpl<CrewMemberModel>(this as CrewMemberModel, _$identity);

  /// Serializes this CrewMemberModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrewMemberModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.job, job) || other.job == job)&&(identical(other.department, department) || other.department == department)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath)&&(identical(other.adult, adult) || other.adult == adult)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.knownForDepartment, knownForDepartment) || other.knownForDepartment == knownForDepartment)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.creditId, creditId) || other.creditId == creditId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,job,department,profilePath,adult,gender,knownForDepartment,originalName,popularity,creditId);

@override
String toString() {
  return 'CrewMemberModel(id: $id, name: $name, job: $job, department: $department, profilePath: $profilePath, adult: $adult, gender: $gender, knownForDepartment: $knownForDepartment, originalName: $originalName, popularity: $popularity, creditId: $creditId)';
}


}

/// @nodoc
abstract mixin class $CrewMemberModelCopyWith<$Res>  {
  factory $CrewMemberModelCopyWith(CrewMemberModel value, $Res Function(CrewMemberModel) _then) = _$CrewMemberModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String job, String department,@JsonKey(name: 'profile_path') String? profilePath, bool? adult, int? gender,@JsonKey(name: 'known_for_department') String? knownForDepartment,@JsonKey(name: 'original_name') String? originalName, double? popularity,@JsonKey(name: 'credit_id') String? creditId
});




}
/// @nodoc
class _$CrewMemberModelCopyWithImpl<$Res>
    implements $CrewMemberModelCopyWith<$Res> {
  _$CrewMemberModelCopyWithImpl(this._self, this._then);

  final CrewMemberModel _self;
  final $Res Function(CrewMemberModel) _then;

/// Create a copy of CrewMemberModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? job = null,Object? department = null,Object? profilePath = freezed,Object? adult = freezed,Object? gender = freezed,Object? knownForDepartment = freezed,Object? originalName = freezed,Object? popularity = freezed,Object? creditId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,job: null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,knownForDepartment: freezed == knownForDepartment ? _self.knownForDepartment : knownForDepartment // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrewMemberModel].
extension CrewMemberModelPatterns on CrewMemberModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrewMemberModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrewMemberModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrewMemberModel value)  $default,){
final _that = this;
switch (_that) {
case _CrewMemberModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrewMemberModel value)?  $default,){
final _that = this;
switch (_that) {
case _CrewMemberModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String job,  String department, @JsonKey(name: 'profile_path')  String? profilePath,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'credit_id')  String? creditId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrewMemberModel() when $default != null:
return $default(_that.id,_that.name,_that.job,_that.department,_that.profilePath,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.creditId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String job,  String department, @JsonKey(name: 'profile_path')  String? profilePath,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'credit_id')  String? creditId)  $default,) {final _that = this;
switch (_that) {
case _CrewMemberModel():
return $default(_that.id,_that.name,_that.job,_that.department,_that.profilePath,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.creditId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String job,  String department, @JsonKey(name: 'profile_path')  String? profilePath,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'credit_id')  String? creditId)?  $default,) {final _that = this;
switch (_that) {
case _CrewMemberModel() when $default != null:
return $default(_that.id,_that.name,_that.job,_that.department,_that.profilePath,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.creditId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrewMemberModel extends CrewMemberModel {
  const _CrewMemberModel({required this.id, required this.name, required this.job, required this.department, @JsonKey(name: 'profile_path') this.profilePath, this.adult, this.gender, @JsonKey(name: 'known_for_department') this.knownForDepartment, @JsonKey(name: 'original_name') this.originalName, this.popularity, @JsonKey(name: 'credit_id') this.creditId}): super._();
  factory _CrewMemberModel.fromJson(Map<String, dynamic> json) => _$CrewMemberModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String job;
@override final  String department;
@override@JsonKey(name: 'profile_path') final  String? profilePath;
// Additional fields from API
@override final  bool? adult;
@override final  int? gender;
@override@JsonKey(name: 'known_for_department') final  String? knownForDepartment;
@override@JsonKey(name: 'original_name') final  String? originalName;
@override final  double? popularity;
@override@JsonKey(name: 'credit_id') final  String? creditId;

/// Create a copy of CrewMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrewMemberModelCopyWith<_CrewMemberModel> get copyWith => __$CrewMemberModelCopyWithImpl<_CrewMemberModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrewMemberModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrewMemberModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.job, job) || other.job == job)&&(identical(other.department, department) || other.department == department)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath)&&(identical(other.adult, adult) || other.adult == adult)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.knownForDepartment, knownForDepartment) || other.knownForDepartment == knownForDepartment)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.creditId, creditId) || other.creditId == creditId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,job,department,profilePath,adult,gender,knownForDepartment,originalName,popularity,creditId);

@override
String toString() {
  return 'CrewMemberModel(id: $id, name: $name, job: $job, department: $department, profilePath: $profilePath, adult: $adult, gender: $gender, knownForDepartment: $knownForDepartment, originalName: $originalName, popularity: $popularity, creditId: $creditId)';
}


}

/// @nodoc
abstract mixin class _$CrewMemberModelCopyWith<$Res> implements $CrewMemberModelCopyWith<$Res> {
  factory _$CrewMemberModelCopyWith(_CrewMemberModel value, $Res Function(_CrewMemberModel) _then) = __$CrewMemberModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String job, String department,@JsonKey(name: 'profile_path') String? profilePath, bool? adult, int? gender,@JsonKey(name: 'known_for_department') String? knownForDepartment,@JsonKey(name: 'original_name') String? originalName, double? popularity,@JsonKey(name: 'credit_id') String? creditId
});




}
/// @nodoc
class __$CrewMemberModelCopyWithImpl<$Res>
    implements _$CrewMemberModelCopyWith<$Res> {
  __$CrewMemberModelCopyWithImpl(this._self, this._then);

  final _CrewMemberModel _self;
  final $Res Function(_CrewMemberModel) _then;

/// Create a copy of CrewMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? job = null,Object? department = null,Object? profilePath = freezed,Object? adult = freezed,Object? gender = freezed,Object? knownForDepartment = freezed,Object? originalName = freezed,Object? popularity = freezed,Object? creditId = freezed,}) {
  return _then(_CrewMemberModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,job: null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,knownForDepartment: freezed == knownForDepartment ? _self.knownForDepartment : knownForDepartment // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

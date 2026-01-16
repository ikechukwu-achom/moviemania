// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cast_member_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CastMemberModel {

 int get id; String get name; String get character;@JsonKey(name: 'profile_path') String? get profilePath; int get order;// Additional fields from API
 bool? get adult; int? get gender;@JsonKey(name: 'known_for_department') String? get knownForDepartment;@JsonKey(name: 'original_name') String? get originalName; double? get popularity;@JsonKey(name: 'cast_id') int? get castId;@JsonKey(name: 'credit_id') String? get creditId;
/// Create a copy of CastMemberModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastMemberModelCopyWith<CastMemberModel> get copyWith => _$CastMemberModelCopyWithImpl<CastMemberModel>(this as CastMemberModel, _$identity);

  /// Serializes this CastMemberModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CastMemberModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.character, character) || other.character == character)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath)&&(identical(other.order, order) || other.order == order)&&(identical(other.adult, adult) || other.adult == adult)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.knownForDepartment, knownForDepartment) || other.knownForDepartment == knownForDepartment)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.castId, castId) || other.castId == castId)&&(identical(other.creditId, creditId) || other.creditId == creditId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,character,profilePath,order,adult,gender,knownForDepartment,originalName,popularity,castId,creditId);

@override
String toString() {
  return 'CastMemberModel(id: $id, name: $name, character: $character, profilePath: $profilePath, order: $order, adult: $adult, gender: $gender, knownForDepartment: $knownForDepartment, originalName: $originalName, popularity: $popularity, castId: $castId, creditId: $creditId)';
}


}

/// @nodoc
abstract mixin class $CastMemberModelCopyWith<$Res>  {
  factory $CastMemberModelCopyWith(CastMemberModel value, $Res Function(CastMemberModel) _then) = _$CastMemberModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String character,@JsonKey(name: 'profile_path') String? profilePath, int order, bool? adult, int? gender,@JsonKey(name: 'known_for_department') String? knownForDepartment,@JsonKey(name: 'original_name') String? originalName, double? popularity,@JsonKey(name: 'cast_id') int? castId,@JsonKey(name: 'credit_id') String? creditId
});




}
/// @nodoc
class _$CastMemberModelCopyWithImpl<$Res>
    implements $CastMemberModelCopyWith<$Res> {
  _$CastMemberModelCopyWithImpl(this._self, this._then);

  final CastMemberModel _self;
  final $Res Function(CastMemberModel) _then;

/// Create a copy of CastMemberModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? character = null,Object? profilePath = freezed,Object? order = null,Object? adult = freezed,Object? gender = freezed,Object? knownForDepartment = freezed,Object? originalName = freezed,Object? popularity = freezed,Object? castId = freezed,Object? creditId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,knownForDepartment: freezed == knownForDepartment ? _self.knownForDepartment : knownForDepartment // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,castId: freezed == castId ? _self.castId : castId // ignore: cast_nullable_to_non_nullable
as int?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CastMemberModel].
extension CastMemberModelPatterns on CastMemberModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CastMemberModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CastMemberModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CastMemberModel value)  $default,){
final _that = this;
switch (_that) {
case _CastMemberModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CastMemberModel value)?  $default,){
final _that = this;
switch (_that) {
case _CastMemberModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String character, @JsonKey(name: 'profile_path')  String? profilePath,  int order,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'cast_id')  int? castId, @JsonKey(name: 'credit_id')  String? creditId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CastMemberModel() when $default != null:
return $default(_that.id,_that.name,_that.character,_that.profilePath,_that.order,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.castId,_that.creditId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String character, @JsonKey(name: 'profile_path')  String? profilePath,  int order,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'cast_id')  int? castId, @JsonKey(name: 'credit_id')  String? creditId)  $default,) {final _that = this;
switch (_that) {
case _CastMemberModel():
return $default(_that.id,_that.name,_that.character,_that.profilePath,_that.order,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.castId,_that.creditId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String character, @JsonKey(name: 'profile_path')  String? profilePath,  int order,  bool? adult,  int? gender, @JsonKey(name: 'known_for_department')  String? knownForDepartment, @JsonKey(name: 'original_name')  String? originalName,  double? popularity, @JsonKey(name: 'cast_id')  int? castId, @JsonKey(name: 'credit_id')  String? creditId)?  $default,) {final _that = this;
switch (_that) {
case _CastMemberModel() when $default != null:
return $default(_that.id,_that.name,_that.character,_that.profilePath,_that.order,_that.adult,_that.gender,_that.knownForDepartment,_that.originalName,_that.popularity,_that.castId,_that.creditId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CastMemberModel extends CastMemberModel {
  const _CastMemberModel({required this.id, required this.name, required this.character, @JsonKey(name: 'profile_path') this.profilePath, required this.order, this.adult, this.gender, @JsonKey(name: 'known_for_department') this.knownForDepartment, @JsonKey(name: 'original_name') this.originalName, this.popularity, @JsonKey(name: 'cast_id') this.castId, @JsonKey(name: 'credit_id') this.creditId}): super._();
  factory _CastMemberModel.fromJson(Map<String, dynamic> json) => _$CastMemberModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String character;
@override@JsonKey(name: 'profile_path') final  String? profilePath;
@override final  int order;
// Additional fields from API
@override final  bool? adult;
@override final  int? gender;
@override@JsonKey(name: 'known_for_department') final  String? knownForDepartment;
@override@JsonKey(name: 'original_name') final  String? originalName;
@override final  double? popularity;
@override@JsonKey(name: 'cast_id') final  int? castId;
@override@JsonKey(name: 'credit_id') final  String? creditId;

/// Create a copy of CastMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CastMemberModelCopyWith<_CastMemberModel> get copyWith => __$CastMemberModelCopyWithImpl<_CastMemberModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastMemberModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CastMemberModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.character, character) || other.character == character)&&(identical(other.profilePath, profilePath) || other.profilePath == profilePath)&&(identical(other.order, order) || other.order == order)&&(identical(other.adult, adult) || other.adult == adult)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.knownForDepartment, knownForDepartment) || other.knownForDepartment == knownForDepartment)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.castId, castId) || other.castId == castId)&&(identical(other.creditId, creditId) || other.creditId == creditId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,character,profilePath,order,adult,gender,knownForDepartment,originalName,popularity,castId,creditId);

@override
String toString() {
  return 'CastMemberModel(id: $id, name: $name, character: $character, profilePath: $profilePath, order: $order, adult: $adult, gender: $gender, knownForDepartment: $knownForDepartment, originalName: $originalName, popularity: $popularity, castId: $castId, creditId: $creditId)';
}


}

/// @nodoc
abstract mixin class _$CastMemberModelCopyWith<$Res> implements $CastMemberModelCopyWith<$Res> {
  factory _$CastMemberModelCopyWith(_CastMemberModel value, $Res Function(_CastMemberModel) _then) = __$CastMemberModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String character,@JsonKey(name: 'profile_path') String? profilePath, int order, bool? adult, int? gender,@JsonKey(name: 'known_for_department') String? knownForDepartment,@JsonKey(name: 'original_name') String? originalName, double? popularity,@JsonKey(name: 'cast_id') int? castId,@JsonKey(name: 'credit_id') String? creditId
});




}
/// @nodoc
class __$CastMemberModelCopyWithImpl<$Res>
    implements _$CastMemberModelCopyWith<$Res> {
  __$CastMemberModelCopyWithImpl(this._self, this._then);

  final _CastMemberModel _self;
  final $Res Function(_CastMemberModel) _then;

/// Create a copy of CastMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? character = null,Object? profilePath = freezed,Object? order = null,Object? adult = freezed,Object? gender = freezed,Object? knownForDepartment = freezed,Object? originalName = freezed,Object? popularity = freezed,Object? castId = freezed,Object? creditId = freezed,}) {
  return _then(_CastMemberModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,profilePath: freezed == profilePath ? _self.profilePath : profilePath // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,adult: freezed == adult ? _self.adult : adult // ignore: cast_nullable_to_non_nullable
as bool?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,knownForDepartment: freezed == knownForDepartment ? _self.knownForDepartment : knownForDepartment // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double?,castId: freezed == castId ? _self.castId : castId // ignore: cast_nullable_to_non_nullable
as int?,creditId: freezed == creditId ? _self.creditId : creditId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credits_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditsResponse {

 int get id; List<CastMemberModel> get cast; List<CrewMemberModel> get crew;
/// Create a copy of CreditsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditsResponseCopyWith<CreditsResponse> get copyWith => _$CreditsResponseCopyWithImpl<CreditsResponse>(this as CreditsResponse, _$identity);

  /// Serializes this CreditsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditsResponse&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.cast, cast)&&const DeepCollectionEquality().equals(other.crew, crew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(cast),const DeepCollectionEquality().hash(crew));

@override
String toString() {
  return 'CreditsResponse(id: $id, cast: $cast, crew: $crew)';
}


}

/// @nodoc
abstract mixin class $CreditsResponseCopyWith<$Res>  {
  factory $CreditsResponseCopyWith(CreditsResponse value, $Res Function(CreditsResponse) _then) = _$CreditsResponseCopyWithImpl;
@useResult
$Res call({
 int id, List<CastMemberModel> cast, List<CrewMemberModel> crew
});




}
/// @nodoc
class _$CreditsResponseCopyWithImpl<$Res>
    implements $CreditsResponseCopyWith<$Res> {
  _$CreditsResponseCopyWithImpl(this._self, this._then);

  final CreditsResponse _self;
  final $Res Function(CreditsResponse) _then;

/// Create a copy of CreditsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cast = null,Object? crew = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cast: null == cast ? _self.cast : cast // ignore: cast_nullable_to_non_nullable
as List<CastMemberModel>,crew: null == crew ? _self.crew : crew // ignore: cast_nullable_to_non_nullable
as List<CrewMemberModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditsResponse].
extension CreditsResponsePatterns on CreditsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditsResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreditsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreditsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  List<CastMemberModel> cast,  List<CrewMemberModel> crew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditsResponse() when $default != null:
return $default(_that.id,_that.cast,_that.crew);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  List<CastMemberModel> cast,  List<CrewMemberModel> crew)  $default,) {final _that = this;
switch (_that) {
case _CreditsResponse():
return $default(_that.id,_that.cast,_that.crew);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  List<CastMemberModel> cast,  List<CrewMemberModel> crew)?  $default,) {final _that = this;
switch (_that) {
case _CreditsResponse() when $default != null:
return $default(_that.id,_that.cast,_that.crew);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditsResponse implements CreditsResponse {
  const _CreditsResponse({required this.id, required final  List<CastMemberModel> cast, required final  List<CrewMemberModel> crew}): _cast = cast,_crew = crew;
  factory _CreditsResponse.fromJson(Map<String, dynamic> json) => _$CreditsResponseFromJson(json);

@override final  int id;
 final  List<CastMemberModel> _cast;
@override List<CastMemberModel> get cast {
  if (_cast is EqualUnmodifiableListView) return _cast;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cast);
}

 final  List<CrewMemberModel> _crew;
@override List<CrewMemberModel> get crew {
  if (_crew is EqualUnmodifiableListView) return _crew;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_crew);
}


/// Create a copy of CreditsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditsResponseCopyWith<_CreditsResponse> get copyWith => __$CreditsResponseCopyWithImpl<_CreditsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditsResponse&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._cast, _cast)&&const DeepCollectionEquality().equals(other._crew, _crew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_cast),const DeepCollectionEquality().hash(_crew));

@override
String toString() {
  return 'CreditsResponse(id: $id, cast: $cast, crew: $crew)';
}


}

/// @nodoc
abstract mixin class _$CreditsResponseCopyWith<$Res> implements $CreditsResponseCopyWith<$Res> {
  factory _$CreditsResponseCopyWith(_CreditsResponse value, $Res Function(_CreditsResponse) _then) = __$CreditsResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, List<CastMemberModel> cast, List<CrewMemberModel> crew
});




}
/// @nodoc
class __$CreditsResponseCopyWithImpl<$Res>
    implements _$CreditsResponseCopyWith<$Res> {
  __$CreditsResponseCopyWithImpl(this._self, this._then);

  final _CreditsResponse _self;
  final $Res Function(_CreditsResponse) _then;

/// Create a copy of CreditsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cast = null,Object? crew = null,}) {
  return _then(_CreditsResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cast: null == cast ? _self._cast : cast // ignore: cast_nullable_to_non_nullable
as List<CastMemberModel>,crew: null == crew ? _self._crew : crew // ignore: cast_nullable_to_non_nullable
as List<CrewMemberModel>,
  ));
}


}

// dart format on

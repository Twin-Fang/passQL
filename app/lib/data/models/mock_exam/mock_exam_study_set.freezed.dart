// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_exam_study_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MockExamStudySetResponse {

 String get roundUuid; String get title; List<String> get questionUuids;
/// Create a copy of MockExamStudySetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamStudySetResponseCopyWith<MockExamStudySetResponse> get copyWith => _$MockExamStudySetResponseCopyWithImpl<MockExamStudySetResponse>(this as MockExamStudySetResponse, _$identity);

  /// Serializes this MockExamStudySetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamStudySetResponse&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.questionUuids, questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roundUuid,title,const DeepCollectionEquality().hash(questionUuids));

@override
String toString() {
  return 'MockExamStudySetResponse(roundUuid: $roundUuid, title: $title, questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class $MockExamStudySetResponseCopyWith<$Res>  {
  factory $MockExamStudySetResponseCopyWith(MockExamStudySetResponse value, $Res Function(MockExamStudySetResponse) _then) = _$MockExamStudySetResponseCopyWithImpl;
@useResult
$Res call({
 String roundUuid, String title, List<String> questionUuids
});




}
/// @nodoc
class _$MockExamStudySetResponseCopyWithImpl<$Res>
    implements $MockExamStudySetResponseCopyWith<$Res> {
  _$MockExamStudySetResponseCopyWithImpl(this._self, this._then);

  final MockExamStudySetResponse _self;
  final $Res Function(MockExamStudySetResponse) _then;

/// Create a copy of MockExamStudySetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundUuid = null,Object? title = null,Object? questionUuids = null,}) {
  return _then(_self.copyWith(
roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,questionUuids: null == questionUuids ? _self.questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamStudySetResponse].
extension MockExamStudySetResponsePatterns on MockExamStudySetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamStudySetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamStudySetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamStudySetResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamStudySetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamStudySetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamStudySetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roundUuid,  String title,  List<String> questionUuids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamStudySetResponse() when $default != null:
return $default(_that.roundUuid,_that.title,_that.questionUuids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roundUuid,  String title,  List<String> questionUuids)  $default,) {final _that = this;
switch (_that) {
case _MockExamStudySetResponse():
return $default(_that.roundUuid,_that.title,_that.questionUuids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roundUuid,  String title,  List<String> questionUuids)?  $default,) {final _that = this;
switch (_that) {
case _MockExamStudySetResponse() when $default != null:
return $default(_that.roundUuid,_that.title,_that.questionUuids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamStudySetResponse implements MockExamStudySetResponse {
  const _MockExamStudySetResponse({required this.roundUuid, required this.title, required final  List<String> questionUuids}): _questionUuids = questionUuids;
  factory _MockExamStudySetResponse.fromJson(Map<String, dynamic> json) => _$MockExamStudySetResponseFromJson(json);

@override final  String roundUuid;
@override final  String title;
 final  List<String> _questionUuids;
@override List<String> get questionUuids {
  if (_questionUuids is EqualUnmodifiableListView) return _questionUuids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionUuids);
}


/// Create a copy of MockExamStudySetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamStudySetResponseCopyWith<_MockExamStudySetResponse> get copyWith => __$MockExamStudySetResponseCopyWithImpl<_MockExamStudySetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamStudySetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamStudySetResponse&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._questionUuids, _questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roundUuid,title,const DeepCollectionEquality().hash(_questionUuids));

@override
String toString() {
  return 'MockExamStudySetResponse(roundUuid: $roundUuid, title: $title, questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class _$MockExamStudySetResponseCopyWith<$Res> implements $MockExamStudySetResponseCopyWith<$Res> {
  factory _$MockExamStudySetResponseCopyWith(_MockExamStudySetResponse value, $Res Function(_MockExamStudySetResponse) _then) = __$MockExamStudySetResponseCopyWithImpl;
@override @useResult
$Res call({
 String roundUuid, String title, List<String> questionUuids
});




}
/// @nodoc
class __$MockExamStudySetResponseCopyWithImpl<$Res>
    implements _$MockExamStudySetResponseCopyWith<$Res> {
  __$MockExamStudySetResponseCopyWithImpl(this._self, this._then);

  final _MockExamStudySetResponse _self;
  final $Res Function(_MockExamStudySetResponse) _then;

/// Create a copy of MockExamStudySetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundUuid = null,Object? title = null,Object? questionUuids = null,}) {
  return _then(_MockExamStudySetResponse(
roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,questionUuids: null == questionUuids ? _self._questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on

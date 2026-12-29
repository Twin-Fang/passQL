// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendations_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecommendationsResponse {

 List<QuestionSummary> get questions;
/// Create a copy of RecommendationsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationsResponseCopyWith<RecommendationsResponse> get copyWith => _$RecommendationsResponseCopyWithImpl<RecommendationsResponse>(this as RecommendationsResponse, _$identity);

  /// Serializes this RecommendationsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendationsResponse&&const DeepCollectionEquality().equals(other.questions, questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(questions));

@override
String toString() {
  return 'RecommendationsResponse(questions: $questions)';
}


}

/// @nodoc
abstract mixin class $RecommendationsResponseCopyWith<$Res>  {
  factory $RecommendationsResponseCopyWith(RecommendationsResponse value, $Res Function(RecommendationsResponse) _then) = _$RecommendationsResponseCopyWithImpl;
@useResult
$Res call({
 List<QuestionSummary> questions
});




}
/// @nodoc
class _$RecommendationsResponseCopyWithImpl<$Res>
    implements $RecommendationsResponseCopyWith<$Res> {
  _$RecommendationsResponseCopyWithImpl(this._self, this._then);

  final RecommendationsResponse _self;
  final $Res Function(RecommendationsResponse) _then;

/// Create a copy of RecommendationsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questions = null,}) {
  return _then(_self.copyWith(
questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendationsResponse].
extension RecommendationsResponsePatterns on RecommendationsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendationsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendationsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendationsResponse value)  $default,){
final _that = this;
switch (_that) {
case _RecommendationsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendationsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendationsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuestionSummary> questions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendationsResponse() when $default != null:
return $default(_that.questions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuestionSummary> questions)  $default,) {final _that = this;
switch (_that) {
case _RecommendationsResponse():
return $default(_that.questions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuestionSummary> questions)?  $default,) {final _that = this;
switch (_that) {
case _RecommendationsResponse() when $default != null:
return $default(_that.questions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecommendationsResponse implements RecommendationsResponse {
  const _RecommendationsResponse({final  List<QuestionSummary> questions = const []}): _questions = questions;
  factory _RecommendationsResponse.fromJson(Map<String, dynamic> json) => _$RecommendationsResponseFromJson(json);

 final  List<QuestionSummary> _questions;
@override@JsonKey() List<QuestionSummary> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}


/// Create a copy of RecommendationsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationsResponseCopyWith<_RecommendationsResponse> get copyWith => __$RecommendationsResponseCopyWithImpl<_RecommendationsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendationsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendationsResponse&&const DeepCollectionEquality().equals(other._questions, _questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questions));

@override
String toString() {
  return 'RecommendationsResponse(questions: $questions)';
}


}

/// @nodoc
abstract mixin class _$RecommendationsResponseCopyWith<$Res> implements $RecommendationsResponseCopyWith<$Res> {
  factory _$RecommendationsResponseCopyWith(_RecommendationsResponse value, $Res Function(_RecommendationsResponse) _then) = __$RecommendationsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<QuestionSummary> questions
});




}
/// @nodoc
class __$RecommendationsResponseCopyWithImpl<$Res>
    implements _$RecommendationsResponseCopyWith<$Res> {
  __$RecommendationsResponseCopyWithImpl(this._self, this._then);

  final _RecommendationsResponse _self;
  final $Res Function(_RecommendationsResponse) _then;

/// Create a copy of RecommendationsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questions = null,}) {
  return _then(_RecommendationsResponse(
questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,
  ));
}


}

// dart format on

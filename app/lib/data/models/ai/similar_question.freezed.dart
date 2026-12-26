// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'similar_question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SimilarQuestion {

 String get questionUuid; String? get stem; String? get topicName; double? get score;
/// Create a copy of SimilarQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimilarQuestionCopyWith<SimilarQuestion> get copyWith => _$SimilarQuestionCopyWithImpl<SimilarQuestion>(this as SimilarQuestion, _$identity);

  /// Serializes this SimilarQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimilarQuestion&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.score, score) || other.score == score));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stem,topicName,score);

@override
String toString() {
  return 'SimilarQuestion(questionUuid: $questionUuid, stem: $stem, topicName: $topicName, score: $score)';
}


}

/// @nodoc
abstract mixin class $SimilarQuestionCopyWith<$Res>  {
  factory $SimilarQuestionCopyWith(SimilarQuestion value, $Res Function(SimilarQuestion) _then) = _$SimilarQuestionCopyWithImpl;
@useResult
$Res call({
 String questionUuid, String? stem, String? topicName, double? score
});




}
/// @nodoc
class _$SimilarQuestionCopyWithImpl<$Res>
    implements $SimilarQuestionCopyWith<$Res> {
  _$SimilarQuestionCopyWithImpl(this._self, this._then);

  final SimilarQuestion _self;
  final $Res Function(SimilarQuestion) _then;

/// Create a copy of SimilarQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? stem = freezed,Object? topicName = freezed,Object? score = freezed,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stem: freezed == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SimilarQuestion].
extension SimilarQuestionPatterns on SimilarQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimilarQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimilarQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimilarQuestion value)  $default,){
final _that = this;
switch (_that) {
case _SimilarQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimilarQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _SimilarQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  String? stem,  String? topicName,  double? score)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimilarQuestion() when $default != null:
return $default(_that.questionUuid,_that.stem,_that.topicName,_that.score);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  String? stem,  String? topicName,  double? score)  $default,) {final _that = this;
switch (_that) {
case _SimilarQuestion():
return $default(_that.questionUuid,_that.stem,_that.topicName,_that.score);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  String? stem,  String? topicName,  double? score)?  $default,) {final _that = this;
switch (_that) {
case _SimilarQuestion() when $default != null:
return $default(_that.questionUuid,_that.stem,_that.topicName,_that.score);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SimilarQuestion implements SimilarQuestion {
  const _SimilarQuestion({required this.questionUuid, this.stem, this.topicName, this.score});
  factory _SimilarQuestion.fromJson(Map<String, dynamic> json) => _$SimilarQuestionFromJson(json);

@override final  String questionUuid;
@override final  String? stem;
@override final  String? topicName;
@override final  double? score;

/// Create a copy of SimilarQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimilarQuestionCopyWith<_SimilarQuestion> get copyWith => __$SimilarQuestionCopyWithImpl<_SimilarQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimilarQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimilarQuestion&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.score, score) || other.score == score));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stem,topicName,score);

@override
String toString() {
  return 'SimilarQuestion(questionUuid: $questionUuid, stem: $stem, topicName: $topicName, score: $score)';
}


}

/// @nodoc
abstract mixin class _$SimilarQuestionCopyWith<$Res> implements $SimilarQuestionCopyWith<$Res> {
  factory _$SimilarQuestionCopyWith(_SimilarQuestion value, $Res Function(_SimilarQuestion) _then) = __$SimilarQuestionCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, String? stem, String? topicName, double? score
});




}
/// @nodoc
class __$SimilarQuestionCopyWithImpl<$Res>
    implements _$SimilarQuestionCopyWith<$Res> {
  __$SimilarQuestionCopyWithImpl(this._self, this._then);

  final _SimilarQuestion _self;
  final $Res Function(_SimilarQuestion) _then;

/// Create a copy of SimilarQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? stem = freezed,Object? topicName = freezed,Object? score = freezed,}) {
  return _then(_SimilarQuestion(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stem: freezed == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on

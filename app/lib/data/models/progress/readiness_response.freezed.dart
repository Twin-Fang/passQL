// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'readiness_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadinessResponse {

 double get score; double get accuracy; double get coverage; double get recency; String? get lastStudiedAt; int get recentAttemptCount; int get coveredTopicCount; int get activeTopicCount; int? get daysUntilExam; String get toneKey;
/// Create a copy of ReadinessResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadinessResponseCopyWith<ReadinessResponse> get copyWith => _$ReadinessResponseCopyWithImpl<ReadinessResponse>(this as ReadinessResponse, _$identity);

  /// Serializes this ReadinessResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadinessResponse&&(identical(other.score, score) || other.score == score)&&(identical(other.accuracy, accuracy) || other.accuracy == accuracy)&&(identical(other.coverage, coverage) || other.coverage == coverage)&&(identical(other.recency, recency) || other.recency == recency)&&(identical(other.lastStudiedAt, lastStudiedAt) || other.lastStudiedAt == lastStudiedAt)&&(identical(other.recentAttemptCount, recentAttemptCount) || other.recentAttemptCount == recentAttemptCount)&&(identical(other.coveredTopicCount, coveredTopicCount) || other.coveredTopicCount == coveredTopicCount)&&(identical(other.activeTopicCount, activeTopicCount) || other.activeTopicCount == activeTopicCount)&&(identical(other.daysUntilExam, daysUntilExam) || other.daysUntilExam == daysUntilExam)&&(identical(other.toneKey, toneKey) || other.toneKey == toneKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,accuracy,coverage,recency,lastStudiedAt,recentAttemptCount,coveredTopicCount,activeTopicCount,daysUntilExam,toneKey);

@override
String toString() {
  return 'ReadinessResponse(score: $score, accuracy: $accuracy, coverage: $coverage, recency: $recency, lastStudiedAt: $lastStudiedAt, recentAttemptCount: $recentAttemptCount, coveredTopicCount: $coveredTopicCount, activeTopicCount: $activeTopicCount, daysUntilExam: $daysUntilExam, toneKey: $toneKey)';
}


}

/// @nodoc
abstract mixin class $ReadinessResponseCopyWith<$Res>  {
  factory $ReadinessResponseCopyWith(ReadinessResponse value, $Res Function(ReadinessResponse) _then) = _$ReadinessResponseCopyWithImpl;
@useResult
$Res call({
 double score, double accuracy, double coverage, double recency, String? lastStudiedAt, int recentAttemptCount, int coveredTopicCount, int activeTopicCount, int? daysUntilExam, String toneKey
});




}
/// @nodoc
class _$ReadinessResponseCopyWithImpl<$Res>
    implements $ReadinessResponseCopyWith<$Res> {
  _$ReadinessResponseCopyWithImpl(this._self, this._then);

  final ReadinessResponse _self;
  final $Res Function(ReadinessResponse) _then;

/// Create a copy of ReadinessResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? accuracy = null,Object? coverage = null,Object? recency = null,Object? lastStudiedAt = freezed,Object? recentAttemptCount = null,Object? coveredTopicCount = null,Object? activeTopicCount = null,Object? daysUntilExam = freezed,Object? toneKey = null,}) {
  return _then(_self.copyWith(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,accuracy: null == accuracy ? _self.accuracy : accuracy // ignore: cast_nullable_to_non_nullable
as double,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as double,recency: null == recency ? _self.recency : recency // ignore: cast_nullable_to_non_nullable
as double,lastStudiedAt: freezed == lastStudiedAt ? _self.lastStudiedAt : lastStudiedAt // ignore: cast_nullable_to_non_nullable
as String?,recentAttemptCount: null == recentAttemptCount ? _self.recentAttemptCount : recentAttemptCount // ignore: cast_nullable_to_non_nullable
as int,coveredTopicCount: null == coveredTopicCount ? _self.coveredTopicCount : coveredTopicCount // ignore: cast_nullable_to_non_nullable
as int,activeTopicCount: null == activeTopicCount ? _self.activeTopicCount : activeTopicCount // ignore: cast_nullable_to_non_nullable
as int,daysUntilExam: freezed == daysUntilExam ? _self.daysUntilExam : daysUntilExam // ignore: cast_nullable_to_non_nullable
as int?,toneKey: null == toneKey ? _self.toneKey : toneKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadinessResponse].
extension ReadinessResponsePatterns on ReadinessResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadinessResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadinessResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadinessResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReadinessResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadinessResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReadinessResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double score,  double accuracy,  double coverage,  double recency,  String? lastStudiedAt,  int recentAttemptCount,  int coveredTopicCount,  int activeTopicCount,  int? daysUntilExam,  String toneKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadinessResponse() when $default != null:
return $default(_that.score,_that.accuracy,_that.coverage,_that.recency,_that.lastStudiedAt,_that.recentAttemptCount,_that.coveredTopicCount,_that.activeTopicCount,_that.daysUntilExam,_that.toneKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double score,  double accuracy,  double coverage,  double recency,  String? lastStudiedAt,  int recentAttemptCount,  int coveredTopicCount,  int activeTopicCount,  int? daysUntilExam,  String toneKey)  $default,) {final _that = this;
switch (_that) {
case _ReadinessResponse():
return $default(_that.score,_that.accuracy,_that.coverage,_that.recency,_that.lastStudiedAt,_that.recentAttemptCount,_that.coveredTopicCount,_that.activeTopicCount,_that.daysUntilExam,_that.toneKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double score,  double accuracy,  double coverage,  double recency,  String? lastStudiedAt,  int recentAttemptCount,  int coveredTopicCount,  int activeTopicCount,  int? daysUntilExam,  String toneKey)?  $default,) {final _that = this;
switch (_that) {
case _ReadinessResponse() when $default != null:
return $default(_that.score,_that.accuracy,_that.coverage,_that.recency,_that.lastStudiedAt,_that.recentAttemptCount,_that.coveredTopicCount,_that.activeTopicCount,_that.daysUntilExam,_that.toneKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadinessResponse implements ReadinessResponse {
  const _ReadinessResponse({required this.score, required this.accuracy, required this.coverage, required this.recency, this.lastStudiedAt, required this.recentAttemptCount, required this.coveredTopicCount, required this.activeTopicCount, this.daysUntilExam, required this.toneKey});
  factory _ReadinessResponse.fromJson(Map<String, dynamic> json) => _$ReadinessResponseFromJson(json);

@override final  double score;
@override final  double accuracy;
@override final  double coverage;
@override final  double recency;
@override final  String? lastStudiedAt;
@override final  int recentAttemptCount;
@override final  int coveredTopicCount;
@override final  int activeTopicCount;
@override final  int? daysUntilExam;
@override final  String toneKey;

/// Create a copy of ReadinessResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadinessResponseCopyWith<_ReadinessResponse> get copyWith => __$ReadinessResponseCopyWithImpl<_ReadinessResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadinessResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadinessResponse&&(identical(other.score, score) || other.score == score)&&(identical(other.accuracy, accuracy) || other.accuracy == accuracy)&&(identical(other.coverage, coverage) || other.coverage == coverage)&&(identical(other.recency, recency) || other.recency == recency)&&(identical(other.lastStudiedAt, lastStudiedAt) || other.lastStudiedAt == lastStudiedAt)&&(identical(other.recentAttemptCount, recentAttemptCount) || other.recentAttemptCount == recentAttemptCount)&&(identical(other.coveredTopicCount, coveredTopicCount) || other.coveredTopicCount == coveredTopicCount)&&(identical(other.activeTopicCount, activeTopicCount) || other.activeTopicCount == activeTopicCount)&&(identical(other.daysUntilExam, daysUntilExam) || other.daysUntilExam == daysUntilExam)&&(identical(other.toneKey, toneKey) || other.toneKey == toneKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,accuracy,coverage,recency,lastStudiedAt,recentAttemptCount,coveredTopicCount,activeTopicCount,daysUntilExam,toneKey);

@override
String toString() {
  return 'ReadinessResponse(score: $score, accuracy: $accuracy, coverage: $coverage, recency: $recency, lastStudiedAt: $lastStudiedAt, recentAttemptCount: $recentAttemptCount, coveredTopicCount: $coveredTopicCount, activeTopicCount: $activeTopicCount, daysUntilExam: $daysUntilExam, toneKey: $toneKey)';
}


}

/// @nodoc
abstract mixin class _$ReadinessResponseCopyWith<$Res> implements $ReadinessResponseCopyWith<$Res> {
  factory _$ReadinessResponseCopyWith(_ReadinessResponse value, $Res Function(_ReadinessResponse) _then) = __$ReadinessResponseCopyWithImpl;
@override @useResult
$Res call({
 double score, double accuracy, double coverage, double recency, String? lastStudiedAt, int recentAttemptCount, int coveredTopicCount, int activeTopicCount, int? daysUntilExam, String toneKey
});




}
/// @nodoc
class __$ReadinessResponseCopyWithImpl<$Res>
    implements _$ReadinessResponseCopyWith<$Res> {
  __$ReadinessResponseCopyWithImpl(this._self, this._then);

  final _ReadinessResponse _self;
  final $Res Function(_ReadinessResponse) _then;

/// Create a copy of ReadinessResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? accuracy = null,Object? coverage = null,Object? recency = null,Object? lastStudiedAt = freezed,Object? recentAttemptCount = null,Object? coveredTopicCount = null,Object? activeTopicCount = null,Object? daysUntilExam = freezed,Object? toneKey = null,}) {
  return _then(_ReadinessResponse(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,accuracy: null == accuracy ? _self.accuracy : accuracy // ignore: cast_nullable_to_non_nullable
as double,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as double,recency: null == recency ? _self.recency : recency // ignore: cast_nullable_to_non_nullable
as double,lastStudiedAt: freezed == lastStudiedAt ? _self.lastStudiedAt : lastStudiedAt // ignore: cast_nullable_to_non_nullable
as String?,recentAttemptCount: null == recentAttemptCount ? _self.recentAttemptCount : recentAttemptCount // ignore: cast_nullable_to_non_nullable
as int,coveredTopicCount: null == coveredTopicCount ? _self.coveredTopicCount : coveredTopicCount // ignore: cast_nullable_to_non_nullable
as int,activeTopicCount: null == activeTopicCount ? _self.activeTopicCount : activeTopicCount // ignore: cast_nullable_to_non_nullable
as int,daysUntilExam: freezed == daysUntilExam ? _self.daysUntilExam : daysUntilExam // ignore: cast_nullable_to_non_nullable
as int?,toneKey: null == toneKey ? _self.toneKey : toneKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on

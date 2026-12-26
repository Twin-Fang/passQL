// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionSummary {

 String get questionUuid; String? get topicCode; String? get topicName; String? get stemPreview; int? get difficulty; String? get executionMode; String? get createdAt;// 최신 출제 경향 반영 문제 ('최신 경향' 배지, 구버전 서버면 false, #523)
 bool get isLatestTrend;
/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionSummaryCopyWith<QuestionSummary> get copyWith => _$QuestionSummaryCopyWithImpl<QuestionSummary>(this as QuestionSummary, _$identity);

  /// Serializes this QuestionSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionSummary&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.executionMode, executionMode) || other.executionMode == executionMode)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isLatestTrend, isLatestTrend) || other.isLatestTrend == isLatestTrend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,topicCode,topicName,stemPreview,difficulty,executionMode,createdAt,isLatestTrend);

@override
String toString() {
  return 'QuestionSummary(questionUuid: $questionUuid, topicCode: $topicCode, topicName: $topicName, stemPreview: $stemPreview, difficulty: $difficulty, executionMode: $executionMode, createdAt: $createdAt, isLatestTrend: $isLatestTrend)';
}


}

/// @nodoc
abstract mixin class $QuestionSummaryCopyWith<$Res>  {
  factory $QuestionSummaryCopyWith(QuestionSummary value, $Res Function(QuestionSummary) _then) = _$QuestionSummaryCopyWithImpl;
@useResult
$Res call({
 String questionUuid, String? topicCode, String? topicName, String? stemPreview, int? difficulty, String? executionMode, String? createdAt, bool isLatestTrend
});




}
/// @nodoc
class _$QuestionSummaryCopyWithImpl<$Res>
    implements $QuestionSummaryCopyWith<$Res> {
  _$QuestionSummaryCopyWithImpl(this._self, this._then);

  final QuestionSummary _self;
  final $Res Function(QuestionSummary) _then;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? topicCode = freezed,Object? topicName = freezed,Object? stemPreview = freezed,Object? difficulty = freezed,Object? executionMode = freezed,Object? createdAt = freezed,Object? isLatestTrend = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicCode: freezed == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,stemPreview: freezed == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,executionMode: freezed == executionMode ? _self.executionMode : executionMode // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,isLatestTrend: null == isLatestTrend ? _self.isLatestTrend : isLatestTrend // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionSummary].
extension QuestionSummaryPatterns on QuestionSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionSummary value)  $default,){
final _that = this;
switch (_that) {
case _QuestionSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionSummary value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  String? topicCode,  String? topicName,  String? stemPreview,  int? difficulty,  String? executionMode,  String? createdAt,  bool isLatestTrend)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
return $default(_that.questionUuid,_that.topicCode,_that.topicName,_that.stemPreview,_that.difficulty,_that.executionMode,_that.createdAt,_that.isLatestTrend);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  String? topicCode,  String? topicName,  String? stemPreview,  int? difficulty,  String? executionMode,  String? createdAt,  bool isLatestTrend)  $default,) {final _that = this;
switch (_that) {
case _QuestionSummary():
return $default(_that.questionUuid,_that.topicCode,_that.topicName,_that.stemPreview,_that.difficulty,_that.executionMode,_that.createdAt,_that.isLatestTrend);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  String? topicCode,  String? topicName,  String? stemPreview,  int? difficulty,  String? executionMode,  String? createdAt,  bool isLatestTrend)?  $default,) {final _that = this;
switch (_that) {
case _QuestionSummary() when $default != null:
return $default(_that.questionUuid,_that.topicCode,_that.topicName,_that.stemPreview,_that.difficulty,_that.executionMode,_that.createdAt,_that.isLatestTrend);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionSummary implements QuestionSummary {
  const _QuestionSummary({required this.questionUuid, this.topicCode, this.topicName, this.stemPreview, this.difficulty, this.executionMode, this.createdAt, this.isLatestTrend = false});
  factory _QuestionSummary.fromJson(Map<String, dynamic> json) => _$QuestionSummaryFromJson(json);

@override final  String questionUuid;
@override final  String? topicCode;
@override final  String? topicName;
@override final  String? stemPreview;
@override final  int? difficulty;
@override final  String? executionMode;
@override final  String? createdAt;
// 최신 출제 경향 반영 문제 ('최신 경향' 배지, 구버전 서버면 false, #523)
@override@JsonKey() final  bool isLatestTrend;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionSummaryCopyWith<_QuestionSummary> get copyWith => __$QuestionSummaryCopyWithImpl<_QuestionSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionSummary&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.executionMode, executionMode) || other.executionMode == executionMode)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isLatestTrend, isLatestTrend) || other.isLatestTrend == isLatestTrend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,topicCode,topicName,stemPreview,difficulty,executionMode,createdAt,isLatestTrend);

@override
String toString() {
  return 'QuestionSummary(questionUuid: $questionUuid, topicCode: $topicCode, topicName: $topicName, stemPreview: $stemPreview, difficulty: $difficulty, executionMode: $executionMode, createdAt: $createdAt, isLatestTrend: $isLatestTrend)';
}


}

/// @nodoc
abstract mixin class _$QuestionSummaryCopyWith<$Res> implements $QuestionSummaryCopyWith<$Res> {
  factory _$QuestionSummaryCopyWith(_QuestionSummary value, $Res Function(_QuestionSummary) _then) = __$QuestionSummaryCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, String? topicCode, String? topicName, String? stemPreview, int? difficulty, String? executionMode, String? createdAt, bool isLatestTrend
});




}
/// @nodoc
class __$QuestionSummaryCopyWithImpl<$Res>
    implements _$QuestionSummaryCopyWith<$Res> {
  __$QuestionSummaryCopyWithImpl(this._self, this._then);

  final _QuestionSummary _self;
  final $Res Function(_QuestionSummary) _then;

/// Create a copy of QuestionSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? topicCode = freezed,Object? topicName = freezed,Object? stemPreview = freezed,Object? difficulty = freezed,Object? executionMode = freezed,Object? createdAt = freezed,Object? isLatestTrend = null,}) {
  return _then(_QuestionSummary(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicCode: freezed == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,stemPreview: freezed == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,executionMode: freezed == executionMode ? _self.executionMode : executionMode // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,isLatestTrend: null == isLatestTrend ? _self.isLatestTrend : isLatestTrend // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

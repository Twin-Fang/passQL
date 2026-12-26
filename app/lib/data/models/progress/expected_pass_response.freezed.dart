// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expected_pass_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpectedPassSubjectAverage {

@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; String get subjectName;// 최근 응시 과목 평균 점수 (소수 1자리)
 double get averageScore; int get maxScore;// 과락 기준 점수 (미만이면 과락)
 int get failBelowScore;// 평균이 과락 기준 + 4점 이하
 bool get isFailRisk;
/// Create a copy of ExpectedPassSubjectAverage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpectedPassSubjectAverageCopyWith<ExpectedPassSubjectAverage> get copyWith => _$ExpectedPassSubjectAverageCopyWithImpl<ExpectedPassSubjectAverage>(this as ExpectedPassSubjectAverage, _$identity);

  /// Serializes this ExpectedPassSubjectAverage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpectedPassSubjectAverage&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore)&&(identical(other.isFailRisk, isFailRisk) || other.isFailRisk == isFailRisk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,subjectName,averageScore,maxScore,failBelowScore,isFailRisk);

@override
String toString() {
  return 'ExpectedPassSubjectAverage(subject: $subject, subjectName: $subjectName, averageScore: $averageScore, maxScore: $maxScore, failBelowScore: $failBelowScore, isFailRisk: $isFailRisk)';
}


}

/// @nodoc
abstract mixin class $ExpectedPassSubjectAverageCopyWith<$Res>  {
  factory $ExpectedPassSubjectAverageCopyWith(ExpectedPassSubjectAverage value, $Res Function(ExpectedPassSubjectAverage) _then) = _$ExpectedPassSubjectAverageCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String subjectName, double averageScore, int maxScore, int failBelowScore, bool isFailRisk
});




}
/// @nodoc
class _$ExpectedPassSubjectAverageCopyWithImpl<$Res>
    implements $ExpectedPassSubjectAverageCopyWith<$Res> {
  _$ExpectedPassSubjectAverageCopyWithImpl(this._self, this._then);

  final ExpectedPassSubjectAverage _self;
  final $Res Function(ExpectedPassSubjectAverage) _then;

/// Create a copy of ExpectedPassSubjectAverage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? subjectName = null,Object? averageScore = null,Object? maxScore = null,Object? failBelowScore = null,Object? isFailRisk = null,}) {
  return _then(_self.copyWith(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,averageScore: null == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,isFailRisk: null == isFailRisk ? _self.isFailRisk : isFailRisk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpectedPassSubjectAverage].
extension ExpectedPassSubjectAveragePatterns on ExpectedPassSubjectAverage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpectedPassSubjectAverage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpectedPassSubjectAverage value)  $default,){
final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpectedPassSubjectAverage value)?  $default,){
final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String subjectName,  double averageScore,  int maxScore,  int failBelowScore,  bool isFailRisk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage() when $default != null:
return $default(_that.subject,_that.subjectName,_that.averageScore,_that.maxScore,_that.failBelowScore,_that.isFailRisk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String subjectName,  double averageScore,  int maxScore,  int failBelowScore,  bool isFailRisk)  $default,) {final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage():
return $default(_that.subject,_that.subjectName,_that.averageScore,_that.maxScore,_that.failBelowScore,_that.isFailRisk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String subjectName,  double averageScore,  int maxScore,  int failBelowScore,  bool isFailRisk)?  $default,) {final _that = this;
switch (_that) {
case _ExpectedPassSubjectAverage() when $default != null:
return $default(_that.subject,_that.subjectName,_that.averageScore,_that.maxScore,_that.failBelowScore,_that.isFailRisk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpectedPassSubjectAverage implements ExpectedPassSubjectAverage {
  const _ExpectedPassSubjectAverage({@JsonKey(unknownEnumValue: MockExamSubject.unknown) this.subject = MockExamSubject.unknown, this.subjectName = '', this.averageScore = 0, this.maxScore = 0, this.failBelowScore = 0, this.isFailRisk = false});
  factory _ExpectedPassSubjectAverage.fromJson(Map<String, dynamic> json) => _$ExpectedPassSubjectAverageFromJson(json);

@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override@JsonKey() final  String subjectName;
// 최근 응시 과목 평균 점수 (소수 1자리)
@override@JsonKey() final  double averageScore;
@override@JsonKey() final  int maxScore;
// 과락 기준 점수 (미만이면 과락)
@override@JsonKey() final  int failBelowScore;
// 평균이 과락 기준 + 4점 이하
@override@JsonKey() final  bool isFailRisk;

/// Create a copy of ExpectedPassSubjectAverage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpectedPassSubjectAverageCopyWith<_ExpectedPassSubjectAverage> get copyWith => __$ExpectedPassSubjectAverageCopyWithImpl<_ExpectedPassSubjectAverage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpectedPassSubjectAverageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpectedPassSubjectAverage&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore)&&(identical(other.isFailRisk, isFailRisk) || other.isFailRisk == isFailRisk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,subjectName,averageScore,maxScore,failBelowScore,isFailRisk);

@override
String toString() {
  return 'ExpectedPassSubjectAverage(subject: $subject, subjectName: $subjectName, averageScore: $averageScore, maxScore: $maxScore, failBelowScore: $failBelowScore, isFailRisk: $isFailRisk)';
}


}

/// @nodoc
abstract mixin class _$ExpectedPassSubjectAverageCopyWith<$Res> implements $ExpectedPassSubjectAverageCopyWith<$Res> {
  factory _$ExpectedPassSubjectAverageCopyWith(_ExpectedPassSubjectAverage value, $Res Function(_ExpectedPassSubjectAverage) _then) = __$ExpectedPassSubjectAverageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String subjectName, double averageScore, int maxScore, int failBelowScore, bool isFailRisk
});




}
/// @nodoc
class __$ExpectedPassSubjectAverageCopyWithImpl<$Res>
    implements _$ExpectedPassSubjectAverageCopyWith<$Res> {
  __$ExpectedPassSubjectAverageCopyWithImpl(this._self, this._then);

  final _ExpectedPassSubjectAverage _self;
  final $Res Function(_ExpectedPassSubjectAverage) _then;

/// Create a copy of ExpectedPassSubjectAverage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? subjectName = null,Object? averageScore = null,Object? maxScore = null,Object? failBelowScore = null,Object? isFailRisk = null,}) {
  return _then(_ExpectedPassSubjectAverage(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,averageScore: null == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,isFailRisk: null == isFailRisk ? _self.isFailRisk : isFailRisk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ExpectedPassResponse {

 int? get expectedPassPercent; double? get averageScore; int get basisAttemptCount; int get passedAttemptCount; int get passScore; List<ExpectedPassSubjectAverage> get subjectAverages;// 공식 최근 연도 합격률 (%)
 double? get officialPassRatePercent; int? get officialStatisticYear;
/// Create a copy of ExpectedPassResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpectedPassResponseCopyWith<ExpectedPassResponse> get copyWith => _$ExpectedPassResponseCopyWithImpl<ExpectedPassResponse>(this as ExpectedPassResponse, _$identity);

  /// Serializes this ExpectedPassResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpectedPassResponse&&(identical(other.expectedPassPercent, expectedPassPercent) || other.expectedPassPercent == expectedPassPercent)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.basisAttemptCount, basisAttemptCount) || other.basisAttemptCount == basisAttemptCount)&&(identical(other.passedAttemptCount, passedAttemptCount) || other.passedAttemptCount == passedAttemptCount)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&const DeepCollectionEquality().equals(other.subjectAverages, subjectAverages)&&(identical(other.officialPassRatePercent, officialPassRatePercent) || other.officialPassRatePercent == officialPassRatePercent)&&(identical(other.officialStatisticYear, officialStatisticYear) || other.officialStatisticYear == officialStatisticYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expectedPassPercent,averageScore,basisAttemptCount,passedAttemptCount,passScore,const DeepCollectionEquality().hash(subjectAverages),officialPassRatePercent,officialStatisticYear);

@override
String toString() {
  return 'ExpectedPassResponse(expectedPassPercent: $expectedPassPercent, averageScore: $averageScore, basisAttemptCount: $basisAttemptCount, passedAttemptCount: $passedAttemptCount, passScore: $passScore, subjectAverages: $subjectAverages, officialPassRatePercent: $officialPassRatePercent, officialStatisticYear: $officialStatisticYear)';
}


}

/// @nodoc
abstract mixin class $ExpectedPassResponseCopyWith<$Res>  {
  factory $ExpectedPassResponseCopyWith(ExpectedPassResponse value, $Res Function(ExpectedPassResponse) _then) = _$ExpectedPassResponseCopyWithImpl;
@useResult
$Res call({
 int? expectedPassPercent, double? averageScore, int basisAttemptCount, int passedAttemptCount, int passScore, List<ExpectedPassSubjectAverage> subjectAverages, double? officialPassRatePercent, int? officialStatisticYear
});




}
/// @nodoc
class _$ExpectedPassResponseCopyWithImpl<$Res>
    implements $ExpectedPassResponseCopyWith<$Res> {
  _$ExpectedPassResponseCopyWithImpl(this._self, this._then);

  final ExpectedPassResponse _self;
  final $Res Function(ExpectedPassResponse) _then;

/// Create a copy of ExpectedPassResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedPassPercent = freezed,Object? averageScore = freezed,Object? basisAttemptCount = null,Object? passedAttemptCount = null,Object? passScore = null,Object? subjectAverages = null,Object? officialPassRatePercent = freezed,Object? officialStatisticYear = freezed,}) {
  return _then(_self.copyWith(
expectedPassPercent: freezed == expectedPassPercent ? _self.expectedPassPercent : expectedPassPercent // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,basisAttemptCount: null == basisAttemptCount ? _self.basisAttemptCount : basisAttemptCount // ignore: cast_nullable_to_non_nullable
as int,passedAttemptCount: null == passedAttemptCount ? _self.passedAttemptCount : passedAttemptCount // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,subjectAverages: null == subjectAverages ? _self.subjectAverages : subjectAverages // ignore: cast_nullable_to_non_nullable
as List<ExpectedPassSubjectAverage>,officialPassRatePercent: freezed == officialPassRatePercent ? _self.officialPassRatePercent : officialPassRatePercent // ignore: cast_nullable_to_non_nullable
as double?,officialStatisticYear: freezed == officialStatisticYear ? _self.officialStatisticYear : officialStatisticYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpectedPassResponse].
extension ExpectedPassResponsePatterns on ExpectedPassResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpectedPassResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpectedPassResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpectedPassResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpectedPassResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpectedPassResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpectedPassResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? expectedPassPercent,  double? averageScore,  int basisAttemptCount,  int passedAttemptCount,  int passScore,  List<ExpectedPassSubjectAverage> subjectAverages,  double? officialPassRatePercent,  int? officialStatisticYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpectedPassResponse() when $default != null:
return $default(_that.expectedPassPercent,_that.averageScore,_that.basisAttemptCount,_that.passedAttemptCount,_that.passScore,_that.subjectAverages,_that.officialPassRatePercent,_that.officialStatisticYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? expectedPassPercent,  double? averageScore,  int basisAttemptCount,  int passedAttemptCount,  int passScore,  List<ExpectedPassSubjectAverage> subjectAverages,  double? officialPassRatePercent,  int? officialStatisticYear)  $default,) {final _that = this;
switch (_that) {
case _ExpectedPassResponse():
return $default(_that.expectedPassPercent,_that.averageScore,_that.basisAttemptCount,_that.passedAttemptCount,_that.passScore,_that.subjectAverages,_that.officialPassRatePercent,_that.officialStatisticYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? expectedPassPercent,  double? averageScore,  int basisAttemptCount,  int passedAttemptCount,  int passScore,  List<ExpectedPassSubjectAverage> subjectAverages,  double? officialPassRatePercent,  int? officialStatisticYear)?  $default,) {final _that = this;
switch (_that) {
case _ExpectedPassResponse() when $default != null:
return $default(_that.expectedPassPercent,_that.averageScore,_that.basisAttemptCount,_that.passedAttemptCount,_that.passScore,_that.subjectAverages,_that.officialPassRatePercent,_that.officialStatisticYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpectedPassResponse extends ExpectedPassResponse {
  const _ExpectedPassResponse({this.expectedPassPercent, this.averageScore, this.basisAttemptCount = 0, this.passedAttemptCount = 0, this.passScore = 0, final  List<ExpectedPassSubjectAverage> subjectAverages = const [], this.officialPassRatePercent, this.officialStatisticYear}): _subjectAverages = subjectAverages,super._();
  factory _ExpectedPassResponse.fromJson(Map<String, dynamic> json) => _$ExpectedPassResponseFromJson(json);

@override final  int? expectedPassPercent;
@override final  double? averageScore;
@override@JsonKey() final  int basisAttemptCount;
@override@JsonKey() final  int passedAttemptCount;
@override@JsonKey() final  int passScore;
 final  List<ExpectedPassSubjectAverage> _subjectAverages;
@override@JsonKey() List<ExpectedPassSubjectAverage> get subjectAverages {
  if (_subjectAverages is EqualUnmodifiableListView) return _subjectAverages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjectAverages);
}

// 공식 최근 연도 합격률 (%)
@override final  double? officialPassRatePercent;
@override final  int? officialStatisticYear;

/// Create a copy of ExpectedPassResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpectedPassResponseCopyWith<_ExpectedPassResponse> get copyWith => __$ExpectedPassResponseCopyWithImpl<_ExpectedPassResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpectedPassResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpectedPassResponse&&(identical(other.expectedPassPercent, expectedPassPercent) || other.expectedPassPercent == expectedPassPercent)&&(identical(other.averageScore, averageScore) || other.averageScore == averageScore)&&(identical(other.basisAttemptCount, basisAttemptCount) || other.basisAttemptCount == basisAttemptCount)&&(identical(other.passedAttemptCount, passedAttemptCount) || other.passedAttemptCount == passedAttemptCount)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&const DeepCollectionEquality().equals(other._subjectAverages, _subjectAverages)&&(identical(other.officialPassRatePercent, officialPassRatePercent) || other.officialPassRatePercent == officialPassRatePercent)&&(identical(other.officialStatisticYear, officialStatisticYear) || other.officialStatisticYear == officialStatisticYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expectedPassPercent,averageScore,basisAttemptCount,passedAttemptCount,passScore,const DeepCollectionEquality().hash(_subjectAverages),officialPassRatePercent,officialStatisticYear);

@override
String toString() {
  return 'ExpectedPassResponse(expectedPassPercent: $expectedPassPercent, averageScore: $averageScore, basisAttemptCount: $basisAttemptCount, passedAttemptCount: $passedAttemptCount, passScore: $passScore, subjectAverages: $subjectAverages, officialPassRatePercent: $officialPassRatePercent, officialStatisticYear: $officialStatisticYear)';
}


}

/// @nodoc
abstract mixin class _$ExpectedPassResponseCopyWith<$Res> implements $ExpectedPassResponseCopyWith<$Res> {
  factory _$ExpectedPassResponseCopyWith(_ExpectedPassResponse value, $Res Function(_ExpectedPassResponse) _then) = __$ExpectedPassResponseCopyWithImpl;
@override @useResult
$Res call({
 int? expectedPassPercent, double? averageScore, int basisAttemptCount, int passedAttemptCount, int passScore, List<ExpectedPassSubjectAverage> subjectAverages, double? officialPassRatePercent, int? officialStatisticYear
});




}
/// @nodoc
class __$ExpectedPassResponseCopyWithImpl<$Res>
    implements _$ExpectedPassResponseCopyWith<$Res> {
  __$ExpectedPassResponseCopyWithImpl(this._self, this._then);

  final _ExpectedPassResponse _self;
  final $Res Function(_ExpectedPassResponse) _then;

/// Create a copy of ExpectedPassResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedPassPercent = freezed,Object? averageScore = freezed,Object? basisAttemptCount = null,Object? passedAttemptCount = null,Object? passScore = null,Object? subjectAverages = null,Object? officialPassRatePercent = freezed,Object? officialStatisticYear = freezed,}) {
  return _then(_ExpectedPassResponse(
expectedPassPercent: freezed == expectedPassPercent ? _self.expectedPassPercent : expectedPassPercent // ignore: cast_nullable_to_non_nullable
as int?,averageScore: freezed == averageScore ? _self.averageScore : averageScore // ignore: cast_nullable_to_non_nullable
as double?,basisAttemptCount: null == basisAttemptCount ? _self.basisAttemptCount : basisAttemptCount // ignore: cast_nullable_to_non_nullable
as int,passedAttemptCount: null == passedAttemptCount ? _self.passedAttemptCount : passedAttemptCount // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,subjectAverages: null == subjectAverages ? _self._subjectAverages : subjectAverages // ignore: cast_nullable_to_non_nullable
as List<ExpectedPassSubjectAverage>,officialPassRatePercent: freezed == officialPassRatePercent ? _self.officialPassRatePercent : officialPassRatePercent // ignore: cast_nullable_to_non_nullable
as double?,officialStatisticYear: freezed == officialStatisticYear ? _self.officialStatisticYear : officialStatisticYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on

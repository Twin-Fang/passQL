// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_exam_round_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MockExamRoundListResponse {

 MockExamRule get examRule; MockExamInProgressAttempt? get inProgressAttempt; List<MockExamRoundSummary> get rounds;
/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamRoundListResponseCopyWith<MockExamRoundListResponse> get copyWith => _$MockExamRoundListResponseCopyWithImpl<MockExamRoundListResponse>(this as MockExamRoundListResponse, _$identity);

  /// Serializes this MockExamRoundListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamRoundListResponse&&(identical(other.examRule, examRule) || other.examRule == examRule)&&(identical(other.inProgressAttempt, inProgressAttempt) || other.inProgressAttempt == inProgressAttempt)&&const DeepCollectionEquality().equals(other.rounds, rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examRule,inProgressAttempt,const DeepCollectionEquality().hash(rounds));

@override
String toString() {
  return 'MockExamRoundListResponse(examRule: $examRule, inProgressAttempt: $inProgressAttempt, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class $MockExamRoundListResponseCopyWith<$Res>  {
  factory $MockExamRoundListResponseCopyWith(MockExamRoundListResponse value, $Res Function(MockExamRoundListResponse) _then) = _$MockExamRoundListResponseCopyWithImpl;
@useResult
$Res call({
 MockExamRule examRule, MockExamInProgressAttempt? inProgressAttempt, List<MockExamRoundSummary> rounds
});


$MockExamRuleCopyWith<$Res> get examRule;$MockExamInProgressAttemptCopyWith<$Res>? get inProgressAttempt;

}
/// @nodoc
class _$MockExamRoundListResponseCopyWithImpl<$Res>
    implements $MockExamRoundListResponseCopyWith<$Res> {
  _$MockExamRoundListResponseCopyWithImpl(this._self, this._then);

  final MockExamRoundListResponse _self;
  final $Res Function(MockExamRoundListResponse) _then;

/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examRule = null,Object? inProgressAttempt = freezed,Object? rounds = null,}) {
  return _then(_self.copyWith(
examRule: null == examRule ? _self.examRule : examRule // ignore: cast_nullable_to_non_nullable
as MockExamRule,inProgressAttempt: freezed == inProgressAttempt ? _self.inProgressAttempt : inProgressAttempt // ignore: cast_nullable_to_non_nullable
as MockExamInProgressAttempt?,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<MockExamRoundSummary>,
  ));
}
/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamRuleCopyWith<$Res> get examRule {
  
  return $MockExamRuleCopyWith<$Res>(_self.examRule, (value) {
    return _then(_self.copyWith(examRule: value));
  });
}/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamInProgressAttemptCopyWith<$Res>? get inProgressAttempt {
    if (_self.inProgressAttempt == null) {
    return null;
  }

  return $MockExamInProgressAttemptCopyWith<$Res>(_self.inProgressAttempt!, (value) {
    return _then(_self.copyWith(inProgressAttempt: value));
  });
}
}


/// Adds pattern-matching-related methods to [MockExamRoundListResponse].
extension MockExamRoundListResponsePatterns on MockExamRoundListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamRoundListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamRoundListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamRoundListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamRoundListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamRoundListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamRoundListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MockExamRule examRule,  MockExamInProgressAttempt? inProgressAttempt,  List<MockExamRoundSummary> rounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamRoundListResponse() when $default != null:
return $default(_that.examRule,_that.inProgressAttempt,_that.rounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MockExamRule examRule,  MockExamInProgressAttempt? inProgressAttempt,  List<MockExamRoundSummary> rounds)  $default,) {final _that = this;
switch (_that) {
case _MockExamRoundListResponse():
return $default(_that.examRule,_that.inProgressAttempt,_that.rounds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MockExamRule examRule,  MockExamInProgressAttempt? inProgressAttempt,  List<MockExamRoundSummary> rounds)?  $default,) {final _that = this;
switch (_that) {
case _MockExamRoundListResponse() when $default != null:
return $default(_that.examRule,_that.inProgressAttempt,_that.rounds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamRoundListResponse implements MockExamRoundListResponse {
  const _MockExamRoundListResponse({required this.examRule, this.inProgressAttempt, final  List<MockExamRoundSummary> rounds = const []}): _rounds = rounds;
  factory _MockExamRoundListResponse.fromJson(Map<String, dynamic> json) => _$MockExamRoundListResponseFromJson(json);

@override final  MockExamRule examRule;
@override final  MockExamInProgressAttempt? inProgressAttempt;
 final  List<MockExamRoundSummary> _rounds;
@override@JsonKey() List<MockExamRoundSummary> get rounds {
  if (_rounds is EqualUnmodifiableListView) return _rounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rounds);
}


/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamRoundListResponseCopyWith<_MockExamRoundListResponse> get copyWith => __$MockExamRoundListResponseCopyWithImpl<_MockExamRoundListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamRoundListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamRoundListResponse&&(identical(other.examRule, examRule) || other.examRule == examRule)&&(identical(other.inProgressAttempt, inProgressAttempt) || other.inProgressAttempt == inProgressAttempt)&&const DeepCollectionEquality().equals(other._rounds, _rounds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examRule,inProgressAttempt,const DeepCollectionEquality().hash(_rounds));

@override
String toString() {
  return 'MockExamRoundListResponse(examRule: $examRule, inProgressAttempt: $inProgressAttempt, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class _$MockExamRoundListResponseCopyWith<$Res> implements $MockExamRoundListResponseCopyWith<$Res> {
  factory _$MockExamRoundListResponseCopyWith(_MockExamRoundListResponse value, $Res Function(_MockExamRoundListResponse) _then) = __$MockExamRoundListResponseCopyWithImpl;
@override @useResult
$Res call({
 MockExamRule examRule, MockExamInProgressAttempt? inProgressAttempt, List<MockExamRoundSummary> rounds
});


@override $MockExamRuleCopyWith<$Res> get examRule;@override $MockExamInProgressAttemptCopyWith<$Res>? get inProgressAttempt;

}
/// @nodoc
class __$MockExamRoundListResponseCopyWithImpl<$Res>
    implements _$MockExamRoundListResponseCopyWith<$Res> {
  __$MockExamRoundListResponseCopyWithImpl(this._self, this._then);

  final _MockExamRoundListResponse _self;
  final $Res Function(_MockExamRoundListResponse) _then;

/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examRule = null,Object? inProgressAttempt = freezed,Object? rounds = null,}) {
  return _then(_MockExamRoundListResponse(
examRule: null == examRule ? _self.examRule : examRule // ignore: cast_nullable_to_non_nullable
as MockExamRule,inProgressAttempt: freezed == inProgressAttempt ? _self.inProgressAttempt : inProgressAttempt // ignore: cast_nullable_to_non_nullable
as MockExamInProgressAttempt?,rounds: null == rounds ? _self._rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<MockExamRoundSummary>,
  ));
}

/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamRuleCopyWith<$Res> get examRule {
  
  return $MockExamRuleCopyWith<$Res>(_self.examRule, (value) {
    return _then(_self.copyWith(examRule: value));
  });
}/// Create a copy of MockExamRoundListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamInProgressAttemptCopyWith<$Res>? get inProgressAttempt {
    if (_self.inProgressAttempt == null) {
    return null;
  }

  return $MockExamInProgressAttemptCopyWith<$Res>(_self.inProgressAttempt!, (value) {
    return _then(_self.copyWith(inProgressAttempt: value));
  });
}
}


/// @nodoc
mixin _$MockExamRule {

 int get questionCount; int get durationMinutes; int get maxScore; int get passScore; int get pointsPerQuestion; List<MockExamSubjectRule> get subjects;
/// Create a copy of MockExamRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamRuleCopyWith<MockExamRule> get copyWith => _$MockExamRuleCopyWithImpl<MockExamRule>(this as MockExamRule, _$identity);

  /// Serializes this MockExamRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamRule&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.pointsPerQuestion, pointsPerQuestion) || other.pointsPerQuestion == pointsPerQuestion)&&const DeepCollectionEquality().equals(other.subjects, subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionCount,durationMinutes,maxScore,passScore,pointsPerQuestion,const DeepCollectionEquality().hash(subjects));

@override
String toString() {
  return 'MockExamRule(questionCount: $questionCount, durationMinutes: $durationMinutes, maxScore: $maxScore, passScore: $passScore, pointsPerQuestion: $pointsPerQuestion, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class $MockExamRuleCopyWith<$Res>  {
  factory $MockExamRuleCopyWith(MockExamRule value, $Res Function(MockExamRule) _then) = _$MockExamRuleCopyWithImpl;
@useResult
$Res call({
 int questionCount, int durationMinutes, int maxScore, int passScore, int pointsPerQuestion, List<MockExamSubjectRule> subjects
});




}
/// @nodoc
class _$MockExamRuleCopyWithImpl<$Res>
    implements $MockExamRuleCopyWith<$Res> {
  _$MockExamRuleCopyWithImpl(this._self, this._then);

  final MockExamRule _self;
  final $Res Function(MockExamRule) _then;

/// Create a copy of MockExamRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionCount = null,Object? durationMinutes = null,Object? maxScore = null,Object? passScore = null,Object? pointsPerQuestion = null,Object? subjects = null,}) {
  return _then(_self.copyWith(
questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,pointsPerQuestion: null == pointsPerQuestion ? _self.pointsPerQuestion : pointsPerQuestion // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<MockExamSubjectRule>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamRule].
extension MockExamRulePatterns on MockExamRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamRule value)  $default,){
final _that = this;
switch (_that) {
case _MockExamRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamRule value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionCount,  int durationMinutes,  int maxScore,  int passScore,  int pointsPerQuestion,  List<MockExamSubjectRule> subjects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamRule() when $default != null:
return $default(_that.questionCount,_that.durationMinutes,_that.maxScore,_that.passScore,_that.pointsPerQuestion,_that.subjects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionCount,  int durationMinutes,  int maxScore,  int passScore,  int pointsPerQuestion,  List<MockExamSubjectRule> subjects)  $default,) {final _that = this;
switch (_that) {
case _MockExamRule():
return $default(_that.questionCount,_that.durationMinutes,_that.maxScore,_that.passScore,_that.pointsPerQuestion,_that.subjects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionCount,  int durationMinutes,  int maxScore,  int passScore,  int pointsPerQuestion,  List<MockExamSubjectRule> subjects)?  $default,) {final _that = this;
switch (_that) {
case _MockExamRule() when $default != null:
return $default(_that.questionCount,_that.durationMinutes,_that.maxScore,_that.passScore,_that.pointsPerQuestion,_that.subjects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamRule implements MockExamRule {
  const _MockExamRule({required this.questionCount, required this.durationMinutes, required this.maxScore, required this.passScore, required this.pointsPerQuestion, final  List<MockExamSubjectRule> subjects = const []}): _subjects = subjects;
  factory _MockExamRule.fromJson(Map<String, dynamic> json) => _$MockExamRuleFromJson(json);

@override final  int questionCount;
@override final  int durationMinutes;
@override final  int maxScore;
@override final  int passScore;
@override final  int pointsPerQuestion;
 final  List<MockExamSubjectRule> _subjects;
@override@JsonKey() List<MockExamSubjectRule> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}


/// Create a copy of MockExamRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamRuleCopyWith<_MockExamRule> get copyWith => __$MockExamRuleCopyWithImpl<_MockExamRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamRuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamRule&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.pointsPerQuestion, pointsPerQuestion) || other.pointsPerQuestion == pointsPerQuestion)&&const DeepCollectionEquality().equals(other._subjects, _subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionCount,durationMinutes,maxScore,passScore,pointsPerQuestion,const DeepCollectionEquality().hash(_subjects));

@override
String toString() {
  return 'MockExamRule(questionCount: $questionCount, durationMinutes: $durationMinutes, maxScore: $maxScore, passScore: $passScore, pointsPerQuestion: $pointsPerQuestion, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class _$MockExamRuleCopyWith<$Res> implements $MockExamRuleCopyWith<$Res> {
  factory _$MockExamRuleCopyWith(_MockExamRule value, $Res Function(_MockExamRule) _then) = __$MockExamRuleCopyWithImpl;
@override @useResult
$Res call({
 int questionCount, int durationMinutes, int maxScore, int passScore, int pointsPerQuestion, List<MockExamSubjectRule> subjects
});




}
/// @nodoc
class __$MockExamRuleCopyWithImpl<$Res>
    implements _$MockExamRuleCopyWith<$Res> {
  __$MockExamRuleCopyWithImpl(this._self, this._then);

  final _MockExamRule _self;
  final $Res Function(_MockExamRule) _then;

/// Create a copy of MockExamRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionCount = null,Object? durationMinutes = null,Object? maxScore = null,Object? passScore = null,Object? pointsPerQuestion = null,Object? subjects = null,}) {
  return _then(_MockExamRule(
questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,pointsPerQuestion: null == pointsPerQuestion ? _self.pointsPerQuestion : pointsPerQuestion // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<MockExamSubjectRule>,
  ));
}


}


/// @nodoc
mixin _$MockExamSubjectRule {

@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; String get name; int get questionCount; int get maxScore; int get failBelowScore;
/// Create a copy of MockExamSubjectRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamSubjectRuleCopyWith<MockExamSubjectRule> get copyWith => _$MockExamSubjectRuleCopyWithImpl<MockExamSubjectRule>(this as MockExamSubjectRule, _$identity);

  /// Serializes this MockExamSubjectRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamSubjectRule&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,name,questionCount,maxScore,failBelowScore);

@override
String toString() {
  return 'MockExamSubjectRule(subject: $subject, name: $name, questionCount: $questionCount, maxScore: $maxScore, failBelowScore: $failBelowScore)';
}


}

/// @nodoc
abstract mixin class $MockExamSubjectRuleCopyWith<$Res>  {
  factory $MockExamSubjectRuleCopyWith(MockExamSubjectRule value, $Res Function(MockExamSubjectRule) _then) = _$MockExamSubjectRuleCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String name, int questionCount, int maxScore, int failBelowScore
});




}
/// @nodoc
class _$MockExamSubjectRuleCopyWithImpl<$Res>
    implements $MockExamSubjectRuleCopyWith<$Res> {
  _$MockExamSubjectRuleCopyWithImpl(this._self, this._then);

  final MockExamSubjectRule _self;
  final $Res Function(MockExamSubjectRule) _then;

/// Create a copy of MockExamSubjectRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? name = null,Object? questionCount = null,Object? maxScore = null,Object? failBelowScore = null,}) {
  return _then(_self.copyWith(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamSubjectRule].
extension MockExamSubjectRulePatterns on MockExamSubjectRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamSubjectRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamSubjectRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamSubjectRule value)  $default,){
final _that = this;
switch (_that) {
case _MockExamSubjectRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamSubjectRule value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamSubjectRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int questionCount,  int maxScore,  int failBelowScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamSubjectRule() when $default != null:
return $default(_that.subject,_that.name,_that.questionCount,_that.maxScore,_that.failBelowScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int questionCount,  int maxScore,  int failBelowScore)  $default,) {final _that = this;
switch (_that) {
case _MockExamSubjectRule():
return $default(_that.subject,_that.name,_that.questionCount,_that.maxScore,_that.failBelowScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int questionCount,  int maxScore,  int failBelowScore)?  $default,) {final _that = this;
switch (_that) {
case _MockExamSubjectRule() when $default != null:
return $default(_that.subject,_that.name,_that.questionCount,_that.maxScore,_that.failBelowScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamSubjectRule implements MockExamSubjectRule {
  const _MockExamSubjectRule({@JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, required this.name, required this.questionCount, required this.maxScore, required this.failBelowScore});
  factory _MockExamSubjectRule.fromJson(Map<String, dynamic> json) => _$MockExamSubjectRuleFromJson(json);

@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  String name;
@override final  int questionCount;
@override final  int maxScore;
@override final  int failBelowScore;

/// Create a copy of MockExamSubjectRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamSubjectRuleCopyWith<_MockExamSubjectRule> get copyWith => __$MockExamSubjectRuleCopyWithImpl<_MockExamSubjectRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamSubjectRuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamSubjectRule&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,name,questionCount,maxScore,failBelowScore);

@override
String toString() {
  return 'MockExamSubjectRule(subject: $subject, name: $name, questionCount: $questionCount, maxScore: $maxScore, failBelowScore: $failBelowScore)';
}


}

/// @nodoc
abstract mixin class _$MockExamSubjectRuleCopyWith<$Res> implements $MockExamSubjectRuleCopyWith<$Res> {
  factory _$MockExamSubjectRuleCopyWith(_MockExamSubjectRule value, $Res Function(_MockExamSubjectRule) _then) = __$MockExamSubjectRuleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String name, int questionCount, int maxScore, int failBelowScore
});




}
/// @nodoc
class __$MockExamSubjectRuleCopyWithImpl<$Res>
    implements _$MockExamSubjectRuleCopyWith<$Res> {
  __$MockExamSubjectRuleCopyWithImpl(this._self, this._then);

  final _MockExamSubjectRule _self;
  final $Res Function(_MockExamSubjectRule) _then;

/// Create a copy of MockExamSubjectRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? name = null,Object? questionCount = null,Object? maxScore = null,Object? failBelowScore = null,}) {
  return _then(_MockExamSubjectRule(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MockExamInProgressAttempt {

 String get attemptUuid; String get roundUuid; int get roundNumber; String get title; int get remainingSeconds; int get answeredCount;
/// Create a copy of MockExamInProgressAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamInProgressAttemptCopyWith<MockExamInProgressAttempt> get copyWith => _$MockExamInProgressAttemptCopyWithImpl<MockExamInProgressAttempt>(this as MockExamInProgressAttempt, _$identity);

  /// Serializes this MockExamInProgressAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamInProgressAttempt&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.answeredCount, answeredCount) || other.answeredCount == answeredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundUuid,roundNumber,title,remainingSeconds,answeredCount);

@override
String toString() {
  return 'MockExamInProgressAttempt(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, remainingSeconds: $remainingSeconds, answeredCount: $answeredCount)';
}


}

/// @nodoc
abstract mixin class $MockExamInProgressAttemptCopyWith<$Res>  {
  factory $MockExamInProgressAttemptCopyWith(MockExamInProgressAttempt value, $Res Function(MockExamInProgressAttempt) _then) = _$MockExamInProgressAttemptCopyWithImpl;
@useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title, int remainingSeconds, int answeredCount
});




}
/// @nodoc
class _$MockExamInProgressAttemptCopyWithImpl<$Res>
    implements $MockExamInProgressAttemptCopyWith<$Res> {
  _$MockExamInProgressAttemptCopyWithImpl(this._self, this._then);

  final MockExamInProgressAttempt _self;
  final $Res Function(MockExamInProgressAttempt) _then;

/// Create a copy of MockExamInProgressAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? remainingSeconds = null,Object? answeredCount = null,}) {
  return _then(_self.copyWith(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,answeredCount: null == answeredCount ? _self.answeredCount : answeredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamInProgressAttempt].
extension MockExamInProgressAttemptPatterns on MockExamInProgressAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamInProgressAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamInProgressAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamInProgressAttempt value)  $default,){
final _that = this;
switch (_that) {
case _MockExamInProgressAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamInProgressAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamInProgressAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title,  int remainingSeconds,  int answeredCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamInProgressAttempt() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.remainingSeconds,_that.answeredCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title,  int remainingSeconds,  int answeredCount)  $default,) {final _that = this;
switch (_that) {
case _MockExamInProgressAttempt():
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.remainingSeconds,_that.answeredCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title,  int remainingSeconds,  int answeredCount)?  $default,) {final _that = this;
switch (_that) {
case _MockExamInProgressAttempt() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.remainingSeconds,_that.answeredCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamInProgressAttempt implements MockExamInProgressAttempt {
  const _MockExamInProgressAttempt({required this.attemptUuid, required this.roundUuid, required this.roundNumber, required this.title, required this.remainingSeconds, required this.answeredCount});
  factory _MockExamInProgressAttempt.fromJson(Map<String, dynamic> json) => _$MockExamInProgressAttemptFromJson(json);

@override final  String attemptUuid;
@override final  String roundUuid;
@override final  int roundNumber;
@override final  String title;
@override final  int remainingSeconds;
@override final  int answeredCount;

/// Create a copy of MockExamInProgressAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamInProgressAttemptCopyWith<_MockExamInProgressAttempt> get copyWith => __$MockExamInProgressAttemptCopyWithImpl<_MockExamInProgressAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamInProgressAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamInProgressAttempt&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.answeredCount, answeredCount) || other.answeredCount == answeredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundUuid,roundNumber,title,remainingSeconds,answeredCount);

@override
String toString() {
  return 'MockExamInProgressAttempt(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, remainingSeconds: $remainingSeconds, answeredCount: $answeredCount)';
}


}

/// @nodoc
abstract mixin class _$MockExamInProgressAttemptCopyWith<$Res> implements $MockExamInProgressAttemptCopyWith<$Res> {
  factory _$MockExamInProgressAttemptCopyWith(_MockExamInProgressAttempt value, $Res Function(_MockExamInProgressAttempt) _then) = __$MockExamInProgressAttemptCopyWithImpl;
@override @useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title, int remainingSeconds, int answeredCount
});




}
/// @nodoc
class __$MockExamInProgressAttemptCopyWithImpl<$Res>
    implements _$MockExamInProgressAttemptCopyWith<$Res> {
  __$MockExamInProgressAttemptCopyWithImpl(this._self, this._then);

  final _MockExamInProgressAttempt _self;
  final $Res Function(_MockExamInProgressAttempt) _then;

/// Create a copy of MockExamInProgressAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? remainingSeconds = null,Object? answeredCount = null,}) {
  return _then(_MockExamInProgressAttempt(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,answeredCount: null == answeredCount ? _self.answeredCount : answeredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MockExamRoundSummary {

 String get roundUuid; int get roundNumber; String get title;// 회차 종류·실제 시험 회차(기출만, #1079)·시험일(기출 실제 시험일, FINAL 대상 시험일 #1084)
@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType get roundType; int? get examRoundNumber; String? get examDate; bool get isFreeTrialRound;// 무료 기출 회차 (가장 최근 기출, 체험 횟수와 별개, #1079)
 bool get isFreePastExamRound; bool get canStart;@JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown) MockExamStartBlockReason? get startBlockReason;// 학습 모드 가능 (PRO 또는 무료 체험·무료 기출 회차, #1084)
 bool get canStudy;// 문항 평균 난이도 1~5 (#1084)
 double? get averageDifficulty; int get submittedAttemptCount; int? get bestScore;/// 최고 점수 응시(동점이면 최근)의 합격 여부·불합격 이유 (과락 포함 서버 판정)
 bool? get bestAttemptIsPassed;@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason? get bestAttemptFailReason; MockExamLastAttempt? get lastAttempt;// 기출 회차의 가답안·OMR 가채점이 열려 있음 (#1151)
 bool get hasExamAnswerKey;
/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamRoundSummaryCopyWith<MockExamRoundSummary> get copyWith => _$MockExamRoundSummaryCopyWithImpl<MockExamRoundSummary>(this as MockExamRoundSummary, _$identity);

  /// Serializes this MockExamRoundSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamRoundSummary&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.roundType, roundType) || other.roundType == roundType)&&(identical(other.examRoundNumber, examRoundNumber) || other.examRoundNumber == examRoundNumber)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.isFreeTrialRound, isFreeTrialRound) || other.isFreeTrialRound == isFreeTrialRound)&&(identical(other.isFreePastExamRound, isFreePastExamRound) || other.isFreePastExamRound == isFreePastExamRound)&&(identical(other.canStart, canStart) || other.canStart == canStart)&&(identical(other.startBlockReason, startBlockReason) || other.startBlockReason == startBlockReason)&&(identical(other.canStudy, canStudy) || other.canStudy == canStudy)&&(identical(other.averageDifficulty, averageDifficulty) || other.averageDifficulty == averageDifficulty)&&(identical(other.submittedAttemptCount, submittedAttemptCount) || other.submittedAttemptCount == submittedAttemptCount)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.bestAttemptIsPassed, bestAttemptIsPassed) || other.bestAttemptIsPassed == bestAttemptIsPassed)&&(identical(other.bestAttemptFailReason, bestAttemptFailReason) || other.bestAttemptFailReason == bestAttemptFailReason)&&(identical(other.lastAttempt, lastAttempt) || other.lastAttempt == lastAttempt)&&(identical(other.hasExamAnswerKey, hasExamAnswerKey) || other.hasExamAnswerKey == hasExamAnswerKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roundUuid,roundNumber,title,roundType,examRoundNumber,examDate,isFreeTrialRound,isFreePastExamRound,canStart,startBlockReason,canStudy,averageDifficulty,submittedAttemptCount,bestScore,bestAttemptIsPassed,bestAttemptFailReason,lastAttempt,hasExamAnswerKey);

@override
String toString() {
  return 'MockExamRoundSummary(roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, roundType: $roundType, examRoundNumber: $examRoundNumber, examDate: $examDate, isFreeTrialRound: $isFreeTrialRound, isFreePastExamRound: $isFreePastExamRound, canStart: $canStart, startBlockReason: $startBlockReason, canStudy: $canStudy, averageDifficulty: $averageDifficulty, submittedAttemptCount: $submittedAttemptCount, bestScore: $bestScore, bestAttemptIsPassed: $bestAttemptIsPassed, bestAttemptFailReason: $bestAttemptFailReason, lastAttempt: $lastAttempt, hasExamAnswerKey: $hasExamAnswerKey)';
}


}

/// @nodoc
abstract mixin class $MockExamRoundSummaryCopyWith<$Res>  {
  factory $MockExamRoundSummaryCopyWith(MockExamRoundSummary value, $Res Function(MockExamRoundSummary) _then) = _$MockExamRoundSummaryCopyWithImpl;
@useResult
$Res call({
 String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType roundType, int? examRoundNumber, String? examDate, bool isFreeTrialRound, bool isFreePastExamRound, bool canStart,@JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown) MockExamStartBlockReason? startBlockReason, bool canStudy, double? averageDifficulty, int submittedAttemptCount, int? bestScore, bool? bestAttemptIsPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason? bestAttemptFailReason, MockExamLastAttempt? lastAttempt, bool hasExamAnswerKey
});


$MockExamLastAttemptCopyWith<$Res>? get lastAttempt;

}
/// @nodoc
class _$MockExamRoundSummaryCopyWithImpl<$Res>
    implements $MockExamRoundSummaryCopyWith<$Res> {
  _$MockExamRoundSummaryCopyWithImpl(this._self, this._then);

  final MockExamRoundSummary _self;
  final $Res Function(MockExamRoundSummary) _then;

/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? roundType = null,Object? examRoundNumber = freezed,Object? examDate = freezed,Object? isFreeTrialRound = null,Object? isFreePastExamRound = null,Object? canStart = null,Object? startBlockReason = freezed,Object? canStudy = null,Object? averageDifficulty = freezed,Object? submittedAttemptCount = null,Object? bestScore = freezed,Object? bestAttemptIsPassed = freezed,Object? bestAttemptFailReason = freezed,Object? lastAttempt = freezed,Object? hasExamAnswerKey = null,}) {
  return _then(_self.copyWith(
roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,roundType: null == roundType ? _self.roundType : roundType // ignore: cast_nullable_to_non_nullable
as MockExamRoundType,examRoundNumber: freezed == examRoundNumber ? _self.examRoundNumber : examRoundNumber // ignore: cast_nullable_to_non_nullable
as int?,examDate: freezed == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String?,isFreeTrialRound: null == isFreeTrialRound ? _self.isFreeTrialRound : isFreeTrialRound // ignore: cast_nullable_to_non_nullable
as bool,isFreePastExamRound: null == isFreePastExamRound ? _self.isFreePastExamRound : isFreePastExamRound // ignore: cast_nullable_to_non_nullable
as bool,canStart: null == canStart ? _self.canStart : canStart // ignore: cast_nullable_to_non_nullable
as bool,startBlockReason: freezed == startBlockReason ? _self.startBlockReason : startBlockReason // ignore: cast_nullable_to_non_nullable
as MockExamStartBlockReason?,canStudy: null == canStudy ? _self.canStudy : canStudy // ignore: cast_nullable_to_non_nullable
as bool,averageDifficulty: freezed == averageDifficulty ? _self.averageDifficulty : averageDifficulty // ignore: cast_nullable_to_non_nullable
as double?,submittedAttemptCount: null == submittedAttemptCount ? _self.submittedAttemptCount : submittedAttemptCount // ignore: cast_nullable_to_non_nullable
as int,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int?,bestAttemptIsPassed: freezed == bestAttemptIsPassed ? _self.bestAttemptIsPassed : bestAttemptIsPassed // ignore: cast_nullable_to_non_nullable
as bool?,bestAttemptFailReason: freezed == bestAttemptFailReason ? _self.bestAttemptFailReason : bestAttemptFailReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason?,lastAttempt: freezed == lastAttempt ? _self.lastAttempt : lastAttempt // ignore: cast_nullable_to_non_nullable
as MockExamLastAttempt?,hasExamAnswerKey: null == hasExamAnswerKey ? _self.hasExamAnswerKey : hasExamAnswerKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamLastAttemptCopyWith<$Res>? get lastAttempt {
    if (_self.lastAttempt == null) {
    return null;
  }

  return $MockExamLastAttemptCopyWith<$Res>(_self.lastAttempt!, (value) {
    return _then(_self.copyWith(lastAttempt: value));
  });
}
}


/// Adds pattern-matching-related methods to [MockExamRoundSummary].
extension MockExamRoundSummaryPatterns on MockExamRoundSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamRoundSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamRoundSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamRoundSummary value)  $default,){
final _that = this;
switch (_that) {
case _MockExamRoundSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamRoundSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamRoundSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType,  int? examRoundNumber,  String? examDate,  bool isFreeTrialRound,  bool isFreePastExamRound,  bool canStart, @JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown)  MockExamStartBlockReason? startBlockReason,  bool canStudy,  double? averageDifficulty,  int submittedAttemptCount,  int? bestScore,  bool? bestAttemptIsPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason? bestAttemptFailReason,  MockExamLastAttempt? lastAttempt,  bool hasExamAnswerKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamRoundSummary() when $default != null:
return $default(_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.examRoundNumber,_that.examDate,_that.isFreeTrialRound,_that.isFreePastExamRound,_that.canStart,_that.startBlockReason,_that.canStudy,_that.averageDifficulty,_that.submittedAttemptCount,_that.bestScore,_that.bestAttemptIsPassed,_that.bestAttemptFailReason,_that.lastAttempt,_that.hasExamAnswerKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType,  int? examRoundNumber,  String? examDate,  bool isFreeTrialRound,  bool isFreePastExamRound,  bool canStart, @JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown)  MockExamStartBlockReason? startBlockReason,  bool canStudy,  double? averageDifficulty,  int submittedAttemptCount,  int? bestScore,  bool? bestAttemptIsPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason? bestAttemptFailReason,  MockExamLastAttempt? lastAttempt,  bool hasExamAnswerKey)  $default,) {final _that = this;
switch (_that) {
case _MockExamRoundSummary():
return $default(_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.examRoundNumber,_that.examDate,_that.isFreeTrialRound,_that.isFreePastExamRound,_that.canStart,_that.startBlockReason,_that.canStudy,_that.averageDifficulty,_that.submittedAttemptCount,_that.bestScore,_that.bestAttemptIsPassed,_that.bestAttemptFailReason,_that.lastAttempt,_that.hasExamAnswerKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType,  int? examRoundNumber,  String? examDate,  bool isFreeTrialRound,  bool isFreePastExamRound,  bool canStart, @JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown)  MockExamStartBlockReason? startBlockReason,  bool canStudy,  double? averageDifficulty,  int submittedAttemptCount,  int? bestScore,  bool? bestAttemptIsPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason? bestAttemptFailReason,  MockExamLastAttempt? lastAttempt,  bool hasExamAnswerKey)?  $default,) {final _that = this;
switch (_that) {
case _MockExamRoundSummary() when $default != null:
return $default(_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.examRoundNumber,_that.examDate,_that.isFreeTrialRound,_that.isFreePastExamRound,_that.canStart,_that.startBlockReason,_that.canStudy,_that.averageDifficulty,_that.submittedAttemptCount,_that.bestScore,_that.bestAttemptIsPassed,_that.bestAttemptFailReason,_that.lastAttempt,_that.hasExamAnswerKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamRoundSummary implements MockExamRoundSummary {
  const _MockExamRoundSummary({required this.roundUuid, required this.roundNumber, required this.title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown) this.roundType = MockExamRoundType.mock, this.examRoundNumber, this.examDate, required this.isFreeTrialRound, this.isFreePastExamRound = false, required this.canStart, @JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown) this.startBlockReason, this.canStudy = false, this.averageDifficulty, required this.submittedAttemptCount, this.bestScore, this.bestAttemptIsPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown) this.bestAttemptFailReason, this.lastAttempt, this.hasExamAnswerKey = false});
  factory _MockExamRoundSummary.fromJson(Map<String, dynamic> json) => _$MockExamRoundSummaryFromJson(json);

@override final  String roundUuid;
@override final  int roundNumber;
@override final  String title;
// 회차 종류·실제 시험 회차(기출만, #1079)·시험일(기출 실제 시험일, FINAL 대상 시험일 #1084)
@override@JsonKey(unknownEnumValue: MockExamRoundType.unknown) final  MockExamRoundType roundType;
@override final  int? examRoundNumber;
@override final  String? examDate;
@override final  bool isFreeTrialRound;
// 무료 기출 회차 (가장 최근 기출, 체험 횟수와 별개, #1079)
@override@JsonKey() final  bool isFreePastExamRound;
@override final  bool canStart;
@override@JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown) final  MockExamStartBlockReason? startBlockReason;
// 학습 모드 가능 (PRO 또는 무료 체험·무료 기출 회차, #1084)
@override@JsonKey() final  bool canStudy;
// 문항 평균 난이도 1~5 (#1084)
@override final  double? averageDifficulty;
@override final  int submittedAttemptCount;
@override final  int? bestScore;
/// 최고 점수 응시(동점이면 최근)의 합격 여부·불합격 이유 (과락 포함 서버 판정)
@override final  bool? bestAttemptIsPassed;
@override@JsonKey(unknownEnumValue: MockExamFailReason.unknown) final  MockExamFailReason? bestAttemptFailReason;
@override final  MockExamLastAttempt? lastAttempt;
// 기출 회차의 가답안·OMR 가채점이 열려 있음 (#1151)
@override@JsonKey() final  bool hasExamAnswerKey;

/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamRoundSummaryCopyWith<_MockExamRoundSummary> get copyWith => __$MockExamRoundSummaryCopyWithImpl<_MockExamRoundSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamRoundSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamRoundSummary&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.roundType, roundType) || other.roundType == roundType)&&(identical(other.examRoundNumber, examRoundNumber) || other.examRoundNumber == examRoundNumber)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.isFreeTrialRound, isFreeTrialRound) || other.isFreeTrialRound == isFreeTrialRound)&&(identical(other.isFreePastExamRound, isFreePastExamRound) || other.isFreePastExamRound == isFreePastExamRound)&&(identical(other.canStart, canStart) || other.canStart == canStart)&&(identical(other.startBlockReason, startBlockReason) || other.startBlockReason == startBlockReason)&&(identical(other.canStudy, canStudy) || other.canStudy == canStudy)&&(identical(other.averageDifficulty, averageDifficulty) || other.averageDifficulty == averageDifficulty)&&(identical(other.submittedAttemptCount, submittedAttemptCount) || other.submittedAttemptCount == submittedAttemptCount)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.bestAttemptIsPassed, bestAttemptIsPassed) || other.bestAttemptIsPassed == bestAttemptIsPassed)&&(identical(other.bestAttemptFailReason, bestAttemptFailReason) || other.bestAttemptFailReason == bestAttemptFailReason)&&(identical(other.lastAttempt, lastAttempt) || other.lastAttempt == lastAttempt)&&(identical(other.hasExamAnswerKey, hasExamAnswerKey) || other.hasExamAnswerKey == hasExamAnswerKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roundUuid,roundNumber,title,roundType,examRoundNumber,examDate,isFreeTrialRound,isFreePastExamRound,canStart,startBlockReason,canStudy,averageDifficulty,submittedAttemptCount,bestScore,bestAttemptIsPassed,bestAttemptFailReason,lastAttempt,hasExamAnswerKey);

@override
String toString() {
  return 'MockExamRoundSummary(roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, roundType: $roundType, examRoundNumber: $examRoundNumber, examDate: $examDate, isFreeTrialRound: $isFreeTrialRound, isFreePastExamRound: $isFreePastExamRound, canStart: $canStart, startBlockReason: $startBlockReason, canStudy: $canStudy, averageDifficulty: $averageDifficulty, submittedAttemptCount: $submittedAttemptCount, bestScore: $bestScore, bestAttemptIsPassed: $bestAttemptIsPassed, bestAttemptFailReason: $bestAttemptFailReason, lastAttempt: $lastAttempt, hasExamAnswerKey: $hasExamAnswerKey)';
}


}

/// @nodoc
abstract mixin class _$MockExamRoundSummaryCopyWith<$Res> implements $MockExamRoundSummaryCopyWith<$Res> {
  factory _$MockExamRoundSummaryCopyWith(_MockExamRoundSummary value, $Res Function(_MockExamRoundSummary) _then) = __$MockExamRoundSummaryCopyWithImpl;
@override @useResult
$Res call({
 String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType roundType, int? examRoundNumber, String? examDate, bool isFreeTrialRound, bool isFreePastExamRound, bool canStart,@JsonKey(unknownEnumValue: MockExamStartBlockReason.unknown) MockExamStartBlockReason? startBlockReason, bool canStudy, double? averageDifficulty, int submittedAttemptCount, int? bestScore, bool? bestAttemptIsPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason? bestAttemptFailReason, MockExamLastAttempt? lastAttempt, bool hasExamAnswerKey
});


@override $MockExamLastAttemptCopyWith<$Res>? get lastAttempt;

}
/// @nodoc
class __$MockExamRoundSummaryCopyWithImpl<$Res>
    implements _$MockExamRoundSummaryCopyWith<$Res> {
  __$MockExamRoundSummaryCopyWithImpl(this._self, this._then);

  final _MockExamRoundSummary _self;
  final $Res Function(_MockExamRoundSummary) _then;

/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? roundType = null,Object? examRoundNumber = freezed,Object? examDate = freezed,Object? isFreeTrialRound = null,Object? isFreePastExamRound = null,Object? canStart = null,Object? startBlockReason = freezed,Object? canStudy = null,Object? averageDifficulty = freezed,Object? submittedAttemptCount = null,Object? bestScore = freezed,Object? bestAttemptIsPassed = freezed,Object? bestAttemptFailReason = freezed,Object? lastAttempt = freezed,Object? hasExamAnswerKey = null,}) {
  return _then(_MockExamRoundSummary(
roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,roundType: null == roundType ? _self.roundType : roundType // ignore: cast_nullable_to_non_nullable
as MockExamRoundType,examRoundNumber: freezed == examRoundNumber ? _self.examRoundNumber : examRoundNumber // ignore: cast_nullable_to_non_nullable
as int?,examDate: freezed == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String?,isFreeTrialRound: null == isFreeTrialRound ? _self.isFreeTrialRound : isFreeTrialRound // ignore: cast_nullable_to_non_nullable
as bool,isFreePastExamRound: null == isFreePastExamRound ? _self.isFreePastExamRound : isFreePastExamRound // ignore: cast_nullable_to_non_nullable
as bool,canStart: null == canStart ? _self.canStart : canStart // ignore: cast_nullable_to_non_nullable
as bool,startBlockReason: freezed == startBlockReason ? _self.startBlockReason : startBlockReason // ignore: cast_nullable_to_non_nullable
as MockExamStartBlockReason?,canStudy: null == canStudy ? _self.canStudy : canStudy // ignore: cast_nullable_to_non_nullable
as bool,averageDifficulty: freezed == averageDifficulty ? _self.averageDifficulty : averageDifficulty // ignore: cast_nullable_to_non_nullable
as double?,submittedAttemptCount: null == submittedAttemptCount ? _self.submittedAttemptCount : submittedAttemptCount // ignore: cast_nullable_to_non_nullable
as int,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int?,bestAttemptIsPassed: freezed == bestAttemptIsPassed ? _self.bestAttemptIsPassed : bestAttemptIsPassed // ignore: cast_nullable_to_non_nullable
as bool?,bestAttemptFailReason: freezed == bestAttemptFailReason ? _self.bestAttemptFailReason : bestAttemptFailReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason?,lastAttempt: freezed == lastAttempt ? _self.lastAttempt : lastAttempt // ignore: cast_nullable_to_non_nullable
as MockExamLastAttempt?,hasExamAnswerKey: null == hasExamAnswerKey ? _self.hasExamAnswerKey : hasExamAnswerKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MockExamRoundSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamLastAttemptCopyWith<$Res>? get lastAttempt {
    if (_self.lastAttempt == null) {
    return null;
  }

  return $MockExamLastAttemptCopyWith<$Res>(_self.lastAttempt!, (value) {
    return _then(_self.copyWith(lastAttempt: value));
  });
}
}


/// @nodoc
mixin _$MockExamLastAttempt {

 String get attemptUuid;@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus get status; int? get totalScore; bool? get isPassed; String? get submittedAt;
/// Create a copy of MockExamLastAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamLastAttemptCopyWith<MockExamLastAttempt> get copyWith => _$MockExamLastAttemptCopyWithImpl<MockExamLastAttempt>(this as MockExamLastAttempt, _$identity);

  /// Serializes this MockExamLastAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamLastAttempt&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,status,totalScore,isPassed,submittedAt);

@override
String toString() {
  return 'MockExamLastAttempt(attemptUuid: $attemptUuid, status: $status, totalScore: $totalScore, isPassed: $isPassed, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class $MockExamLastAttemptCopyWith<$Res>  {
  factory $MockExamLastAttemptCopyWith(MockExamLastAttempt value, $Res Function(MockExamLastAttempt) _then) = _$MockExamLastAttemptCopyWithImpl;
@useResult
$Res call({
 String attemptUuid,@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus status, int? totalScore, bool? isPassed, String? submittedAt
});




}
/// @nodoc
class _$MockExamLastAttemptCopyWithImpl<$Res>
    implements $MockExamLastAttemptCopyWith<$Res> {
  _$MockExamLastAttemptCopyWithImpl(this._self, this._then);

  final MockExamLastAttempt _self;
  final $Res Function(MockExamLastAttempt) _then;

/// Create a copy of MockExamLastAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptUuid = null,Object? status = null,Object? totalScore = freezed,Object? isPassed = freezed,Object? submittedAt = freezed,}) {
  return _then(_self.copyWith(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MockExamAttemptStatus,totalScore: freezed == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int?,isPassed: freezed == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamLastAttempt].
extension MockExamLastAttemptPatterns on MockExamLastAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamLastAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamLastAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamLastAttempt value)  $default,){
final _that = this;
switch (_that) {
case _MockExamLastAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamLastAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamLastAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptUuid, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int? totalScore,  bool? isPassed,  String? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamLastAttempt() when $default != null:
return $default(_that.attemptUuid,_that.status,_that.totalScore,_that.isPassed,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptUuid, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int? totalScore,  bool? isPassed,  String? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _MockExamLastAttempt():
return $default(_that.attemptUuid,_that.status,_that.totalScore,_that.isPassed,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptUuid, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int? totalScore,  bool? isPassed,  String? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _MockExamLastAttempt() when $default != null:
return $default(_that.attemptUuid,_that.status,_that.totalScore,_that.isPassed,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamLastAttempt implements MockExamLastAttempt {
  const _MockExamLastAttempt({required this.attemptUuid, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) required this.status, this.totalScore, this.isPassed, this.submittedAt});
  factory _MockExamLastAttempt.fromJson(Map<String, dynamic> json) => _$MockExamLastAttemptFromJson(json);

@override final  String attemptUuid;
@override@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) final  MockExamAttemptStatus status;
@override final  int? totalScore;
@override final  bool? isPassed;
@override final  String? submittedAt;

/// Create a copy of MockExamLastAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamLastAttemptCopyWith<_MockExamLastAttempt> get copyWith => __$MockExamLastAttemptCopyWithImpl<_MockExamLastAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamLastAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamLastAttempt&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,status,totalScore,isPassed,submittedAt);

@override
String toString() {
  return 'MockExamLastAttempt(attemptUuid: $attemptUuid, status: $status, totalScore: $totalScore, isPassed: $isPassed, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$MockExamLastAttemptCopyWith<$Res> implements $MockExamLastAttemptCopyWith<$Res> {
  factory _$MockExamLastAttemptCopyWith(_MockExamLastAttempt value, $Res Function(_MockExamLastAttempt) _then) = __$MockExamLastAttemptCopyWithImpl;
@override @useResult
$Res call({
 String attemptUuid,@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus status, int? totalScore, bool? isPassed, String? submittedAt
});




}
/// @nodoc
class __$MockExamLastAttemptCopyWithImpl<$Res>
    implements _$MockExamLastAttemptCopyWith<$Res> {
  __$MockExamLastAttemptCopyWithImpl(this._self, this._then);

  final _MockExamLastAttempt _self;
  final $Res Function(_MockExamLastAttempt) _then;

/// Create a copy of MockExamLastAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptUuid = null,Object? status = null,Object? totalScore = freezed,Object? isPassed = freezed,Object? submittedAt = freezed,}) {
  return _then(_MockExamLastAttempt(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MockExamAttemptStatus,totalScore: freezed == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int?,isPassed: freezed == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

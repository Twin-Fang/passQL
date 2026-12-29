// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_answer_round_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExamAnswerRoundResponse {

 String get certType; int get roundNumber; String get title;// 시험일 yyyy-MM-dd
 String? get examDate;@JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown) ExamAnswerRoundStatus get status; String? get notice; ExamAnswerGradingRuleResponse? get gradingRule; int get participantCount; DateTime? get updatedAt; List<ExamAnswerItemResponse> get items;
/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerRoundResponseCopyWith<ExamAnswerRoundResponse> get copyWith => _$ExamAnswerRoundResponseCopyWithImpl<ExamAnswerRoundResponse>(this as ExamAnswerRoundResponse, _$identity);

  /// Serializes this ExamAnswerRoundResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerRoundResponse&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.gradingRule, gradingRule) || other.gradingRule == gradingRule)&&(identical(other.participantCount, participantCount) || other.participantCount == participantCount)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certType,roundNumber,title,examDate,status,notice,gradingRule,participantCount,updatedAt,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ExamAnswerRoundResponse(certType: $certType, roundNumber: $roundNumber, title: $title, examDate: $examDate, status: $status, notice: $notice, gradingRule: $gradingRule, participantCount: $participantCount, updatedAt: $updatedAt, items: $items)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerRoundResponseCopyWith<$Res>  {
  factory $ExamAnswerRoundResponseCopyWith(ExamAnswerRoundResponse value, $Res Function(ExamAnswerRoundResponse) _then) = _$ExamAnswerRoundResponseCopyWithImpl;
@useResult
$Res call({
 String certType, int roundNumber, String title, String? examDate,@JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown) ExamAnswerRoundStatus status, String? notice, ExamAnswerGradingRuleResponse? gradingRule, int participantCount, DateTime? updatedAt, List<ExamAnswerItemResponse> items
});


$ExamAnswerGradingRuleResponseCopyWith<$Res>? get gradingRule;

}
/// @nodoc
class _$ExamAnswerRoundResponseCopyWithImpl<$Res>
    implements $ExamAnswerRoundResponseCopyWith<$Res> {
  _$ExamAnswerRoundResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerRoundResponse _self;
  final $Res Function(ExamAnswerRoundResponse) _then;

/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? certType = null,Object? roundNumber = null,Object? title = null,Object? examDate = freezed,Object? status = null,Object? notice = freezed,Object? gradingRule = freezed,Object? participantCount = null,Object? updatedAt = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,examDate: freezed == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExamAnswerRoundStatus,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,gradingRule: freezed == gradingRule ? _self.gradingRule : gradingRule // ignore: cast_nullable_to_non_nullable
as ExamAnswerGradingRuleResponse?,participantCount: null == participantCount ? _self.participantCount : participantCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerItemResponse>,
  ));
}
/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerGradingRuleResponseCopyWith<$Res>? get gradingRule {
    if (_self.gradingRule == null) {
    return null;
  }

  return $ExamAnswerGradingRuleResponseCopyWith<$Res>(_self.gradingRule!, (value) {
    return _then(_self.copyWith(gradingRule: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExamAnswerRoundResponse].
extension ExamAnswerRoundResponsePatterns on ExamAnswerRoundResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerRoundResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerRoundResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerRoundResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String certType,  int roundNumber,  String title,  String? examDate, @JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown)  ExamAnswerRoundStatus status,  String? notice,  ExamAnswerGradingRuleResponse? gradingRule,  int participantCount,  DateTime? updatedAt,  List<ExamAnswerItemResponse> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse() when $default != null:
return $default(_that.certType,_that.roundNumber,_that.title,_that.examDate,_that.status,_that.notice,_that.gradingRule,_that.participantCount,_that.updatedAt,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String certType,  int roundNumber,  String title,  String? examDate, @JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown)  ExamAnswerRoundStatus status,  String? notice,  ExamAnswerGradingRuleResponse? gradingRule,  int participantCount,  DateTime? updatedAt,  List<ExamAnswerItemResponse> items)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse():
return $default(_that.certType,_that.roundNumber,_that.title,_that.examDate,_that.status,_that.notice,_that.gradingRule,_that.participantCount,_that.updatedAt,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String certType,  int roundNumber,  String title,  String? examDate, @JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown)  ExamAnswerRoundStatus status,  String? notice,  ExamAnswerGradingRuleResponse? gradingRule,  int participantCount,  DateTime? updatedAt,  List<ExamAnswerItemResponse> items)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerRoundResponse() when $default != null:
return $default(_that.certType,_that.roundNumber,_that.title,_that.examDate,_that.status,_that.notice,_that.gradingRule,_that.participantCount,_that.updatedAt,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerRoundResponse extends ExamAnswerRoundResponse {
  const _ExamAnswerRoundResponse({required this.certType, required this.roundNumber, this.title = '', this.examDate, @JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown) this.status = ExamAnswerRoundStatus.unknown, this.notice, this.gradingRule, this.participantCount = 0, this.updatedAt, final  List<ExamAnswerItemResponse> items = const []}): _items = items,super._();
  factory _ExamAnswerRoundResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerRoundResponseFromJson(json);

@override final  String certType;
@override final  int roundNumber;
@override@JsonKey() final  String title;
// 시험일 yyyy-MM-dd
@override final  String? examDate;
@override@JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown) final  ExamAnswerRoundStatus status;
@override final  String? notice;
@override final  ExamAnswerGradingRuleResponse? gradingRule;
@override@JsonKey() final  int participantCount;
@override final  DateTime? updatedAt;
 final  List<ExamAnswerItemResponse> _items;
@override@JsonKey() List<ExamAnswerItemResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerRoundResponseCopyWith<_ExamAnswerRoundResponse> get copyWith => __$ExamAnswerRoundResponseCopyWithImpl<_ExamAnswerRoundResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerRoundResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerRoundResponse&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.gradingRule, gradingRule) || other.gradingRule == gradingRule)&&(identical(other.participantCount, participantCount) || other.participantCount == participantCount)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certType,roundNumber,title,examDate,status,notice,gradingRule,participantCount,updatedAt,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ExamAnswerRoundResponse(certType: $certType, roundNumber: $roundNumber, title: $title, examDate: $examDate, status: $status, notice: $notice, gradingRule: $gradingRule, participantCount: $participantCount, updatedAt: $updatedAt, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerRoundResponseCopyWith<$Res> implements $ExamAnswerRoundResponseCopyWith<$Res> {
  factory _$ExamAnswerRoundResponseCopyWith(_ExamAnswerRoundResponse value, $Res Function(_ExamAnswerRoundResponse) _then) = __$ExamAnswerRoundResponseCopyWithImpl;
@override @useResult
$Res call({
 String certType, int roundNumber, String title, String? examDate,@JsonKey(unknownEnumValue: ExamAnswerRoundStatus.unknown) ExamAnswerRoundStatus status, String? notice, ExamAnswerGradingRuleResponse? gradingRule, int participantCount, DateTime? updatedAt, List<ExamAnswerItemResponse> items
});


@override $ExamAnswerGradingRuleResponseCopyWith<$Res>? get gradingRule;

}
/// @nodoc
class __$ExamAnswerRoundResponseCopyWithImpl<$Res>
    implements _$ExamAnswerRoundResponseCopyWith<$Res> {
  __$ExamAnswerRoundResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerRoundResponse _self;
  final $Res Function(_ExamAnswerRoundResponse) _then;

/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? certType = null,Object? roundNumber = null,Object? title = null,Object? examDate = freezed,Object? status = null,Object? notice = freezed,Object? gradingRule = freezed,Object? participantCount = null,Object? updatedAt = freezed,Object? items = null,}) {
  return _then(_ExamAnswerRoundResponse(
certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,examDate: freezed == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExamAnswerRoundStatus,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,gradingRule: freezed == gradingRule ? _self.gradingRule : gradingRule // ignore: cast_nullable_to_non_nullable
as ExamAnswerGradingRuleResponse?,participantCount: null == participantCount ? _self.participantCount : participantCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerItemResponse>,
  ));
}

/// Create a copy of ExamAnswerRoundResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerGradingRuleResponseCopyWith<$Res>? get gradingRule {
    if (_self.gradingRule == null) {
    return null;
  }

  return $ExamAnswerGradingRuleResponseCopyWith<$Res>(_self.gradingRule!, (value) {
    return _then(_self.copyWith(gradingRule: value));
  });
}
}


/// @nodoc
mixin _$ExamAnswerGradingRuleResponse {

 int get totalQuestionCount; int get pointsPerQuestion; int get maxScore; int get passScore;// 과락 기준 (과목 만점 대비 %, 미만이면 과락)
 int get subjectFailBelowPercent; List<ExamAnswerSubjectRuleResponse> get subjects;
/// Create a copy of ExamAnswerGradingRuleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerGradingRuleResponseCopyWith<ExamAnswerGradingRuleResponse> get copyWith => _$ExamAnswerGradingRuleResponseCopyWithImpl<ExamAnswerGradingRuleResponse>(this as ExamAnswerGradingRuleResponse, _$identity);

  /// Serializes this ExamAnswerGradingRuleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerGradingRuleResponse&&(identical(other.totalQuestionCount, totalQuestionCount) || other.totalQuestionCount == totalQuestionCount)&&(identical(other.pointsPerQuestion, pointsPerQuestion) || other.pointsPerQuestion == pointsPerQuestion)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.subjectFailBelowPercent, subjectFailBelowPercent) || other.subjectFailBelowPercent == subjectFailBelowPercent)&&const DeepCollectionEquality().equals(other.subjects, subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalQuestionCount,pointsPerQuestion,maxScore,passScore,subjectFailBelowPercent,const DeepCollectionEquality().hash(subjects));

@override
String toString() {
  return 'ExamAnswerGradingRuleResponse(totalQuestionCount: $totalQuestionCount, pointsPerQuestion: $pointsPerQuestion, maxScore: $maxScore, passScore: $passScore, subjectFailBelowPercent: $subjectFailBelowPercent, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerGradingRuleResponseCopyWith<$Res>  {
  factory $ExamAnswerGradingRuleResponseCopyWith(ExamAnswerGradingRuleResponse value, $Res Function(ExamAnswerGradingRuleResponse) _then) = _$ExamAnswerGradingRuleResponseCopyWithImpl;
@useResult
$Res call({
 int totalQuestionCount, int pointsPerQuestion, int maxScore, int passScore, int subjectFailBelowPercent, List<ExamAnswerSubjectRuleResponse> subjects
});




}
/// @nodoc
class _$ExamAnswerGradingRuleResponseCopyWithImpl<$Res>
    implements $ExamAnswerGradingRuleResponseCopyWith<$Res> {
  _$ExamAnswerGradingRuleResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerGradingRuleResponse _self;
  final $Res Function(ExamAnswerGradingRuleResponse) _then;

/// Create a copy of ExamAnswerGradingRuleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalQuestionCount = null,Object? pointsPerQuestion = null,Object? maxScore = null,Object? passScore = null,Object? subjectFailBelowPercent = null,Object? subjects = null,}) {
  return _then(_self.copyWith(
totalQuestionCount: null == totalQuestionCount ? _self.totalQuestionCount : totalQuestionCount // ignore: cast_nullable_to_non_nullable
as int,pointsPerQuestion: null == pointsPerQuestion ? _self.pointsPerQuestion : pointsPerQuestion // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,subjectFailBelowPercent: null == subjectFailBelowPercent ? _self.subjectFailBelowPercent : subjectFailBelowPercent // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerSubjectRuleResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerGradingRuleResponse].
extension ExamAnswerGradingRuleResponsePatterns on ExamAnswerGradingRuleResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerGradingRuleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerGradingRuleResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerGradingRuleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalQuestionCount,  int pointsPerQuestion,  int maxScore,  int passScore,  int subjectFailBelowPercent,  List<ExamAnswerSubjectRuleResponse> subjects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse() when $default != null:
return $default(_that.totalQuestionCount,_that.pointsPerQuestion,_that.maxScore,_that.passScore,_that.subjectFailBelowPercent,_that.subjects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalQuestionCount,  int pointsPerQuestion,  int maxScore,  int passScore,  int subjectFailBelowPercent,  List<ExamAnswerSubjectRuleResponse> subjects)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse():
return $default(_that.totalQuestionCount,_that.pointsPerQuestion,_that.maxScore,_that.passScore,_that.subjectFailBelowPercent,_that.subjects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalQuestionCount,  int pointsPerQuestion,  int maxScore,  int passScore,  int subjectFailBelowPercent,  List<ExamAnswerSubjectRuleResponse> subjects)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerGradingRuleResponse() when $default != null:
return $default(_that.totalQuestionCount,_that.pointsPerQuestion,_that.maxScore,_that.passScore,_that.subjectFailBelowPercent,_that.subjects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerGradingRuleResponse extends ExamAnswerGradingRuleResponse {
  const _ExamAnswerGradingRuleResponse({required this.totalQuestionCount, required this.pointsPerQuestion, required this.maxScore, required this.passScore, this.subjectFailBelowPercent = 0, final  List<ExamAnswerSubjectRuleResponse> subjects = const []}): _subjects = subjects,super._();
  factory _ExamAnswerGradingRuleResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerGradingRuleResponseFromJson(json);

@override final  int totalQuestionCount;
@override final  int pointsPerQuestion;
@override final  int maxScore;
@override final  int passScore;
// 과락 기준 (과목 만점 대비 %, 미만이면 과락)
@override@JsonKey() final  int subjectFailBelowPercent;
 final  List<ExamAnswerSubjectRuleResponse> _subjects;
@override@JsonKey() List<ExamAnswerSubjectRuleResponse> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}


/// Create a copy of ExamAnswerGradingRuleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerGradingRuleResponseCopyWith<_ExamAnswerGradingRuleResponse> get copyWith => __$ExamAnswerGradingRuleResponseCopyWithImpl<_ExamAnswerGradingRuleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerGradingRuleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerGradingRuleResponse&&(identical(other.totalQuestionCount, totalQuestionCount) || other.totalQuestionCount == totalQuestionCount)&&(identical(other.pointsPerQuestion, pointsPerQuestion) || other.pointsPerQuestion == pointsPerQuestion)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.subjectFailBelowPercent, subjectFailBelowPercent) || other.subjectFailBelowPercent == subjectFailBelowPercent)&&const DeepCollectionEquality().equals(other._subjects, _subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalQuestionCount,pointsPerQuestion,maxScore,passScore,subjectFailBelowPercent,const DeepCollectionEquality().hash(_subjects));

@override
String toString() {
  return 'ExamAnswerGradingRuleResponse(totalQuestionCount: $totalQuestionCount, pointsPerQuestion: $pointsPerQuestion, maxScore: $maxScore, passScore: $passScore, subjectFailBelowPercent: $subjectFailBelowPercent, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerGradingRuleResponseCopyWith<$Res> implements $ExamAnswerGradingRuleResponseCopyWith<$Res> {
  factory _$ExamAnswerGradingRuleResponseCopyWith(_ExamAnswerGradingRuleResponse value, $Res Function(_ExamAnswerGradingRuleResponse) _then) = __$ExamAnswerGradingRuleResponseCopyWithImpl;
@override @useResult
$Res call({
 int totalQuestionCount, int pointsPerQuestion, int maxScore, int passScore, int subjectFailBelowPercent, List<ExamAnswerSubjectRuleResponse> subjects
});




}
/// @nodoc
class __$ExamAnswerGradingRuleResponseCopyWithImpl<$Res>
    implements _$ExamAnswerGradingRuleResponseCopyWith<$Res> {
  __$ExamAnswerGradingRuleResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerGradingRuleResponse _self;
  final $Res Function(_ExamAnswerGradingRuleResponse) _then;

/// Create a copy of ExamAnswerGradingRuleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalQuestionCount = null,Object? pointsPerQuestion = null,Object? maxScore = null,Object? passScore = null,Object? subjectFailBelowPercent = null,Object? subjects = null,}) {
  return _then(_ExamAnswerGradingRuleResponse(
totalQuestionCount: null == totalQuestionCount ? _self.totalQuestionCount : totalQuestionCount // ignore: cast_nullable_to_non_nullable
as int,pointsPerQuestion: null == pointsPerQuestion ? _self.pointsPerQuestion : pointsPerQuestion // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,subjectFailBelowPercent: null == subjectFailBelowPercent ? _self.subjectFailBelowPercent : subjectFailBelowPercent // ignore: cast_nullable_to_non_nullable
as int,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerSubjectRuleResponse>,
  ));
}


}


/// @nodoc
mixin _$ExamAnswerSubjectRuleResponse {

 int get subjectNo; String get subjectName; int get firstQuestionNo; int get lastQuestionNo; int get maxScore; int get failBelowScore;
/// Create a copy of ExamAnswerSubjectRuleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerSubjectRuleResponseCopyWith<ExamAnswerSubjectRuleResponse> get copyWith => _$ExamAnswerSubjectRuleResponseCopyWithImpl<ExamAnswerSubjectRuleResponse>(this as ExamAnswerSubjectRuleResponse, _$identity);

  /// Serializes this ExamAnswerSubjectRuleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerSubjectRuleResponse&&(identical(other.subjectNo, subjectNo) || other.subjectNo == subjectNo)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.firstQuestionNo, firstQuestionNo) || other.firstQuestionNo == firstQuestionNo)&&(identical(other.lastQuestionNo, lastQuestionNo) || other.lastQuestionNo == lastQuestionNo)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectNo,subjectName,firstQuestionNo,lastQuestionNo,maxScore,failBelowScore);

@override
String toString() {
  return 'ExamAnswerSubjectRuleResponse(subjectNo: $subjectNo, subjectName: $subjectName, firstQuestionNo: $firstQuestionNo, lastQuestionNo: $lastQuestionNo, maxScore: $maxScore, failBelowScore: $failBelowScore)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerSubjectRuleResponseCopyWith<$Res>  {
  factory $ExamAnswerSubjectRuleResponseCopyWith(ExamAnswerSubjectRuleResponse value, $Res Function(ExamAnswerSubjectRuleResponse) _then) = _$ExamAnswerSubjectRuleResponseCopyWithImpl;
@useResult
$Res call({
 int subjectNo, String subjectName, int firstQuestionNo, int lastQuestionNo, int maxScore, int failBelowScore
});




}
/// @nodoc
class _$ExamAnswerSubjectRuleResponseCopyWithImpl<$Res>
    implements $ExamAnswerSubjectRuleResponseCopyWith<$Res> {
  _$ExamAnswerSubjectRuleResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerSubjectRuleResponse _self;
  final $Res Function(ExamAnswerSubjectRuleResponse) _then;

/// Create a copy of ExamAnswerSubjectRuleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectNo = null,Object? subjectName = null,Object? firstQuestionNo = null,Object? lastQuestionNo = null,Object? maxScore = null,Object? failBelowScore = null,}) {
  return _then(_self.copyWith(
subjectNo: null == subjectNo ? _self.subjectNo : subjectNo // ignore: cast_nullable_to_non_nullable
as int,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,firstQuestionNo: null == firstQuestionNo ? _self.firstQuestionNo : firstQuestionNo // ignore: cast_nullable_to_non_nullable
as int,lastQuestionNo: null == lastQuestionNo ? _self.lastQuestionNo : lastQuestionNo // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerSubjectRuleResponse].
extension ExamAnswerSubjectRuleResponsePatterns on ExamAnswerSubjectRuleResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerSubjectRuleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerSubjectRuleResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerSubjectRuleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int subjectNo,  String subjectName,  int firstQuestionNo,  int lastQuestionNo,  int maxScore,  int failBelowScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse() when $default != null:
return $default(_that.subjectNo,_that.subjectName,_that.firstQuestionNo,_that.lastQuestionNo,_that.maxScore,_that.failBelowScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int subjectNo,  String subjectName,  int firstQuestionNo,  int lastQuestionNo,  int maxScore,  int failBelowScore)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse():
return $default(_that.subjectNo,_that.subjectName,_that.firstQuestionNo,_that.lastQuestionNo,_that.maxScore,_that.failBelowScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int subjectNo,  String subjectName,  int firstQuestionNo,  int lastQuestionNo,  int maxScore,  int failBelowScore)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectRuleResponse() when $default != null:
return $default(_that.subjectNo,_that.subjectName,_that.firstQuestionNo,_that.lastQuestionNo,_that.maxScore,_that.failBelowScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerSubjectRuleResponse implements ExamAnswerSubjectRuleResponse {
  const _ExamAnswerSubjectRuleResponse({required this.subjectNo, this.subjectName = '', required this.firstQuestionNo, required this.lastQuestionNo, required this.maxScore, required this.failBelowScore});
  factory _ExamAnswerSubjectRuleResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerSubjectRuleResponseFromJson(json);

@override final  int subjectNo;
@override@JsonKey() final  String subjectName;
@override final  int firstQuestionNo;
@override final  int lastQuestionNo;
@override final  int maxScore;
@override final  int failBelowScore;

/// Create a copy of ExamAnswerSubjectRuleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerSubjectRuleResponseCopyWith<_ExamAnswerSubjectRuleResponse> get copyWith => __$ExamAnswerSubjectRuleResponseCopyWithImpl<_ExamAnswerSubjectRuleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerSubjectRuleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerSubjectRuleResponse&&(identical(other.subjectNo, subjectNo) || other.subjectNo == subjectNo)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.firstQuestionNo, firstQuestionNo) || other.firstQuestionNo == firstQuestionNo)&&(identical(other.lastQuestionNo, lastQuestionNo) || other.lastQuestionNo == lastQuestionNo)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectNo,subjectName,firstQuestionNo,lastQuestionNo,maxScore,failBelowScore);

@override
String toString() {
  return 'ExamAnswerSubjectRuleResponse(subjectNo: $subjectNo, subjectName: $subjectName, firstQuestionNo: $firstQuestionNo, lastQuestionNo: $lastQuestionNo, maxScore: $maxScore, failBelowScore: $failBelowScore)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerSubjectRuleResponseCopyWith<$Res> implements $ExamAnswerSubjectRuleResponseCopyWith<$Res> {
  factory _$ExamAnswerSubjectRuleResponseCopyWith(_ExamAnswerSubjectRuleResponse value, $Res Function(_ExamAnswerSubjectRuleResponse) _then) = __$ExamAnswerSubjectRuleResponseCopyWithImpl;
@override @useResult
$Res call({
 int subjectNo, String subjectName, int firstQuestionNo, int lastQuestionNo, int maxScore, int failBelowScore
});




}
/// @nodoc
class __$ExamAnswerSubjectRuleResponseCopyWithImpl<$Res>
    implements _$ExamAnswerSubjectRuleResponseCopyWith<$Res> {
  __$ExamAnswerSubjectRuleResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerSubjectRuleResponse _self;
  final $Res Function(_ExamAnswerSubjectRuleResponse) _then;

/// Create a copy of ExamAnswerSubjectRuleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectNo = null,Object? subjectName = null,Object? firstQuestionNo = null,Object? lastQuestionNo = null,Object? maxScore = null,Object? failBelowScore = null,}) {
  return _then(_ExamAnswerSubjectRuleResponse(
subjectNo: null == subjectNo ? _self.subjectNo : subjectNo // ignore: cast_nullable_to_non_nullable
as int,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,firstQuestionNo: null == firstQuestionNo ? _self.firstQuestionNo : firstQuestionNo // ignore: cast_nullable_to_non_nullable
as int,lastQuestionNo: null == lastQuestionNo ? _self.lastQuestionNo : lastQuestionNo // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExamAnswerItemResponse {

 int get questionNo; int get subjectNo; String? get conceptTitle; List<String> get conceptTags;// 우리 토픽 코드 (개념 학습·문제 풀기 연결, 없으면 연결 버튼 없음)
 String? get topicCode;// 표시용 정답 1~4 (공식·확정·우세면 운영 정답, 아니면 득표 1위, 표 없으면 null)
 int? get answer;@JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown) ExamAnswerItemStatus get answerStatus;// 복수 정답 인정 보기
 List<int> get alternativeAnswers;// 보기별 득표 {"1": n, ..., "4": n}
 Map<String, int> get tally; int get voteCount;// 표시 정답 득표 비율 0~1
 double get agreementRate; String? get note;
/// Create a copy of ExamAnswerItemResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerItemResponseCopyWith<ExamAnswerItemResponse> get copyWith => _$ExamAnswerItemResponseCopyWithImpl<ExamAnswerItemResponse>(this as ExamAnswerItemResponse, _$identity);

  /// Serializes this ExamAnswerItemResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerItemResponse&&(identical(other.questionNo, questionNo) || other.questionNo == questionNo)&&(identical(other.subjectNo, subjectNo) || other.subjectNo == subjectNo)&&(identical(other.conceptTitle, conceptTitle) || other.conceptTitle == conceptTitle)&&const DeepCollectionEquality().equals(other.conceptTags, conceptTags)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.answerStatus, answerStatus) || other.answerStatus == answerStatus)&&const DeepCollectionEquality().equals(other.alternativeAnswers, alternativeAnswers)&&const DeepCollectionEquality().equals(other.tally, tally)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.agreementRate, agreementRate) || other.agreementRate == agreementRate)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNo,subjectNo,conceptTitle,const DeepCollectionEquality().hash(conceptTags),topicCode,answer,answerStatus,const DeepCollectionEquality().hash(alternativeAnswers),const DeepCollectionEquality().hash(tally),voteCount,agreementRate,note);

@override
String toString() {
  return 'ExamAnswerItemResponse(questionNo: $questionNo, subjectNo: $subjectNo, conceptTitle: $conceptTitle, conceptTags: $conceptTags, topicCode: $topicCode, answer: $answer, answerStatus: $answerStatus, alternativeAnswers: $alternativeAnswers, tally: $tally, voteCount: $voteCount, agreementRate: $agreementRate, note: $note)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerItemResponseCopyWith<$Res>  {
  factory $ExamAnswerItemResponseCopyWith(ExamAnswerItemResponse value, $Res Function(ExamAnswerItemResponse) _then) = _$ExamAnswerItemResponseCopyWithImpl;
@useResult
$Res call({
 int questionNo, int subjectNo, String? conceptTitle, List<String> conceptTags, String? topicCode, int? answer,@JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown) ExamAnswerItemStatus answerStatus, List<int> alternativeAnswers, Map<String, int> tally, int voteCount, double agreementRate, String? note
});




}
/// @nodoc
class _$ExamAnswerItemResponseCopyWithImpl<$Res>
    implements $ExamAnswerItemResponseCopyWith<$Res> {
  _$ExamAnswerItemResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerItemResponse _self;
  final $Res Function(ExamAnswerItemResponse) _then;

/// Create a copy of ExamAnswerItemResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNo = null,Object? subjectNo = null,Object? conceptTitle = freezed,Object? conceptTags = null,Object? topicCode = freezed,Object? answer = freezed,Object? answerStatus = null,Object? alternativeAnswers = null,Object? tally = null,Object? voteCount = null,Object? agreementRate = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
questionNo: null == questionNo ? _self.questionNo : questionNo // ignore: cast_nullable_to_non_nullable
as int,subjectNo: null == subjectNo ? _self.subjectNo : subjectNo // ignore: cast_nullable_to_non_nullable
as int,conceptTitle: freezed == conceptTitle ? _self.conceptTitle : conceptTitle // ignore: cast_nullable_to_non_nullable
as String?,conceptTags: null == conceptTags ? _self.conceptTags : conceptTags // ignore: cast_nullable_to_non_nullable
as List<String>,topicCode: freezed == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as int?,answerStatus: null == answerStatus ? _self.answerStatus : answerStatus // ignore: cast_nullable_to_non_nullable
as ExamAnswerItemStatus,alternativeAnswers: null == alternativeAnswers ? _self.alternativeAnswers : alternativeAnswers // ignore: cast_nullable_to_non_nullable
as List<int>,tally: null == tally ? _self.tally : tally // ignore: cast_nullable_to_non_nullable
as Map<String, int>,voteCount: null == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int,agreementRate: null == agreementRate ? _self.agreementRate : agreementRate // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerItemResponse].
extension ExamAnswerItemResponsePatterns on ExamAnswerItemResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerItemResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerItemResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerItemResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerItemResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerItemResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerItemResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNo,  int subjectNo,  String? conceptTitle,  List<String> conceptTags,  String? topicCode,  int? answer, @JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown)  ExamAnswerItemStatus answerStatus,  List<int> alternativeAnswers,  Map<String, int> tally,  int voteCount,  double agreementRate,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerItemResponse() when $default != null:
return $default(_that.questionNo,_that.subjectNo,_that.conceptTitle,_that.conceptTags,_that.topicCode,_that.answer,_that.answerStatus,_that.alternativeAnswers,_that.tally,_that.voteCount,_that.agreementRate,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNo,  int subjectNo,  String? conceptTitle,  List<String> conceptTags,  String? topicCode,  int? answer, @JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown)  ExamAnswerItemStatus answerStatus,  List<int> alternativeAnswers,  Map<String, int> tally,  int voteCount,  double agreementRate,  String? note)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerItemResponse():
return $default(_that.questionNo,_that.subjectNo,_that.conceptTitle,_that.conceptTags,_that.topicCode,_that.answer,_that.answerStatus,_that.alternativeAnswers,_that.tally,_that.voteCount,_that.agreementRate,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNo,  int subjectNo,  String? conceptTitle,  List<String> conceptTags,  String? topicCode,  int? answer, @JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown)  ExamAnswerItemStatus answerStatus,  List<int> alternativeAnswers,  Map<String, int> tally,  int voteCount,  double agreementRate,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerItemResponse() when $default != null:
return $default(_that.questionNo,_that.subjectNo,_that.conceptTitle,_that.conceptTags,_that.topicCode,_that.answer,_that.answerStatus,_that.alternativeAnswers,_that.tally,_that.voteCount,_that.agreementRate,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerItemResponse extends ExamAnswerItemResponse {
  const _ExamAnswerItemResponse({required this.questionNo, required this.subjectNo, this.conceptTitle, final  List<String> conceptTags = const [], this.topicCode, this.answer, @JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown) this.answerStatus = ExamAnswerItemStatus.undecided, final  List<int> alternativeAnswers = const [], final  Map<String, int> tally = const {}, this.voteCount = 0, this.agreementRate = 0, this.note}): _conceptTags = conceptTags,_alternativeAnswers = alternativeAnswers,_tally = tally,super._();
  factory _ExamAnswerItemResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerItemResponseFromJson(json);

@override final  int questionNo;
@override final  int subjectNo;
@override final  String? conceptTitle;
 final  List<String> _conceptTags;
@override@JsonKey() List<String> get conceptTags {
  if (_conceptTags is EqualUnmodifiableListView) return _conceptTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conceptTags);
}

// 우리 토픽 코드 (개념 학습·문제 풀기 연결, 없으면 연결 버튼 없음)
@override final  String? topicCode;
// 표시용 정답 1~4 (공식·확정·우세면 운영 정답, 아니면 득표 1위, 표 없으면 null)
@override final  int? answer;
@override@JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown) final  ExamAnswerItemStatus answerStatus;
// 복수 정답 인정 보기
 final  List<int> _alternativeAnswers;
// 복수 정답 인정 보기
@override@JsonKey() List<int> get alternativeAnswers {
  if (_alternativeAnswers is EqualUnmodifiableListView) return _alternativeAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alternativeAnswers);
}

// 보기별 득표 {"1": n, ..., "4": n}
 final  Map<String, int> _tally;
// 보기별 득표 {"1": n, ..., "4": n}
@override@JsonKey() Map<String, int> get tally {
  if (_tally is EqualUnmodifiableMapView) return _tally;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tally);
}

@override@JsonKey() final  int voteCount;
// 표시 정답 득표 비율 0~1
@override@JsonKey() final  double agreementRate;
@override final  String? note;

/// Create a copy of ExamAnswerItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerItemResponseCopyWith<_ExamAnswerItemResponse> get copyWith => __$ExamAnswerItemResponseCopyWithImpl<_ExamAnswerItemResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerItemResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerItemResponse&&(identical(other.questionNo, questionNo) || other.questionNo == questionNo)&&(identical(other.subjectNo, subjectNo) || other.subjectNo == subjectNo)&&(identical(other.conceptTitle, conceptTitle) || other.conceptTitle == conceptTitle)&&const DeepCollectionEquality().equals(other._conceptTags, _conceptTags)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.answerStatus, answerStatus) || other.answerStatus == answerStatus)&&const DeepCollectionEquality().equals(other._alternativeAnswers, _alternativeAnswers)&&const DeepCollectionEquality().equals(other._tally, _tally)&&(identical(other.voteCount, voteCount) || other.voteCount == voteCount)&&(identical(other.agreementRate, agreementRate) || other.agreementRate == agreementRate)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNo,subjectNo,conceptTitle,const DeepCollectionEquality().hash(_conceptTags),topicCode,answer,answerStatus,const DeepCollectionEquality().hash(_alternativeAnswers),const DeepCollectionEquality().hash(_tally),voteCount,agreementRate,note);

@override
String toString() {
  return 'ExamAnswerItemResponse(questionNo: $questionNo, subjectNo: $subjectNo, conceptTitle: $conceptTitle, conceptTags: $conceptTags, topicCode: $topicCode, answer: $answer, answerStatus: $answerStatus, alternativeAnswers: $alternativeAnswers, tally: $tally, voteCount: $voteCount, agreementRate: $agreementRate, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerItemResponseCopyWith<$Res> implements $ExamAnswerItemResponseCopyWith<$Res> {
  factory _$ExamAnswerItemResponseCopyWith(_ExamAnswerItemResponse value, $Res Function(_ExamAnswerItemResponse) _then) = __$ExamAnswerItemResponseCopyWithImpl;
@override @useResult
$Res call({
 int questionNo, int subjectNo, String? conceptTitle, List<String> conceptTags, String? topicCode, int? answer,@JsonKey(unknownEnumValue: ExamAnswerItemStatus.unknown) ExamAnswerItemStatus answerStatus, List<int> alternativeAnswers, Map<String, int> tally, int voteCount, double agreementRate, String? note
});




}
/// @nodoc
class __$ExamAnswerItemResponseCopyWithImpl<$Res>
    implements _$ExamAnswerItemResponseCopyWith<$Res> {
  __$ExamAnswerItemResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerItemResponse _self;
  final $Res Function(_ExamAnswerItemResponse) _then;

/// Create a copy of ExamAnswerItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNo = null,Object? subjectNo = null,Object? conceptTitle = freezed,Object? conceptTags = null,Object? topicCode = freezed,Object? answer = freezed,Object? answerStatus = null,Object? alternativeAnswers = null,Object? tally = null,Object? voteCount = null,Object? agreementRate = null,Object? note = freezed,}) {
  return _then(_ExamAnswerItemResponse(
questionNo: null == questionNo ? _self.questionNo : questionNo // ignore: cast_nullable_to_non_nullable
as int,subjectNo: null == subjectNo ? _self.subjectNo : subjectNo // ignore: cast_nullable_to_non_nullable
as int,conceptTitle: freezed == conceptTitle ? _self.conceptTitle : conceptTitle // ignore: cast_nullable_to_non_nullable
as String?,conceptTags: null == conceptTags ? _self._conceptTags : conceptTags // ignore: cast_nullable_to_non_nullable
as List<String>,topicCode: freezed == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as int?,answerStatus: null == answerStatus ? _self.answerStatus : answerStatus // ignore: cast_nullable_to_non_nullable
as ExamAnswerItemStatus,alternativeAnswers: null == alternativeAnswers ? _self._alternativeAnswers : alternativeAnswers // ignore: cast_nullable_to_non_nullable
as List<int>,tally: null == tally ? _self._tally : tally // ignore: cast_nullable_to_non_nullable
as Map<String, int>,voteCount: null == voteCount ? _self.voteCount : voteCount // ignore: cast_nullable_to_non_nullable
as int,agreementRate: null == agreementRate ? _self.agreementRate : agreementRate // ignore: cast_nullable_to_non_nullable
as double,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

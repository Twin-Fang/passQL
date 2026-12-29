// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_answer_sheet_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExamAnswerSheetSubmitRequest {

 String get clientToken; String get answers; String get source;
/// Create a copy of ExamAnswerSheetSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerSheetSubmitRequestCopyWith<ExamAnswerSheetSubmitRequest> get copyWith => _$ExamAnswerSheetSubmitRequestCopyWithImpl<ExamAnswerSheetSubmitRequest>(this as ExamAnswerSheetSubmitRequest, _$identity);

  /// Serializes this ExamAnswerSheetSubmitRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerSheetSubmitRequest&&(identical(other.clientToken, clientToken) || other.clientToken == clientToken)&&(identical(other.answers, answers) || other.answers == answers)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientToken,answers,source);

@override
String toString() {
  return 'ExamAnswerSheetSubmitRequest(clientToken: $clientToken, answers: $answers, source: $source)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerSheetSubmitRequestCopyWith<$Res>  {
  factory $ExamAnswerSheetSubmitRequestCopyWith(ExamAnswerSheetSubmitRequest value, $Res Function(ExamAnswerSheetSubmitRequest) _then) = _$ExamAnswerSheetSubmitRequestCopyWithImpl;
@useResult
$Res call({
 String clientToken, String answers, String source
});




}
/// @nodoc
class _$ExamAnswerSheetSubmitRequestCopyWithImpl<$Res>
    implements $ExamAnswerSheetSubmitRequestCopyWith<$Res> {
  _$ExamAnswerSheetSubmitRequestCopyWithImpl(this._self, this._then);

  final ExamAnswerSheetSubmitRequest _self;
  final $Res Function(ExamAnswerSheetSubmitRequest) _then;

/// Create a copy of ExamAnswerSheetSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientToken = null,Object? answers = null,Object? source = null,}) {
  return _then(_self.copyWith(
clientToken: null == clientToken ? _self.clientToken : clientToken // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerSheetSubmitRequest].
extension ExamAnswerSheetSubmitRequestPatterns on ExamAnswerSheetSubmitRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerSheetSubmitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerSheetSubmitRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerSheetSubmitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientToken,  String answers,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest() when $default != null:
return $default(_that.clientToken,_that.answers,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientToken,  String answers,  String source)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest():
return $default(_that.clientToken,_that.answers,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientToken,  String answers,  String source)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSheetSubmitRequest() when $default != null:
return $default(_that.clientToken,_that.answers,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerSheetSubmitRequest implements ExamAnswerSheetSubmitRequest {
  const _ExamAnswerSheetSubmitRequest({required this.clientToken, required this.answers, required this.source});
  factory _ExamAnswerSheetSubmitRequest.fromJson(Map<String, dynamic> json) => _$ExamAnswerSheetSubmitRequestFromJson(json);

@override final  String clientToken;
@override final  String answers;
@override final  String source;

/// Create a copy of ExamAnswerSheetSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerSheetSubmitRequestCopyWith<_ExamAnswerSheetSubmitRequest> get copyWith => __$ExamAnswerSheetSubmitRequestCopyWithImpl<_ExamAnswerSheetSubmitRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerSheetSubmitRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerSheetSubmitRequest&&(identical(other.clientToken, clientToken) || other.clientToken == clientToken)&&(identical(other.answers, answers) || other.answers == answers)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientToken,answers,source);

@override
String toString() {
  return 'ExamAnswerSheetSubmitRequest(clientToken: $clientToken, answers: $answers, source: $source)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerSheetSubmitRequestCopyWith<$Res> implements $ExamAnswerSheetSubmitRequestCopyWith<$Res> {
  factory _$ExamAnswerSheetSubmitRequestCopyWith(_ExamAnswerSheetSubmitRequest value, $Res Function(_ExamAnswerSheetSubmitRequest) _then) = __$ExamAnswerSheetSubmitRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientToken, String answers, String source
});




}
/// @nodoc
class __$ExamAnswerSheetSubmitRequestCopyWithImpl<$Res>
    implements _$ExamAnswerSheetSubmitRequestCopyWith<$Res> {
  __$ExamAnswerSheetSubmitRequestCopyWithImpl(this._self, this._then);

  final _ExamAnswerSheetSubmitRequest _self;
  final $Res Function(_ExamAnswerSheetSubmitRequest) _then;

/// Create a copy of ExamAnswerSheetSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientToken = null,Object? answers = null,Object? source = null,}) {
  return _then(_ExamAnswerSheetSubmitRequest(
clientToken: null == clientToken ? _self.clientToken : clientToken // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExamAnswerSheetResponse {

 String get certType; int get roundNumber; String get answers; String? get source; DateTime? get submittedAt; ExamAnswerGradingResponse? get result;
/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerSheetResponseCopyWith<ExamAnswerSheetResponse> get copyWith => _$ExamAnswerSheetResponseCopyWithImpl<ExamAnswerSheetResponse>(this as ExamAnswerSheetResponse, _$identity);

  /// Serializes this ExamAnswerSheetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerSheetResponse&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.answers, answers) || other.answers == answers)&&(identical(other.source, source) || other.source == source)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certType,roundNumber,answers,source,submittedAt,result);

@override
String toString() {
  return 'ExamAnswerSheetResponse(certType: $certType, roundNumber: $roundNumber, answers: $answers, source: $source, submittedAt: $submittedAt, result: $result)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerSheetResponseCopyWith<$Res>  {
  factory $ExamAnswerSheetResponseCopyWith(ExamAnswerSheetResponse value, $Res Function(ExamAnswerSheetResponse) _then) = _$ExamAnswerSheetResponseCopyWithImpl;
@useResult
$Res call({
 String certType, int roundNumber, String answers, String? source, DateTime? submittedAt, ExamAnswerGradingResponse? result
});


$ExamAnswerGradingResponseCopyWith<$Res>? get result;

}
/// @nodoc
class _$ExamAnswerSheetResponseCopyWithImpl<$Res>
    implements $ExamAnswerSheetResponseCopyWith<$Res> {
  _$ExamAnswerSheetResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerSheetResponse _self;
  final $Res Function(ExamAnswerSheetResponse) _then;

/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? certType = null,Object? roundNumber = null,Object? answers = null,Object? source = freezed,Object? submittedAt = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ExamAnswerGradingResponse?,
  ));
}
/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerGradingResponseCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ExamAnswerGradingResponseCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExamAnswerSheetResponse].
extension ExamAnswerSheetResponsePatterns on ExamAnswerSheetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerSheetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerSheetResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerSheetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String certType,  int roundNumber,  String answers,  String? source,  DateTime? submittedAt,  ExamAnswerGradingResponse? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse() when $default != null:
return $default(_that.certType,_that.roundNumber,_that.answers,_that.source,_that.submittedAt,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String certType,  int roundNumber,  String answers,  String? source,  DateTime? submittedAt,  ExamAnswerGradingResponse? result)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse():
return $default(_that.certType,_that.roundNumber,_that.answers,_that.source,_that.submittedAt,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String certType,  int roundNumber,  String answers,  String? source,  DateTime? submittedAt,  ExamAnswerGradingResponse? result)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSheetResponse() when $default != null:
return $default(_that.certType,_that.roundNumber,_that.answers,_that.source,_that.submittedAt,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerSheetResponse implements ExamAnswerSheetResponse {
  const _ExamAnswerSheetResponse({required this.certType, required this.roundNumber, required this.answers, this.source, this.submittedAt, this.result});
  factory _ExamAnswerSheetResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerSheetResponseFromJson(json);

@override final  String certType;
@override final  int roundNumber;
@override final  String answers;
@override final  String? source;
@override final  DateTime? submittedAt;
@override final  ExamAnswerGradingResponse? result;

/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerSheetResponseCopyWith<_ExamAnswerSheetResponse> get copyWith => __$ExamAnswerSheetResponseCopyWithImpl<_ExamAnswerSheetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerSheetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerSheetResponse&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.answers, answers) || other.answers == answers)&&(identical(other.source, source) || other.source == source)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certType,roundNumber,answers,source,submittedAt,result);

@override
String toString() {
  return 'ExamAnswerSheetResponse(certType: $certType, roundNumber: $roundNumber, answers: $answers, source: $source, submittedAt: $submittedAt, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerSheetResponseCopyWith<$Res> implements $ExamAnswerSheetResponseCopyWith<$Res> {
  factory _$ExamAnswerSheetResponseCopyWith(_ExamAnswerSheetResponse value, $Res Function(_ExamAnswerSheetResponse) _then) = __$ExamAnswerSheetResponseCopyWithImpl;
@override @useResult
$Res call({
 String certType, int roundNumber, String answers, String? source, DateTime? submittedAt, ExamAnswerGradingResponse? result
});


@override $ExamAnswerGradingResponseCopyWith<$Res>? get result;

}
/// @nodoc
class __$ExamAnswerSheetResponseCopyWithImpl<$Res>
    implements _$ExamAnswerSheetResponseCopyWith<$Res> {
  __$ExamAnswerSheetResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerSheetResponse _self;
  final $Res Function(_ExamAnswerSheetResponse) _then;

/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? certType = null,Object? roundNumber = null,Object? answers = null,Object? source = freezed,Object? submittedAt = freezed,Object? result = freezed,}) {
  return _then(_ExamAnswerSheetResponse(
certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ExamAnswerGradingResponse?,
  ));
}

/// Create a copy of ExamAnswerSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerGradingResponseCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ExamAnswerGradingResponseCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$ExamAnswerGradingResponse {

 ExamAnswerSubjectScoreResponse get subject1; ExamAnswerSubjectScoreResponse get subject2; int get totalScore; ExamAnswerScoreRangeResponse? get scoreRange;@JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown) ExamAnswerPassStatusValue get passStatus;// 참여자 중 상위 % (1~100 올림, 참여 10명 미만이면 null)
 int? get percentile; List<ExamAnswerQuestionResultResponse> get perQuestion;
/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerGradingResponseCopyWith<ExamAnswerGradingResponse> get copyWith => _$ExamAnswerGradingResponseCopyWithImpl<ExamAnswerGradingResponse>(this as ExamAnswerGradingResponse, _$identity);

  /// Serializes this ExamAnswerGradingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerGradingResponse&&(identical(other.subject1, subject1) || other.subject1 == subject1)&&(identical(other.subject2, subject2) || other.subject2 == subject2)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.scoreRange, scoreRange) || other.scoreRange == scoreRange)&&(identical(other.passStatus, passStatus) || other.passStatus == passStatus)&&(identical(other.percentile, percentile) || other.percentile == percentile)&&const DeepCollectionEquality().equals(other.perQuestion, perQuestion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject1,subject2,totalScore,scoreRange,passStatus,percentile,const DeepCollectionEquality().hash(perQuestion));

@override
String toString() {
  return 'ExamAnswerGradingResponse(subject1: $subject1, subject2: $subject2, totalScore: $totalScore, scoreRange: $scoreRange, passStatus: $passStatus, percentile: $percentile, perQuestion: $perQuestion)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerGradingResponseCopyWith<$Res>  {
  factory $ExamAnswerGradingResponseCopyWith(ExamAnswerGradingResponse value, $Res Function(ExamAnswerGradingResponse) _then) = _$ExamAnswerGradingResponseCopyWithImpl;
@useResult
$Res call({
 ExamAnswerSubjectScoreResponse subject1, ExamAnswerSubjectScoreResponse subject2, int totalScore, ExamAnswerScoreRangeResponse? scoreRange,@JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown) ExamAnswerPassStatusValue passStatus, int? percentile, List<ExamAnswerQuestionResultResponse> perQuestion
});


$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject1;$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject2;$ExamAnswerScoreRangeResponseCopyWith<$Res>? get scoreRange;

}
/// @nodoc
class _$ExamAnswerGradingResponseCopyWithImpl<$Res>
    implements $ExamAnswerGradingResponseCopyWith<$Res> {
  _$ExamAnswerGradingResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerGradingResponse _self;
  final $Res Function(ExamAnswerGradingResponse) _then;

/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject1 = null,Object? subject2 = null,Object? totalScore = null,Object? scoreRange = freezed,Object? passStatus = null,Object? percentile = freezed,Object? perQuestion = null,}) {
  return _then(_self.copyWith(
subject1: null == subject1 ? _self.subject1 : subject1 // ignore: cast_nullable_to_non_nullable
as ExamAnswerSubjectScoreResponse,subject2: null == subject2 ? _self.subject2 : subject2 // ignore: cast_nullable_to_non_nullable
as ExamAnswerSubjectScoreResponse,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,scoreRange: freezed == scoreRange ? _self.scoreRange : scoreRange // ignore: cast_nullable_to_non_nullable
as ExamAnswerScoreRangeResponse?,passStatus: null == passStatus ? _self.passStatus : passStatus // ignore: cast_nullable_to_non_nullable
as ExamAnswerPassStatusValue,percentile: freezed == percentile ? _self.percentile : percentile // ignore: cast_nullable_to_non_nullable
as int?,perQuestion: null == perQuestion ? _self.perQuestion : perQuestion // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerQuestionResultResponse>,
  ));
}
/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject1 {
  
  return $ExamAnswerSubjectScoreResponseCopyWith<$Res>(_self.subject1, (value) {
    return _then(_self.copyWith(subject1: value));
  });
}/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject2 {
  
  return $ExamAnswerSubjectScoreResponseCopyWith<$Res>(_self.subject2, (value) {
    return _then(_self.copyWith(subject2: value));
  });
}/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerScoreRangeResponseCopyWith<$Res>? get scoreRange {
    if (_self.scoreRange == null) {
    return null;
  }

  return $ExamAnswerScoreRangeResponseCopyWith<$Res>(_self.scoreRange!, (value) {
    return _then(_self.copyWith(scoreRange: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExamAnswerGradingResponse].
extension ExamAnswerGradingResponsePatterns on ExamAnswerGradingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerGradingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerGradingResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerGradingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExamAnswerSubjectScoreResponse subject1,  ExamAnswerSubjectScoreResponse subject2,  int totalScore,  ExamAnswerScoreRangeResponse? scoreRange, @JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown)  ExamAnswerPassStatusValue passStatus,  int? percentile,  List<ExamAnswerQuestionResultResponse> perQuestion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse() when $default != null:
return $default(_that.subject1,_that.subject2,_that.totalScore,_that.scoreRange,_that.passStatus,_that.percentile,_that.perQuestion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExamAnswerSubjectScoreResponse subject1,  ExamAnswerSubjectScoreResponse subject2,  int totalScore,  ExamAnswerScoreRangeResponse? scoreRange, @JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown)  ExamAnswerPassStatusValue passStatus,  int? percentile,  List<ExamAnswerQuestionResultResponse> perQuestion)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse():
return $default(_that.subject1,_that.subject2,_that.totalScore,_that.scoreRange,_that.passStatus,_that.percentile,_that.perQuestion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExamAnswerSubjectScoreResponse subject1,  ExamAnswerSubjectScoreResponse subject2,  int totalScore,  ExamAnswerScoreRangeResponse? scoreRange, @JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown)  ExamAnswerPassStatusValue passStatus,  int? percentile,  List<ExamAnswerQuestionResultResponse> perQuestion)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerGradingResponse() when $default != null:
return $default(_that.subject1,_that.subject2,_that.totalScore,_that.scoreRange,_that.passStatus,_that.percentile,_that.perQuestion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerGradingResponse implements ExamAnswerGradingResponse {
  const _ExamAnswerGradingResponse({required this.subject1, required this.subject2, required this.totalScore, this.scoreRange, @JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown) this.passStatus = ExamAnswerPassStatusValue.unknown, this.percentile, final  List<ExamAnswerQuestionResultResponse> perQuestion = const []}): _perQuestion = perQuestion;
  factory _ExamAnswerGradingResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerGradingResponseFromJson(json);

@override final  ExamAnswerSubjectScoreResponse subject1;
@override final  ExamAnswerSubjectScoreResponse subject2;
@override final  int totalScore;
@override final  ExamAnswerScoreRangeResponse? scoreRange;
@override@JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown) final  ExamAnswerPassStatusValue passStatus;
// 참여자 중 상위 % (1~100 올림, 참여 10명 미만이면 null)
@override final  int? percentile;
 final  List<ExamAnswerQuestionResultResponse> _perQuestion;
@override@JsonKey() List<ExamAnswerQuestionResultResponse> get perQuestion {
  if (_perQuestion is EqualUnmodifiableListView) return _perQuestion;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perQuestion);
}


/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerGradingResponseCopyWith<_ExamAnswerGradingResponse> get copyWith => __$ExamAnswerGradingResponseCopyWithImpl<_ExamAnswerGradingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerGradingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerGradingResponse&&(identical(other.subject1, subject1) || other.subject1 == subject1)&&(identical(other.subject2, subject2) || other.subject2 == subject2)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.scoreRange, scoreRange) || other.scoreRange == scoreRange)&&(identical(other.passStatus, passStatus) || other.passStatus == passStatus)&&(identical(other.percentile, percentile) || other.percentile == percentile)&&const DeepCollectionEquality().equals(other._perQuestion, _perQuestion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject1,subject2,totalScore,scoreRange,passStatus,percentile,const DeepCollectionEquality().hash(_perQuestion));

@override
String toString() {
  return 'ExamAnswerGradingResponse(subject1: $subject1, subject2: $subject2, totalScore: $totalScore, scoreRange: $scoreRange, passStatus: $passStatus, percentile: $percentile, perQuestion: $perQuestion)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerGradingResponseCopyWith<$Res> implements $ExamAnswerGradingResponseCopyWith<$Res> {
  factory _$ExamAnswerGradingResponseCopyWith(_ExamAnswerGradingResponse value, $Res Function(_ExamAnswerGradingResponse) _then) = __$ExamAnswerGradingResponseCopyWithImpl;
@override @useResult
$Res call({
 ExamAnswerSubjectScoreResponse subject1, ExamAnswerSubjectScoreResponse subject2, int totalScore, ExamAnswerScoreRangeResponse? scoreRange,@JsonKey(unknownEnumValue: ExamAnswerPassStatusValue.unknown) ExamAnswerPassStatusValue passStatus, int? percentile, List<ExamAnswerQuestionResultResponse> perQuestion
});


@override $ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject1;@override $ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject2;@override $ExamAnswerScoreRangeResponseCopyWith<$Res>? get scoreRange;

}
/// @nodoc
class __$ExamAnswerGradingResponseCopyWithImpl<$Res>
    implements _$ExamAnswerGradingResponseCopyWith<$Res> {
  __$ExamAnswerGradingResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerGradingResponse _self;
  final $Res Function(_ExamAnswerGradingResponse) _then;

/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject1 = null,Object? subject2 = null,Object? totalScore = null,Object? scoreRange = freezed,Object? passStatus = null,Object? percentile = freezed,Object? perQuestion = null,}) {
  return _then(_ExamAnswerGradingResponse(
subject1: null == subject1 ? _self.subject1 : subject1 // ignore: cast_nullable_to_non_nullable
as ExamAnswerSubjectScoreResponse,subject2: null == subject2 ? _self.subject2 : subject2 // ignore: cast_nullable_to_non_nullable
as ExamAnswerSubjectScoreResponse,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,scoreRange: freezed == scoreRange ? _self.scoreRange : scoreRange // ignore: cast_nullable_to_non_nullable
as ExamAnswerScoreRangeResponse?,passStatus: null == passStatus ? _self.passStatus : passStatus // ignore: cast_nullable_to_non_nullable
as ExamAnswerPassStatusValue,percentile: freezed == percentile ? _self.percentile : percentile // ignore: cast_nullable_to_non_nullable
as int?,perQuestion: null == perQuestion ? _self._perQuestion : perQuestion // ignore: cast_nullable_to_non_nullable
as List<ExamAnswerQuestionResultResponse>,
  ));
}

/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject1 {
  
  return $ExamAnswerSubjectScoreResponseCopyWith<$Res>(_self.subject1, (value) {
    return _then(_self.copyWith(subject1: value));
  });
}/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerSubjectScoreResponseCopyWith<$Res> get subject2 {
  
  return $ExamAnswerSubjectScoreResponseCopyWith<$Res>(_self.subject2, (value) {
    return _then(_self.copyWith(subject2: value));
  });
}/// Create a copy of ExamAnswerGradingResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamAnswerScoreRangeResponseCopyWith<$Res>? get scoreRange {
    if (_self.scoreRange == null) {
    return null;
  }

  return $ExamAnswerScoreRangeResponseCopyWith<$Res>(_self.scoreRange!, (value) {
    return _then(_self.copyWith(scoreRange: value));
  });
}
}


/// @nodoc
mixin _$ExamAnswerSubjectScoreResponse {

 int get score; int get max; bool get isFailCut;
/// Create a copy of ExamAnswerSubjectScoreResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerSubjectScoreResponseCopyWith<ExamAnswerSubjectScoreResponse> get copyWith => _$ExamAnswerSubjectScoreResponseCopyWithImpl<ExamAnswerSubjectScoreResponse>(this as ExamAnswerSubjectScoreResponse, _$identity);

  /// Serializes this ExamAnswerSubjectScoreResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerSubjectScoreResponse&&(identical(other.score, score) || other.score == score)&&(identical(other.max, max) || other.max == max)&&(identical(other.isFailCut, isFailCut) || other.isFailCut == isFailCut));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,max,isFailCut);

@override
String toString() {
  return 'ExamAnswerSubjectScoreResponse(score: $score, max: $max, isFailCut: $isFailCut)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerSubjectScoreResponseCopyWith<$Res>  {
  factory $ExamAnswerSubjectScoreResponseCopyWith(ExamAnswerSubjectScoreResponse value, $Res Function(ExamAnswerSubjectScoreResponse) _then) = _$ExamAnswerSubjectScoreResponseCopyWithImpl;
@useResult
$Res call({
 int score, int max, bool isFailCut
});




}
/// @nodoc
class _$ExamAnswerSubjectScoreResponseCopyWithImpl<$Res>
    implements $ExamAnswerSubjectScoreResponseCopyWith<$Res> {
  _$ExamAnswerSubjectScoreResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerSubjectScoreResponse _self;
  final $Res Function(ExamAnswerSubjectScoreResponse) _then;

/// Create a copy of ExamAnswerSubjectScoreResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? max = null,Object? isFailCut = null,}) {
  return _then(_self.copyWith(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,isFailCut: null == isFailCut ? _self.isFailCut : isFailCut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerSubjectScoreResponse].
extension ExamAnswerSubjectScoreResponsePatterns on ExamAnswerSubjectScoreResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerSubjectScoreResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerSubjectScoreResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerSubjectScoreResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int score,  int max,  bool isFailCut)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse() when $default != null:
return $default(_that.score,_that.max,_that.isFailCut);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int score,  int max,  bool isFailCut)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse():
return $default(_that.score,_that.max,_that.isFailCut);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int score,  int max,  bool isFailCut)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerSubjectScoreResponse() when $default != null:
return $default(_that.score,_that.max,_that.isFailCut);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerSubjectScoreResponse implements ExamAnswerSubjectScoreResponse {
  const _ExamAnswerSubjectScoreResponse({required this.score, required this.max, this.isFailCut = false});
  factory _ExamAnswerSubjectScoreResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerSubjectScoreResponseFromJson(json);

@override final  int score;
@override final  int max;
@override@JsonKey() final  bool isFailCut;

/// Create a copy of ExamAnswerSubjectScoreResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerSubjectScoreResponseCopyWith<_ExamAnswerSubjectScoreResponse> get copyWith => __$ExamAnswerSubjectScoreResponseCopyWithImpl<_ExamAnswerSubjectScoreResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerSubjectScoreResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerSubjectScoreResponse&&(identical(other.score, score) || other.score == score)&&(identical(other.max, max) || other.max == max)&&(identical(other.isFailCut, isFailCut) || other.isFailCut == isFailCut));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,max,isFailCut);

@override
String toString() {
  return 'ExamAnswerSubjectScoreResponse(score: $score, max: $max, isFailCut: $isFailCut)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerSubjectScoreResponseCopyWith<$Res> implements $ExamAnswerSubjectScoreResponseCopyWith<$Res> {
  factory _$ExamAnswerSubjectScoreResponseCopyWith(_ExamAnswerSubjectScoreResponse value, $Res Function(_ExamAnswerSubjectScoreResponse) _then) = __$ExamAnswerSubjectScoreResponseCopyWithImpl;
@override @useResult
$Res call({
 int score, int max, bool isFailCut
});




}
/// @nodoc
class __$ExamAnswerSubjectScoreResponseCopyWithImpl<$Res>
    implements _$ExamAnswerSubjectScoreResponseCopyWith<$Res> {
  __$ExamAnswerSubjectScoreResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerSubjectScoreResponse _self;
  final $Res Function(_ExamAnswerSubjectScoreResponse) _then;

/// Create a copy of ExamAnswerSubjectScoreResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? max = null,Object? isFailCut = null,}) {
  return _then(_ExamAnswerSubjectScoreResponse(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,isFailCut: null == isFailCut ? _self.isFailCut : isFailCut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ExamAnswerScoreRangeResponse {

 int get min; int get max;
/// Create a copy of ExamAnswerScoreRangeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerScoreRangeResponseCopyWith<ExamAnswerScoreRangeResponse> get copyWith => _$ExamAnswerScoreRangeResponseCopyWithImpl<ExamAnswerScoreRangeResponse>(this as ExamAnswerScoreRangeResponse, _$identity);

  /// Serializes this ExamAnswerScoreRangeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerScoreRangeResponse&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max);

@override
String toString() {
  return 'ExamAnswerScoreRangeResponse(min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerScoreRangeResponseCopyWith<$Res>  {
  factory $ExamAnswerScoreRangeResponseCopyWith(ExamAnswerScoreRangeResponse value, $Res Function(ExamAnswerScoreRangeResponse) _then) = _$ExamAnswerScoreRangeResponseCopyWithImpl;
@useResult
$Res call({
 int min, int max
});




}
/// @nodoc
class _$ExamAnswerScoreRangeResponseCopyWithImpl<$Res>
    implements $ExamAnswerScoreRangeResponseCopyWith<$Res> {
  _$ExamAnswerScoreRangeResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerScoreRangeResponse _self;
  final $Res Function(ExamAnswerScoreRangeResponse) _then;

/// Create a copy of ExamAnswerScoreRangeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? min = null,Object? max = null,}) {
  return _then(_self.copyWith(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerScoreRangeResponse].
extension ExamAnswerScoreRangeResponsePatterns on ExamAnswerScoreRangeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerScoreRangeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerScoreRangeResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerScoreRangeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int min,  int max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse() when $default != null:
return $default(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int min,  int max)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse():
return $default(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int min,  int max)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerScoreRangeResponse() when $default != null:
return $default(_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerScoreRangeResponse implements ExamAnswerScoreRangeResponse {
  const _ExamAnswerScoreRangeResponse({required this.min, required this.max});
  factory _ExamAnswerScoreRangeResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerScoreRangeResponseFromJson(json);

@override final  int min;
@override final  int max;

/// Create a copy of ExamAnswerScoreRangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerScoreRangeResponseCopyWith<_ExamAnswerScoreRangeResponse> get copyWith => __$ExamAnswerScoreRangeResponseCopyWithImpl<_ExamAnswerScoreRangeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerScoreRangeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerScoreRangeResponse&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,min,max);

@override
String toString() {
  return 'ExamAnswerScoreRangeResponse(min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerScoreRangeResponseCopyWith<$Res> implements $ExamAnswerScoreRangeResponseCopyWith<$Res> {
  factory _$ExamAnswerScoreRangeResponseCopyWith(_ExamAnswerScoreRangeResponse value, $Res Function(_ExamAnswerScoreRangeResponse) _then) = __$ExamAnswerScoreRangeResponseCopyWithImpl;
@override @useResult
$Res call({
 int min, int max
});




}
/// @nodoc
class __$ExamAnswerScoreRangeResponseCopyWithImpl<$Res>
    implements _$ExamAnswerScoreRangeResponseCopyWith<$Res> {
  __$ExamAnswerScoreRangeResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerScoreRangeResponse _self;
  final $Res Function(_ExamAnswerScoreRangeResponse) _then;

/// Create a copy of ExamAnswerScoreRangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,}) {
  return _then(_ExamAnswerScoreRangeResponse(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as int,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExamAnswerQuestionResultResponse {

 int get questionNo; int get myAnswer; int? get answer; bool? get isCorrect;
/// Create a copy of ExamAnswerQuestionResultResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamAnswerQuestionResultResponseCopyWith<ExamAnswerQuestionResultResponse> get copyWith => _$ExamAnswerQuestionResultResponseCopyWithImpl<ExamAnswerQuestionResultResponse>(this as ExamAnswerQuestionResultResponse, _$identity);

  /// Serializes this ExamAnswerQuestionResultResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamAnswerQuestionResultResponse&&(identical(other.questionNo, questionNo) || other.questionNo == questionNo)&&(identical(other.myAnswer, myAnswer) || other.myAnswer == myAnswer)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNo,myAnswer,answer,isCorrect);

@override
String toString() {
  return 'ExamAnswerQuestionResultResponse(questionNo: $questionNo, myAnswer: $myAnswer, answer: $answer, isCorrect: $isCorrect)';
}


}

/// @nodoc
abstract mixin class $ExamAnswerQuestionResultResponseCopyWith<$Res>  {
  factory $ExamAnswerQuestionResultResponseCopyWith(ExamAnswerQuestionResultResponse value, $Res Function(ExamAnswerQuestionResultResponse) _then) = _$ExamAnswerQuestionResultResponseCopyWithImpl;
@useResult
$Res call({
 int questionNo, int myAnswer, int? answer, bool? isCorrect
});




}
/// @nodoc
class _$ExamAnswerQuestionResultResponseCopyWithImpl<$Res>
    implements $ExamAnswerQuestionResultResponseCopyWith<$Res> {
  _$ExamAnswerQuestionResultResponseCopyWithImpl(this._self, this._then);

  final ExamAnswerQuestionResultResponse _self;
  final $Res Function(ExamAnswerQuestionResultResponse) _then;

/// Create a copy of ExamAnswerQuestionResultResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNo = null,Object? myAnswer = null,Object? answer = freezed,Object? isCorrect = freezed,}) {
  return _then(_self.copyWith(
questionNo: null == questionNo ? _self.questionNo : questionNo // ignore: cast_nullable_to_non_nullable
as int,myAnswer: null == myAnswer ? _self.myAnswer : myAnswer // ignore: cast_nullable_to_non_nullable
as int,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as int?,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamAnswerQuestionResultResponse].
extension ExamAnswerQuestionResultResponsePatterns on ExamAnswerQuestionResultResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamAnswerQuestionResultResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamAnswerQuestionResultResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamAnswerQuestionResultResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNo,  int myAnswer,  int? answer,  bool? isCorrect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse() when $default != null:
return $default(_that.questionNo,_that.myAnswer,_that.answer,_that.isCorrect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNo,  int myAnswer,  int? answer,  bool? isCorrect)  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse():
return $default(_that.questionNo,_that.myAnswer,_that.answer,_that.isCorrect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNo,  int myAnswer,  int? answer,  bool? isCorrect)?  $default,) {final _that = this;
switch (_that) {
case _ExamAnswerQuestionResultResponse() when $default != null:
return $default(_that.questionNo,_that.myAnswer,_that.answer,_that.isCorrect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamAnswerQuestionResultResponse implements ExamAnswerQuestionResultResponse {
  const _ExamAnswerQuestionResultResponse({required this.questionNo, this.myAnswer = 0, this.answer, this.isCorrect});
  factory _ExamAnswerQuestionResultResponse.fromJson(Map<String, dynamic> json) => _$ExamAnswerQuestionResultResponseFromJson(json);

@override final  int questionNo;
@override@JsonKey() final  int myAnswer;
@override final  int? answer;
@override final  bool? isCorrect;

/// Create a copy of ExamAnswerQuestionResultResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamAnswerQuestionResultResponseCopyWith<_ExamAnswerQuestionResultResponse> get copyWith => __$ExamAnswerQuestionResultResponseCopyWithImpl<_ExamAnswerQuestionResultResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamAnswerQuestionResultResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamAnswerQuestionResultResponse&&(identical(other.questionNo, questionNo) || other.questionNo == questionNo)&&(identical(other.myAnswer, myAnswer) || other.myAnswer == myAnswer)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNo,myAnswer,answer,isCorrect);

@override
String toString() {
  return 'ExamAnswerQuestionResultResponse(questionNo: $questionNo, myAnswer: $myAnswer, answer: $answer, isCorrect: $isCorrect)';
}


}

/// @nodoc
abstract mixin class _$ExamAnswerQuestionResultResponseCopyWith<$Res> implements $ExamAnswerQuestionResultResponseCopyWith<$Res> {
  factory _$ExamAnswerQuestionResultResponseCopyWith(_ExamAnswerQuestionResultResponse value, $Res Function(_ExamAnswerQuestionResultResponse) _then) = __$ExamAnswerQuestionResultResponseCopyWithImpl;
@override @useResult
$Res call({
 int questionNo, int myAnswer, int? answer, bool? isCorrect
});




}
/// @nodoc
class __$ExamAnswerQuestionResultResponseCopyWithImpl<$Res>
    implements _$ExamAnswerQuestionResultResponseCopyWith<$Res> {
  __$ExamAnswerQuestionResultResponseCopyWithImpl(this._self, this._then);

  final _ExamAnswerQuestionResultResponse _self;
  final $Res Function(_ExamAnswerQuestionResultResponse) _then;

/// Create a copy of ExamAnswerQuestionResultResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNo = null,Object? myAnswer = null,Object? answer = freezed,Object? isCorrect = freezed,}) {
  return _then(_ExamAnswerQuestionResultResponse(
questionNo: null == questionNo ? _self.questionNo : questionNo // ignore: cast_nullable_to_non_nullable
as int,myAnswer: null == myAnswer ? _self.myAnswer : myAnswer // ignore: cast_nullable_to_non_nullable
as int,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as int?,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on

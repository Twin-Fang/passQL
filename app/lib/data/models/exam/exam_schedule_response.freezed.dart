// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_schedule_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExamScheduleResponse {

 String get examScheduleUuid; String get certType; int get round; String get examDate; bool get isSelected;// 원서 접수 시작·마감
 String? get applicationStartDate; String? get applicationEndDate;// 수험표 발급
 String? get admissionTicketDate;// 사전 점수 공개·재검토 접수 시작·마감
 String? get preliminaryScoreStartDate; String? get preliminaryScoreEndDate;// 합격 발표
 String? get resultAnnouncementDate;@JsonKey(unknownEnumValue: ExamSchedulePhase.unknown) ExamSchedulePhase get phase;
/// Create a copy of ExamScheduleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamScheduleResponseCopyWith<ExamScheduleResponse> get copyWith => _$ExamScheduleResponseCopyWithImpl<ExamScheduleResponse>(this as ExamScheduleResponse, _$identity);

  /// Serializes this ExamScheduleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamScheduleResponse&&(identical(other.examScheduleUuid, examScheduleUuid) || other.examScheduleUuid == examScheduleUuid)&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.round, round) || other.round == round)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.isSelected, isSelected) || other.isSelected == isSelected)&&(identical(other.applicationStartDate, applicationStartDate) || other.applicationStartDate == applicationStartDate)&&(identical(other.applicationEndDate, applicationEndDate) || other.applicationEndDate == applicationEndDate)&&(identical(other.admissionTicketDate, admissionTicketDate) || other.admissionTicketDate == admissionTicketDate)&&(identical(other.preliminaryScoreStartDate, preliminaryScoreStartDate) || other.preliminaryScoreStartDate == preliminaryScoreStartDate)&&(identical(other.preliminaryScoreEndDate, preliminaryScoreEndDate) || other.preliminaryScoreEndDate == preliminaryScoreEndDate)&&(identical(other.resultAnnouncementDate, resultAnnouncementDate) || other.resultAnnouncementDate == resultAnnouncementDate)&&(identical(other.phase, phase) || other.phase == phase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examScheduleUuid,certType,round,examDate,isSelected,applicationStartDate,applicationEndDate,admissionTicketDate,preliminaryScoreStartDate,preliminaryScoreEndDate,resultAnnouncementDate,phase);

@override
String toString() {
  return 'ExamScheduleResponse(examScheduleUuid: $examScheduleUuid, certType: $certType, round: $round, examDate: $examDate, isSelected: $isSelected, applicationStartDate: $applicationStartDate, applicationEndDate: $applicationEndDate, admissionTicketDate: $admissionTicketDate, preliminaryScoreStartDate: $preliminaryScoreStartDate, preliminaryScoreEndDate: $preliminaryScoreEndDate, resultAnnouncementDate: $resultAnnouncementDate, phase: $phase)';
}


}

/// @nodoc
abstract mixin class $ExamScheduleResponseCopyWith<$Res>  {
  factory $ExamScheduleResponseCopyWith(ExamScheduleResponse value, $Res Function(ExamScheduleResponse) _then) = _$ExamScheduleResponseCopyWithImpl;
@useResult
$Res call({
 String examScheduleUuid, String certType, int round, String examDate, bool isSelected, String? applicationStartDate, String? applicationEndDate, String? admissionTicketDate, String? preliminaryScoreStartDate, String? preliminaryScoreEndDate, String? resultAnnouncementDate,@JsonKey(unknownEnumValue: ExamSchedulePhase.unknown) ExamSchedulePhase phase
});




}
/// @nodoc
class _$ExamScheduleResponseCopyWithImpl<$Res>
    implements $ExamScheduleResponseCopyWith<$Res> {
  _$ExamScheduleResponseCopyWithImpl(this._self, this._then);

  final ExamScheduleResponse _self;
  final $Res Function(ExamScheduleResponse) _then;

/// Create a copy of ExamScheduleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examScheduleUuid = null,Object? certType = null,Object? round = null,Object? examDate = null,Object? isSelected = null,Object? applicationStartDate = freezed,Object? applicationEndDate = freezed,Object? admissionTicketDate = freezed,Object? preliminaryScoreStartDate = freezed,Object? preliminaryScoreEndDate = freezed,Object? resultAnnouncementDate = freezed,Object? phase = null,}) {
  return _then(_self.copyWith(
examScheduleUuid: null == examScheduleUuid ? _self.examScheduleUuid : examScheduleUuid // ignore: cast_nullable_to_non_nullable
as String,certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,examDate: null == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String,isSelected: null == isSelected ? _self.isSelected : isSelected // ignore: cast_nullable_to_non_nullable
as bool,applicationStartDate: freezed == applicationStartDate ? _self.applicationStartDate : applicationStartDate // ignore: cast_nullable_to_non_nullable
as String?,applicationEndDate: freezed == applicationEndDate ? _self.applicationEndDate : applicationEndDate // ignore: cast_nullable_to_non_nullable
as String?,admissionTicketDate: freezed == admissionTicketDate ? _self.admissionTicketDate : admissionTicketDate // ignore: cast_nullable_to_non_nullable
as String?,preliminaryScoreStartDate: freezed == preliminaryScoreStartDate ? _self.preliminaryScoreStartDate : preliminaryScoreStartDate // ignore: cast_nullable_to_non_nullable
as String?,preliminaryScoreEndDate: freezed == preliminaryScoreEndDate ? _self.preliminaryScoreEndDate : preliminaryScoreEndDate // ignore: cast_nullable_to_non_nullable
as String?,resultAnnouncementDate: freezed == resultAnnouncementDate ? _self.resultAnnouncementDate : resultAnnouncementDate // ignore: cast_nullable_to_non_nullable
as String?,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ExamSchedulePhase,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamScheduleResponse].
extension ExamScheduleResponsePatterns on ExamScheduleResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamScheduleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamScheduleResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamScheduleResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamScheduleResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamScheduleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamScheduleResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String examScheduleUuid,  String certType,  int round,  String examDate,  bool isSelected,  String? applicationStartDate,  String? applicationEndDate,  String? admissionTicketDate,  String? preliminaryScoreStartDate,  String? preliminaryScoreEndDate,  String? resultAnnouncementDate, @JsonKey(unknownEnumValue: ExamSchedulePhase.unknown)  ExamSchedulePhase phase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamScheduleResponse() when $default != null:
return $default(_that.examScheduleUuid,_that.certType,_that.round,_that.examDate,_that.isSelected,_that.applicationStartDate,_that.applicationEndDate,_that.admissionTicketDate,_that.preliminaryScoreStartDate,_that.preliminaryScoreEndDate,_that.resultAnnouncementDate,_that.phase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String examScheduleUuid,  String certType,  int round,  String examDate,  bool isSelected,  String? applicationStartDate,  String? applicationEndDate,  String? admissionTicketDate,  String? preliminaryScoreStartDate,  String? preliminaryScoreEndDate,  String? resultAnnouncementDate, @JsonKey(unknownEnumValue: ExamSchedulePhase.unknown)  ExamSchedulePhase phase)  $default,) {final _that = this;
switch (_that) {
case _ExamScheduleResponse():
return $default(_that.examScheduleUuid,_that.certType,_that.round,_that.examDate,_that.isSelected,_that.applicationStartDate,_that.applicationEndDate,_that.admissionTicketDate,_that.preliminaryScoreStartDate,_that.preliminaryScoreEndDate,_that.resultAnnouncementDate,_that.phase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String examScheduleUuid,  String certType,  int round,  String examDate,  bool isSelected,  String? applicationStartDate,  String? applicationEndDate,  String? admissionTicketDate,  String? preliminaryScoreStartDate,  String? preliminaryScoreEndDate,  String? resultAnnouncementDate, @JsonKey(unknownEnumValue: ExamSchedulePhase.unknown)  ExamSchedulePhase phase)?  $default,) {final _that = this;
switch (_that) {
case _ExamScheduleResponse() when $default != null:
return $default(_that.examScheduleUuid,_that.certType,_that.round,_that.examDate,_that.isSelected,_that.applicationStartDate,_that.applicationEndDate,_that.admissionTicketDate,_that.preliminaryScoreStartDate,_that.preliminaryScoreEndDate,_that.resultAnnouncementDate,_that.phase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamScheduleResponse implements ExamScheduleResponse {
  const _ExamScheduleResponse({required this.examScheduleUuid, required this.certType, required this.round, required this.examDate, required this.isSelected, this.applicationStartDate, this.applicationEndDate, this.admissionTicketDate, this.preliminaryScoreStartDate, this.preliminaryScoreEndDate, this.resultAnnouncementDate, @JsonKey(unknownEnumValue: ExamSchedulePhase.unknown) this.phase = ExamSchedulePhase.unknown});
  factory _ExamScheduleResponse.fromJson(Map<String, dynamic> json) => _$ExamScheduleResponseFromJson(json);

@override final  String examScheduleUuid;
@override final  String certType;
@override final  int round;
@override final  String examDate;
@override final  bool isSelected;
// 원서 접수 시작·마감
@override final  String? applicationStartDate;
@override final  String? applicationEndDate;
// 수험표 발급
@override final  String? admissionTicketDate;
// 사전 점수 공개·재검토 접수 시작·마감
@override final  String? preliminaryScoreStartDate;
@override final  String? preliminaryScoreEndDate;
// 합격 발표
@override final  String? resultAnnouncementDate;
@override@JsonKey(unknownEnumValue: ExamSchedulePhase.unknown) final  ExamSchedulePhase phase;

/// Create a copy of ExamScheduleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamScheduleResponseCopyWith<_ExamScheduleResponse> get copyWith => __$ExamScheduleResponseCopyWithImpl<_ExamScheduleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamScheduleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamScheduleResponse&&(identical(other.examScheduleUuid, examScheduleUuid) || other.examScheduleUuid == examScheduleUuid)&&(identical(other.certType, certType) || other.certType == certType)&&(identical(other.round, round) || other.round == round)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.isSelected, isSelected) || other.isSelected == isSelected)&&(identical(other.applicationStartDate, applicationStartDate) || other.applicationStartDate == applicationStartDate)&&(identical(other.applicationEndDate, applicationEndDate) || other.applicationEndDate == applicationEndDate)&&(identical(other.admissionTicketDate, admissionTicketDate) || other.admissionTicketDate == admissionTicketDate)&&(identical(other.preliminaryScoreStartDate, preliminaryScoreStartDate) || other.preliminaryScoreStartDate == preliminaryScoreStartDate)&&(identical(other.preliminaryScoreEndDate, preliminaryScoreEndDate) || other.preliminaryScoreEndDate == preliminaryScoreEndDate)&&(identical(other.resultAnnouncementDate, resultAnnouncementDate) || other.resultAnnouncementDate == resultAnnouncementDate)&&(identical(other.phase, phase) || other.phase == phase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examScheduleUuid,certType,round,examDate,isSelected,applicationStartDate,applicationEndDate,admissionTicketDate,preliminaryScoreStartDate,preliminaryScoreEndDate,resultAnnouncementDate,phase);

@override
String toString() {
  return 'ExamScheduleResponse(examScheduleUuid: $examScheduleUuid, certType: $certType, round: $round, examDate: $examDate, isSelected: $isSelected, applicationStartDate: $applicationStartDate, applicationEndDate: $applicationEndDate, admissionTicketDate: $admissionTicketDate, preliminaryScoreStartDate: $preliminaryScoreStartDate, preliminaryScoreEndDate: $preliminaryScoreEndDate, resultAnnouncementDate: $resultAnnouncementDate, phase: $phase)';
}


}

/// @nodoc
abstract mixin class _$ExamScheduleResponseCopyWith<$Res> implements $ExamScheduleResponseCopyWith<$Res> {
  factory _$ExamScheduleResponseCopyWith(_ExamScheduleResponse value, $Res Function(_ExamScheduleResponse) _then) = __$ExamScheduleResponseCopyWithImpl;
@override @useResult
$Res call({
 String examScheduleUuid, String certType, int round, String examDate, bool isSelected, String? applicationStartDate, String? applicationEndDate, String? admissionTicketDate, String? preliminaryScoreStartDate, String? preliminaryScoreEndDate, String? resultAnnouncementDate,@JsonKey(unknownEnumValue: ExamSchedulePhase.unknown) ExamSchedulePhase phase
});




}
/// @nodoc
class __$ExamScheduleResponseCopyWithImpl<$Res>
    implements _$ExamScheduleResponseCopyWith<$Res> {
  __$ExamScheduleResponseCopyWithImpl(this._self, this._then);

  final _ExamScheduleResponse _self;
  final $Res Function(_ExamScheduleResponse) _then;

/// Create a copy of ExamScheduleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examScheduleUuid = null,Object? certType = null,Object? round = null,Object? examDate = null,Object? isSelected = null,Object? applicationStartDate = freezed,Object? applicationEndDate = freezed,Object? admissionTicketDate = freezed,Object? preliminaryScoreStartDate = freezed,Object? preliminaryScoreEndDate = freezed,Object? resultAnnouncementDate = freezed,Object? phase = null,}) {
  return _then(_ExamScheduleResponse(
examScheduleUuid: null == examScheduleUuid ? _self.examScheduleUuid : examScheduleUuid // ignore: cast_nullable_to_non_nullable
as String,certType: null == certType ? _self.certType : certType // ignore: cast_nullable_to_non_nullable
as String,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,examDate: null == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String,isSelected: null == isSelected ? _self.isSelected : isSelected // ignore: cast_nullable_to_non_nullable
as bool,applicationStartDate: freezed == applicationStartDate ? _self.applicationStartDate : applicationStartDate // ignore: cast_nullable_to_non_nullable
as String?,applicationEndDate: freezed == applicationEndDate ? _self.applicationEndDate : applicationEndDate // ignore: cast_nullable_to_non_nullable
as String?,admissionTicketDate: freezed == admissionTicketDate ? _self.admissionTicketDate : admissionTicketDate // ignore: cast_nullable_to_non_nullable
as String?,preliminaryScoreStartDate: freezed == preliminaryScoreStartDate ? _self.preliminaryScoreStartDate : preliminaryScoreStartDate // ignore: cast_nullable_to_non_nullable
as String?,preliminaryScoreEndDate: freezed == preliminaryScoreEndDate ? _self.preliminaryScoreEndDate : preliminaryScoreEndDate // ignore: cast_nullable_to_non_nullable
as String?,resultAnnouncementDate: freezed == resultAnnouncementDate ? _self.resultAnnouncementDate : resultAnnouncementDate // ignore: cast_nullable_to_non_nullable
as String?,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ExamSchedulePhase,
  ));
}


}

// dart format on

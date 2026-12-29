// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sqld_exam_schedule_overview_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SqldExamScheduleOverviewResponse {

 int get year;// 그해 회차 (회차 오름차순)
 List<ExamScheduleResponse> get schedules;// 오늘 이후 가장 가까운 시험 (연도 무관, 없으면 null)
 ExamScheduleResponse? get nextSchedule;// 마지막 자동 수집 성공 시각 (KST, 없으면 null)
 DateTime? get lastCollectedAt;// 공식 일정·접수 페이지 (데이터자격검정)
 String? get officialScheduleUrl;
/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamScheduleOverviewResponseCopyWith<SqldExamScheduleOverviewResponse> get copyWith => _$SqldExamScheduleOverviewResponseCopyWithImpl<SqldExamScheduleOverviewResponse>(this as SqldExamScheduleOverviewResponse, _$identity);

  /// Serializes this SqldExamScheduleOverviewResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamScheduleOverviewResponse&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.schedules, schedules)&&(identical(other.nextSchedule, nextSchedule) || other.nextSchedule == nextSchedule)&&(identical(other.lastCollectedAt, lastCollectedAt) || other.lastCollectedAt == lastCollectedAt)&&(identical(other.officialScheduleUrl, officialScheduleUrl) || other.officialScheduleUrl == officialScheduleUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,const DeepCollectionEquality().hash(schedules),nextSchedule,lastCollectedAt,officialScheduleUrl);

@override
String toString() {
  return 'SqldExamScheduleOverviewResponse(year: $year, schedules: $schedules, nextSchedule: $nextSchedule, lastCollectedAt: $lastCollectedAt, officialScheduleUrl: $officialScheduleUrl)';
}


}

/// @nodoc
abstract mixin class $SqldExamScheduleOverviewResponseCopyWith<$Res>  {
  factory $SqldExamScheduleOverviewResponseCopyWith(SqldExamScheduleOverviewResponse value, $Res Function(SqldExamScheduleOverviewResponse) _then) = _$SqldExamScheduleOverviewResponseCopyWithImpl;
@useResult
$Res call({
 int year, List<ExamScheduleResponse> schedules, ExamScheduleResponse? nextSchedule, DateTime? lastCollectedAt, String? officialScheduleUrl
});


$ExamScheduleResponseCopyWith<$Res>? get nextSchedule;

}
/// @nodoc
class _$SqldExamScheduleOverviewResponseCopyWithImpl<$Res>
    implements $SqldExamScheduleOverviewResponseCopyWith<$Res> {
  _$SqldExamScheduleOverviewResponseCopyWithImpl(this._self, this._then);

  final SqldExamScheduleOverviewResponse _self;
  final $Res Function(SqldExamScheduleOverviewResponse) _then;

/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? schedules = null,Object? nextSchedule = freezed,Object? lastCollectedAt = freezed,Object? officialScheduleUrl = freezed,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,schedules: null == schedules ? _self.schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<ExamScheduleResponse>,nextSchedule: freezed == nextSchedule ? _self.nextSchedule : nextSchedule // ignore: cast_nullable_to_non_nullable
as ExamScheduleResponse?,lastCollectedAt: freezed == lastCollectedAt ? _self.lastCollectedAt : lastCollectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,officialScheduleUrl: freezed == officialScheduleUrl ? _self.officialScheduleUrl : officialScheduleUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamScheduleResponseCopyWith<$Res>? get nextSchedule {
    if (_self.nextSchedule == null) {
    return null;
  }

  return $ExamScheduleResponseCopyWith<$Res>(_self.nextSchedule!, (value) {
    return _then(_self.copyWith(nextSchedule: value));
  });
}
}


/// Adds pattern-matching-related methods to [SqldExamScheduleOverviewResponse].
extension SqldExamScheduleOverviewResponsePatterns on SqldExamScheduleOverviewResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamScheduleOverviewResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamScheduleOverviewResponse value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamScheduleOverviewResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  List<ExamScheduleResponse> schedules,  ExamScheduleResponse? nextSchedule,  DateTime? lastCollectedAt,  String? officialScheduleUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse() when $default != null:
return $default(_that.year,_that.schedules,_that.nextSchedule,_that.lastCollectedAt,_that.officialScheduleUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  List<ExamScheduleResponse> schedules,  ExamScheduleResponse? nextSchedule,  DateTime? lastCollectedAt,  String? officialScheduleUrl)  $default,) {final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse():
return $default(_that.year,_that.schedules,_that.nextSchedule,_that.lastCollectedAt,_that.officialScheduleUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  List<ExamScheduleResponse> schedules,  ExamScheduleResponse? nextSchedule,  DateTime? lastCollectedAt,  String? officialScheduleUrl)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamScheduleOverviewResponse() when $default != null:
return $default(_that.year,_that.schedules,_that.nextSchedule,_that.lastCollectedAt,_that.officialScheduleUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamScheduleOverviewResponse implements SqldExamScheduleOverviewResponse {
  const _SqldExamScheduleOverviewResponse({required this.year, final  List<ExamScheduleResponse> schedules = const <ExamScheduleResponse>[], this.nextSchedule, this.lastCollectedAt, this.officialScheduleUrl}): _schedules = schedules;
  factory _SqldExamScheduleOverviewResponse.fromJson(Map<String, dynamic> json) => _$SqldExamScheduleOverviewResponseFromJson(json);

@override final  int year;
// 그해 회차 (회차 오름차순)
 final  List<ExamScheduleResponse> _schedules;
// 그해 회차 (회차 오름차순)
@override@JsonKey() List<ExamScheduleResponse> get schedules {
  if (_schedules is EqualUnmodifiableListView) return _schedules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schedules);
}

// 오늘 이후 가장 가까운 시험 (연도 무관, 없으면 null)
@override final  ExamScheduleResponse? nextSchedule;
// 마지막 자동 수집 성공 시각 (KST, 없으면 null)
@override final  DateTime? lastCollectedAt;
// 공식 일정·접수 페이지 (데이터자격검정)
@override final  String? officialScheduleUrl;

/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamScheduleOverviewResponseCopyWith<_SqldExamScheduleOverviewResponse> get copyWith => __$SqldExamScheduleOverviewResponseCopyWithImpl<_SqldExamScheduleOverviewResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamScheduleOverviewResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamScheduleOverviewResponse&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other._schedules, _schedules)&&(identical(other.nextSchedule, nextSchedule) || other.nextSchedule == nextSchedule)&&(identical(other.lastCollectedAt, lastCollectedAt) || other.lastCollectedAt == lastCollectedAt)&&(identical(other.officialScheduleUrl, officialScheduleUrl) || other.officialScheduleUrl == officialScheduleUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,const DeepCollectionEquality().hash(_schedules),nextSchedule,lastCollectedAt,officialScheduleUrl);

@override
String toString() {
  return 'SqldExamScheduleOverviewResponse(year: $year, schedules: $schedules, nextSchedule: $nextSchedule, lastCollectedAt: $lastCollectedAt, officialScheduleUrl: $officialScheduleUrl)';
}


}

/// @nodoc
abstract mixin class _$SqldExamScheduleOverviewResponseCopyWith<$Res> implements $SqldExamScheduleOverviewResponseCopyWith<$Res> {
  factory _$SqldExamScheduleOverviewResponseCopyWith(_SqldExamScheduleOverviewResponse value, $Res Function(_SqldExamScheduleOverviewResponse) _then) = __$SqldExamScheduleOverviewResponseCopyWithImpl;
@override @useResult
$Res call({
 int year, List<ExamScheduleResponse> schedules, ExamScheduleResponse? nextSchedule, DateTime? lastCollectedAt, String? officialScheduleUrl
});


@override $ExamScheduleResponseCopyWith<$Res>? get nextSchedule;

}
/// @nodoc
class __$SqldExamScheduleOverviewResponseCopyWithImpl<$Res>
    implements _$SqldExamScheduleOverviewResponseCopyWith<$Res> {
  __$SqldExamScheduleOverviewResponseCopyWithImpl(this._self, this._then);

  final _SqldExamScheduleOverviewResponse _self;
  final $Res Function(_SqldExamScheduleOverviewResponse) _then;

/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? schedules = null,Object? nextSchedule = freezed,Object? lastCollectedAt = freezed,Object? officialScheduleUrl = freezed,}) {
  return _then(_SqldExamScheduleOverviewResponse(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,schedules: null == schedules ? _self._schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<ExamScheduleResponse>,nextSchedule: freezed == nextSchedule ? _self.nextSchedule : nextSchedule // ignore: cast_nullable_to_non_nullable
as ExamScheduleResponse?,lastCollectedAt: freezed == lastCollectedAt ? _self.lastCollectedAt : lastCollectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,officialScheduleUrl: freezed == officialScheduleUrl ? _self.officialScheduleUrl : officialScheduleUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SqldExamScheduleOverviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamScheduleResponseCopyWith<$Res>? get nextSchedule {
    if (_self.nextSchedule == null) {
    return null;
  }

  return $ExamScheduleResponseCopyWith<$Res>(_self.nextSchedule!, (value) {
    return _then(_self.copyWith(nextSchedule: value));
  });
}
}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_history_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreditHistoryResponse {

 List<CreditHistoryDayResponse> get days;
/// Create a copy of CreditHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditHistoryResponseCopyWith<CreditHistoryResponse> get copyWith => _$CreditHistoryResponseCopyWithImpl<CreditHistoryResponse>(this as CreditHistoryResponse, _$identity);

  /// Serializes this CreditHistoryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditHistoryResponse&&const DeepCollectionEquality().equals(other.days, days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'CreditHistoryResponse(days: $days)';
}


}

/// @nodoc
abstract mixin class $CreditHistoryResponseCopyWith<$Res>  {
  factory $CreditHistoryResponseCopyWith(CreditHistoryResponse value, $Res Function(CreditHistoryResponse) _then) = _$CreditHistoryResponseCopyWithImpl;
@useResult
$Res call({
 List<CreditHistoryDayResponse> days
});




}
/// @nodoc
class _$CreditHistoryResponseCopyWithImpl<$Res>
    implements $CreditHistoryResponseCopyWith<$Res> {
  _$CreditHistoryResponseCopyWithImpl(this._self, this._then);

  final CreditHistoryResponse _self;
  final $Res Function(CreditHistoryResponse) _then;

/// Create a copy of CreditHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CreditHistoryDayResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditHistoryResponse].
extension CreditHistoryResponsePatterns on CreditHistoryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditHistoryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditHistoryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditHistoryResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreditHistoryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditHistoryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreditHistoryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CreditHistoryDayResponse> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditHistoryResponse() when $default != null:
return $default(_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CreditHistoryDayResponse> days)  $default,) {final _that = this;
switch (_that) {
case _CreditHistoryResponse():
return $default(_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CreditHistoryDayResponse> days)?  $default,) {final _that = this;
switch (_that) {
case _CreditHistoryResponse() when $default != null:
return $default(_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditHistoryResponse implements CreditHistoryResponse {
  const _CreditHistoryResponse({final  List<CreditHistoryDayResponse> days = const <CreditHistoryDayResponse>[]}): _days = days;
  factory _CreditHistoryResponse.fromJson(Map<String, dynamic> json) => _$CreditHistoryResponseFromJson(json);

 final  List<CreditHistoryDayResponse> _days;
@override@JsonKey() List<CreditHistoryDayResponse> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of CreditHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditHistoryResponseCopyWith<_CreditHistoryResponse> get copyWith => __$CreditHistoryResponseCopyWithImpl<_CreditHistoryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditHistoryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditHistoryResponse&&const DeepCollectionEquality().equals(other._days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'CreditHistoryResponse(days: $days)';
}


}

/// @nodoc
abstract mixin class _$CreditHistoryResponseCopyWith<$Res> implements $CreditHistoryResponseCopyWith<$Res> {
  factory _$CreditHistoryResponseCopyWith(_CreditHistoryResponse value, $Res Function(_CreditHistoryResponse) _then) = __$CreditHistoryResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CreditHistoryDayResponse> days
});




}
/// @nodoc
class __$CreditHistoryResponseCopyWithImpl<$Res>
    implements _$CreditHistoryResponseCopyWith<$Res> {
  __$CreditHistoryResponseCopyWithImpl(this._self, this._then);

  final _CreditHistoryResponse _self;
  final $Res Function(_CreditHistoryResponse) _then;

/// Create a copy of CreditHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(_CreditHistoryResponse(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CreditHistoryDayResponse>,
  ));
}


}


/// @nodoc
mixin _$CreditHistoryDayResponse {

// 날짜 (KST, yyyy-MM-dd)
 DateTime get date;// 하루 기본 크레딧
 int get baseCredits;// 오늘의 세트 완료 보너스로 받은 크레딧 (안 받았으면 0)
 int get dailySetCompletionCredits;// 오늘의 세트 정답 80% 보너스로 받은 크레딧 (안 받았으면 0)
 int get dailySetAccuracyCredits;// 광고 보너스 받은 횟수
 int get adBonusCount;// 광고 보너스로 받은 크레딧 (횟수 x 1회 보너스)
 int get adBonusCredits;// 그날 쓴 크레딧 (랜덤 풀기로 제출한 서로 다른 문제 수)
 int get usedCredits;// 남은 크레딧 (받은 합 - 쓴 수, 0 미만은 0, 지난 날짜는 그날이 끝난 시점 값)
 int get remainingCredits;
/// Create a copy of CreditHistoryDayResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreditHistoryDayResponseCopyWith<CreditHistoryDayResponse> get copyWith => _$CreditHistoryDayResponseCopyWithImpl<CreditHistoryDayResponse>(this as CreditHistoryDayResponse, _$identity);

  /// Serializes this CreditHistoryDayResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreditHistoryDayResponse&&(identical(other.date, date) || other.date == date)&&(identical(other.baseCredits, baseCredits) || other.baseCredits == baseCredits)&&(identical(other.dailySetCompletionCredits, dailySetCompletionCredits) || other.dailySetCompletionCredits == dailySetCompletionCredits)&&(identical(other.dailySetAccuracyCredits, dailySetAccuracyCredits) || other.dailySetAccuracyCredits == dailySetAccuracyCredits)&&(identical(other.adBonusCount, adBonusCount) || other.adBonusCount == adBonusCount)&&(identical(other.adBonusCredits, adBonusCredits) || other.adBonusCredits == adBonusCredits)&&(identical(other.usedCredits, usedCredits) || other.usedCredits == usedCredits)&&(identical(other.remainingCredits, remainingCredits) || other.remainingCredits == remainingCredits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,baseCredits,dailySetCompletionCredits,dailySetAccuracyCredits,adBonusCount,adBonusCredits,usedCredits,remainingCredits);

@override
String toString() {
  return 'CreditHistoryDayResponse(date: $date, baseCredits: $baseCredits, dailySetCompletionCredits: $dailySetCompletionCredits, dailySetAccuracyCredits: $dailySetAccuracyCredits, adBonusCount: $adBonusCount, adBonusCredits: $adBonusCredits, usedCredits: $usedCredits, remainingCredits: $remainingCredits)';
}


}

/// @nodoc
abstract mixin class $CreditHistoryDayResponseCopyWith<$Res>  {
  factory $CreditHistoryDayResponseCopyWith(CreditHistoryDayResponse value, $Res Function(CreditHistoryDayResponse) _then) = _$CreditHistoryDayResponseCopyWithImpl;
@useResult
$Res call({
 DateTime date, int baseCredits, int dailySetCompletionCredits, int dailySetAccuracyCredits, int adBonusCount, int adBonusCredits, int usedCredits, int remainingCredits
});




}
/// @nodoc
class _$CreditHistoryDayResponseCopyWithImpl<$Res>
    implements $CreditHistoryDayResponseCopyWith<$Res> {
  _$CreditHistoryDayResponseCopyWithImpl(this._self, this._then);

  final CreditHistoryDayResponse _self;
  final $Res Function(CreditHistoryDayResponse) _then;

/// Create a copy of CreditHistoryDayResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? baseCredits = null,Object? dailySetCompletionCredits = null,Object? dailySetAccuracyCredits = null,Object? adBonusCount = null,Object? adBonusCredits = null,Object? usedCredits = null,Object? remainingCredits = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,baseCredits: null == baseCredits ? _self.baseCredits : baseCredits // ignore: cast_nullable_to_non_nullable
as int,dailySetCompletionCredits: null == dailySetCompletionCredits ? _self.dailySetCompletionCredits : dailySetCompletionCredits // ignore: cast_nullable_to_non_nullable
as int,dailySetAccuracyCredits: null == dailySetAccuracyCredits ? _self.dailySetAccuracyCredits : dailySetAccuracyCredits // ignore: cast_nullable_to_non_nullable
as int,adBonusCount: null == adBonusCount ? _self.adBonusCount : adBonusCount // ignore: cast_nullable_to_non_nullable
as int,adBonusCredits: null == adBonusCredits ? _self.adBonusCredits : adBonusCredits // ignore: cast_nullable_to_non_nullable
as int,usedCredits: null == usedCredits ? _self.usedCredits : usedCredits // ignore: cast_nullable_to_non_nullable
as int,remainingCredits: null == remainingCredits ? _self.remainingCredits : remainingCredits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreditHistoryDayResponse].
extension CreditHistoryDayResponsePatterns on CreditHistoryDayResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreditHistoryDayResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreditHistoryDayResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreditHistoryDayResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreditHistoryDayResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreditHistoryDayResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreditHistoryDayResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int baseCredits,  int dailySetCompletionCredits,  int dailySetAccuracyCredits,  int adBonusCount,  int adBonusCredits,  int usedCredits,  int remainingCredits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreditHistoryDayResponse() when $default != null:
return $default(_that.date,_that.baseCredits,_that.dailySetCompletionCredits,_that.dailySetAccuracyCredits,_that.adBonusCount,_that.adBonusCredits,_that.usedCredits,_that.remainingCredits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int baseCredits,  int dailySetCompletionCredits,  int dailySetAccuracyCredits,  int adBonusCount,  int adBonusCredits,  int usedCredits,  int remainingCredits)  $default,) {final _that = this;
switch (_that) {
case _CreditHistoryDayResponse():
return $default(_that.date,_that.baseCredits,_that.dailySetCompletionCredits,_that.dailySetAccuracyCredits,_that.adBonusCount,_that.adBonusCredits,_that.usedCredits,_that.remainingCredits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int baseCredits,  int dailySetCompletionCredits,  int dailySetAccuracyCredits,  int adBonusCount,  int adBonusCredits,  int usedCredits,  int remainingCredits)?  $default,) {final _that = this;
switch (_that) {
case _CreditHistoryDayResponse() when $default != null:
return $default(_that.date,_that.baseCredits,_that.dailySetCompletionCredits,_that.dailySetAccuracyCredits,_that.adBonusCount,_that.adBonusCredits,_that.usedCredits,_that.remainingCredits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreditHistoryDayResponse implements CreditHistoryDayResponse {
  const _CreditHistoryDayResponse({required this.date, this.baseCredits = 0, this.dailySetCompletionCredits = 0, this.dailySetAccuracyCredits = 0, this.adBonusCount = 0, this.adBonusCredits = 0, this.usedCredits = 0, this.remainingCredits = 0});
  factory _CreditHistoryDayResponse.fromJson(Map<String, dynamic> json) => _$CreditHistoryDayResponseFromJson(json);

// 날짜 (KST, yyyy-MM-dd)
@override final  DateTime date;
// 하루 기본 크레딧
@override@JsonKey() final  int baseCredits;
// 오늘의 세트 완료 보너스로 받은 크레딧 (안 받았으면 0)
@override@JsonKey() final  int dailySetCompletionCredits;
// 오늘의 세트 정답 80% 보너스로 받은 크레딧 (안 받았으면 0)
@override@JsonKey() final  int dailySetAccuracyCredits;
// 광고 보너스 받은 횟수
@override@JsonKey() final  int adBonusCount;
// 광고 보너스로 받은 크레딧 (횟수 x 1회 보너스)
@override@JsonKey() final  int adBonusCredits;
// 그날 쓴 크레딧 (랜덤 풀기로 제출한 서로 다른 문제 수)
@override@JsonKey() final  int usedCredits;
// 남은 크레딧 (받은 합 - 쓴 수, 0 미만은 0, 지난 날짜는 그날이 끝난 시점 값)
@override@JsonKey() final  int remainingCredits;

/// Create a copy of CreditHistoryDayResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreditHistoryDayResponseCopyWith<_CreditHistoryDayResponse> get copyWith => __$CreditHistoryDayResponseCopyWithImpl<_CreditHistoryDayResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreditHistoryDayResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreditHistoryDayResponse&&(identical(other.date, date) || other.date == date)&&(identical(other.baseCredits, baseCredits) || other.baseCredits == baseCredits)&&(identical(other.dailySetCompletionCredits, dailySetCompletionCredits) || other.dailySetCompletionCredits == dailySetCompletionCredits)&&(identical(other.dailySetAccuracyCredits, dailySetAccuracyCredits) || other.dailySetAccuracyCredits == dailySetAccuracyCredits)&&(identical(other.adBonusCount, adBonusCount) || other.adBonusCount == adBonusCount)&&(identical(other.adBonusCredits, adBonusCredits) || other.adBonusCredits == adBonusCredits)&&(identical(other.usedCredits, usedCredits) || other.usedCredits == usedCredits)&&(identical(other.remainingCredits, remainingCredits) || other.remainingCredits == remainingCredits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,baseCredits,dailySetCompletionCredits,dailySetAccuracyCredits,adBonusCount,adBonusCredits,usedCredits,remainingCredits);

@override
String toString() {
  return 'CreditHistoryDayResponse(date: $date, baseCredits: $baseCredits, dailySetCompletionCredits: $dailySetCompletionCredits, dailySetAccuracyCredits: $dailySetAccuracyCredits, adBonusCount: $adBonusCount, adBonusCredits: $adBonusCredits, usedCredits: $usedCredits, remainingCredits: $remainingCredits)';
}


}

/// @nodoc
abstract mixin class _$CreditHistoryDayResponseCopyWith<$Res> implements $CreditHistoryDayResponseCopyWith<$Res> {
  factory _$CreditHistoryDayResponseCopyWith(_CreditHistoryDayResponse value, $Res Function(_CreditHistoryDayResponse) _then) = __$CreditHistoryDayResponseCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int baseCredits, int dailySetCompletionCredits, int dailySetAccuracyCredits, int adBonusCount, int adBonusCredits, int usedCredits, int remainingCredits
});




}
/// @nodoc
class __$CreditHistoryDayResponseCopyWithImpl<$Res>
    implements _$CreditHistoryDayResponseCopyWith<$Res> {
  __$CreditHistoryDayResponseCopyWithImpl(this._self, this._then);

  final _CreditHistoryDayResponse _self;
  final $Res Function(_CreditHistoryDayResponse) _then;

/// Create a copy of CreditHistoryDayResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? baseCredits = null,Object? dailySetCompletionCredits = null,Object? dailySetAccuracyCredits = null,Object? adBonusCount = null,Object? adBonusCredits = null,Object? usedCredits = null,Object? remainingCredits = null,}) {
  return _then(_CreditHistoryDayResponse(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,baseCredits: null == baseCredits ? _self.baseCredits : baseCredits // ignore: cast_nullable_to_non_nullable
as int,dailySetCompletionCredits: null == dailySetCompletionCredits ? _self.dailySetCompletionCredits : dailySetCompletionCredits // ignore: cast_nullable_to_non_nullable
as int,dailySetAccuracyCredits: null == dailySetAccuracyCredits ? _self.dailySetAccuracyCredits : dailySetAccuracyCredits // ignore: cast_nullable_to_non_nullable
as int,adBonusCount: null == adBonusCount ? _self.adBonusCount : adBonusCount // ignore: cast_nullable_to_non_nullable
as int,adBonusCredits: null == adBonusCredits ? _self.adBonusCredits : adBonusCredits // ignore: cast_nullable_to_non_nullable
as int,usedCredits: null == usedCredits ? _self.usedCredits : usedCredits // ignore: cast_nullable_to_non_nullable
as int,remainingCredits: null == remainingCredits ? _self.remainingCredits : remainingCredits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

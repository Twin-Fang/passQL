// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_plan_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberPlanResponse {

// 서버 결제 스위치 (false 면 서버가 모든 회원을 프로처럼 취급)
 bool get isBillingEnabled;// 서버에 새 등급이 생겨도 깨지지 않게 모르는 값은 무료로 봄
@JsonKey(unknownEnumValue: MemberPlanType.free) MemberPlanType get plan;// 프로 만료 시각 (KST, 무료면 null)
 DateTime? get proExpiresAt;// 오늘 제출한 서로 다른 랜덤 문제 수 (오늘의 문제 제외)
 int get todayRandomSolvedCount;// 무료 하루 랜덤 문제 기본 한도 (보너스 제외, 혜택 비교 문구용)
 int get dailyFreeLimit;// 오늘 무료 랜덤 문제 유효 한도 (기본 + 받은 보너스, 옛 서버면 0, #808)
 int get todayFreeLimit;// 오늘 받은 무료 한도 보너스 (#808)
 DailyFreeBonus get dailyBonus;// deprecated: 옛 앱(1.36·1.37) 호환용 3개월권 예상 만료일. 화면은 passOptions 사용
 DateTime? get purchasableUntil;// 구매할 수 있는 이용권 (서버 순서: 3개월 먼저, 결제 꺼짐·상품 없음이면 빈 목록)
 List<PassOption> get passOptions;// 가장 최근 검증 구매 시각 (KST, 구매 없음·관리자 부여만 있으면 null)
 DateTime? get lastPurchasedAt;// 가장 최근 검증 구매의 Play 주문 번호 (구매 없음·관리자 부여만 있으면 null)
 String? get lastOrderId;
/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberPlanResponseCopyWith<MemberPlanResponse> get copyWith => _$MemberPlanResponseCopyWithImpl<MemberPlanResponse>(this as MemberPlanResponse, _$identity);

  /// Serializes this MemberPlanResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberPlanResponse&&(identical(other.isBillingEnabled, isBillingEnabled) || other.isBillingEnabled == isBillingEnabled)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.proExpiresAt, proExpiresAt) || other.proExpiresAt == proExpiresAt)&&(identical(other.todayRandomSolvedCount, todayRandomSolvedCount) || other.todayRandomSolvedCount == todayRandomSolvedCount)&&(identical(other.dailyFreeLimit, dailyFreeLimit) || other.dailyFreeLimit == dailyFreeLimit)&&(identical(other.todayFreeLimit, todayFreeLimit) || other.todayFreeLimit == todayFreeLimit)&&(identical(other.dailyBonus, dailyBonus) || other.dailyBonus == dailyBonus)&&(identical(other.purchasableUntil, purchasableUntil) || other.purchasableUntil == purchasableUntil)&&const DeepCollectionEquality().equals(other.passOptions, passOptions)&&(identical(other.lastPurchasedAt, lastPurchasedAt) || other.lastPurchasedAt == lastPurchasedAt)&&(identical(other.lastOrderId, lastOrderId) || other.lastOrderId == lastOrderId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isBillingEnabled,plan,proExpiresAt,todayRandomSolvedCount,dailyFreeLimit,todayFreeLimit,dailyBonus,purchasableUntil,const DeepCollectionEquality().hash(passOptions),lastPurchasedAt,lastOrderId);

@override
String toString() {
  return 'MemberPlanResponse(isBillingEnabled: $isBillingEnabled, plan: $plan, proExpiresAt: $proExpiresAt, todayRandomSolvedCount: $todayRandomSolvedCount, dailyFreeLimit: $dailyFreeLimit, todayFreeLimit: $todayFreeLimit, dailyBonus: $dailyBonus, purchasableUntil: $purchasableUntil, passOptions: $passOptions, lastPurchasedAt: $lastPurchasedAt, lastOrderId: $lastOrderId)';
}


}

/// @nodoc
abstract mixin class $MemberPlanResponseCopyWith<$Res>  {
  factory $MemberPlanResponseCopyWith(MemberPlanResponse value, $Res Function(MemberPlanResponse) _then) = _$MemberPlanResponseCopyWithImpl;
@useResult
$Res call({
 bool isBillingEnabled,@JsonKey(unknownEnumValue: MemberPlanType.free) MemberPlanType plan, DateTime? proExpiresAt, int todayRandomSolvedCount, int dailyFreeLimit, int todayFreeLimit, DailyFreeBonus dailyBonus, DateTime? purchasableUntil, List<PassOption> passOptions, DateTime? lastPurchasedAt, String? lastOrderId
});


$DailyFreeBonusCopyWith<$Res> get dailyBonus;

}
/// @nodoc
class _$MemberPlanResponseCopyWithImpl<$Res>
    implements $MemberPlanResponseCopyWith<$Res> {
  _$MemberPlanResponseCopyWithImpl(this._self, this._then);

  final MemberPlanResponse _self;
  final $Res Function(MemberPlanResponse) _then;

/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isBillingEnabled = null,Object? plan = null,Object? proExpiresAt = freezed,Object? todayRandomSolvedCount = null,Object? dailyFreeLimit = null,Object? todayFreeLimit = null,Object? dailyBonus = null,Object? purchasableUntil = freezed,Object? passOptions = null,Object? lastPurchasedAt = freezed,Object? lastOrderId = freezed,}) {
  return _then(_self.copyWith(
isBillingEnabled: null == isBillingEnabled ? _self.isBillingEnabled : isBillingEnabled // ignore: cast_nullable_to_non_nullable
as bool,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as MemberPlanType,proExpiresAt: freezed == proExpiresAt ? _self.proExpiresAt : proExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,todayRandomSolvedCount: null == todayRandomSolvedCount ? _self.todayRandomSolvedCount : todayRandomSolvedCount // ignore: cast_nullable_to_non_nullable
as int,dailyFreeLimit: null == dailyFreeLimit ? _self.dailyFreeLimit : dailyFreeLimit // ignore: cast_nullable_to_non_nullable
as int,todayFreeLimit: null == todayFreeLimit ? _self.todayFreeLimit : todayFreeLimit // ignore: cast_nullable_to_non_nullable
as int,dailyBonus: null == dailyBonus ? _self.dailyBonus : dailyBonus // ignore: cast_nullable_to_non_nullable
as DailyFreeBonus,purchasableUntil: freezed == purchasableUntil ? _self.purchasableUntil : purchasableUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,passOptions: null == passOptions ? _self.passOptions : passOptions // ignore: cast_nullable_to_non_nullable
as List<PassOption>,lastPurchasedAt: freezed == lastPurchasedAt ? _self.lastPurchasedAt : lastPurchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOrderId: freezed == lastOrderId ? _self.lastOrderId : lastOrderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyFreeBonusCopyWith<$Res> get dailyBonus {
  
  return $DailyFreeBonusCopyWith<$Res>(_self.dailyBonus, (value) {
    return _then(_self.copyWith(dailyBonus: value));
  });
}
}


/// Adds pattern-matching-related methods to [MemberPlanResponse].
extension MemberPlanResponsePatterns on MemberPlanResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberPlanResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberPlanResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberPlanResponse value)  $default,){
final _that = this;
switch (_that) {
case _MemberPlanResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberPlanResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MemberPlanResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isBillingEnabled, @JsonKey(unknownEnumValue: MemberPlanType.free)  MemberPlanType plan,  DateTime? proExpiresAt,  int todayRandomSolvedCount,  int dailyFreeLimit,  int todayFreeLimit,  DailyFreeBonus dailyBonus,  DateTime? purchasableUntil,  List<PassOption> passOptions,  DateTime? lastPurchasedAt,  String? lastOrderId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberPlanResponse() when $default != null:
return $default(_that.isBillingEnabled,_that.plan,_that.proExpiresAt,_that.todayRandomSolvedCount,_that.dailyFreeLimit,_that.todayFreeLimit,_that.dailyBonus,_that.purchasableUntil,_that.passOptions,_that.lastPurchasedAt,_that.lastOrderId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isBillingEnabled, @JsonKey(unknownEnumValue: MemberPlanType.free)  MemberPlanType plan,  DateTime? proExpiresAt,  int todayRandomSolvedCount,  int dailyFreeLimit,  int todayFreeLimit,  DailyFreeBonus dailyBonus,  DateTime? purchasableUntil,  List<PassOption> passOptions,  DateTime? lastPurchasedAt,  String? lastOrderId)  $default,) {final _that = this;
switch (_that) {
case _MemberPlanResponse():
return $default(_that.isBillingEnabled,_that.plan,_that.proExpiresAt,_that.todayRandomSolvedCount,_that.dailyFreeLimit,_that.todayFreeLimit,_that.dailyBonus,_that.purchasableUntil,_that.passOptions,_that.lastPurchasedAt,_that.lastOrderId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isBillingEnabled, @JsonKey(unknownEnumValue: MemberPlanType.free)  MemberPlanType plan,  DateTime? proExpiresAt,  int todayRandomSolvedCount,  int dailyFreeLimit,  int todayFreeLimit,  DailyFreeBonus dailyBonus,  DateTime? purchasableUntil,  List<PassOption> passOptions,  DateTime? lastPurchasedAt,  String? lastOrderId)?  $default,) {final _that = this;
switch (_that) {
case _MemberPlanResponse() when $default != null:
return $default(_that.isBillingEnabled,_that.plan,_that.proExpiresAt,_that.todayRandomSolvedCount,_that.dailyFreeLimit,_that.todayFreeLimit,_that.dailyBonus,_that.purchasableUntil,_that.passOptions,_that.lastPurchasedAt,_that.lastOrderId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberPlanResponse implements MemberPlanResponse {
  const _MemberPlanResponse({this.isBillingEnabled = false, @JsonKey(unknownEnumValue: MemberPlanType.free) this.plan = MemberPlanType.free, this.proExpiresAt, this.todayRandomSolvedCount = 0, this.dailyFreeLimit = 0, this.todayFreeLimit = 0, this.dailyBonus = const DailyFreeBonus(), this.purchasableUntil, final  List<PassOption> passOptions = const <PassOption>[], this.lastPurchasedAt, this.lastOrderId}): _passOptions = passOptions;
  factory _MemberPlanResponse.fromJson(Map<String, dynamic> json) => _$MemberPlanResponseFromJson(json);

// 서버 결제 스위치 (false 면 서버가 모든 회원을 프로처럼 취급)
@override@JsonKey() final  bool isBillingEnabled;
// 서버에 새 등급이 생겨도 깨지지 않게 모르는 값은 무료로 봄
@override@JsonKey(unknownEnumValue: MemberPlanType.free) final  MemberPlanType plan;
// 프로 만료 시각 (KST, 무료면 null)
@override final  DateTime? proExpiresAt;
// 오늘 제출한 서로 다른 랜덤 문제 수 (오늘의 문제 제외)
@override@JsonKey() final  int todayRandomSolvedCount;
// 무료 하루 랜덤 문제 기본 한도 (보너스 제외, 혜택 비교 문구용)
@override@JsonKey() final  int dailyFreeLimit;
// 오늘 무료 랜덤 문제 유효 한도 (기본 + 받은 보너스, 옛 서버면 0, #808)
@override@JsonKey() final  int todayFreeLimit;
// 오늘 받은 무료 한도 보너스 (#808)
@override@JsonKey() final  DailyFreeBonus dailyBonus;
// deprecated: 옛 앱(1.36·1.37) 호환용 3개월권 예상 만료일. 화면은 passOptions 사용
@override final  DateTime? purchasableUntil;
// 구매할 수 있는 이용권 (서버 순서: 3개월 먼저, 결제 꺼짐·상품 없음이면 빈 목록)
 final  List<PassOption> _passOptions;
// 구매할 수 있는 이용권 (서버 순서: 3개월 먼저, 결제 꺼짐·상품 없음이면 빈 목록)
@override@JsonKey() List<PassOption> get passOptions {
  if (_passOptions is EqualUnmodifiableListView) return _passOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_passOptions);
}

// 가장 최근 검증 구매 시각 (KST, 구매 없음·관리자 부여만 있으면 null)
@override final  DateTime? lastPurchasedAt;
// 가장 최근 검증 구매의 Play 주문 번호 (구매 없음·관리자 부여만 있으면 null)
@override final  String? lastOrderId;

/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberPlanResponseCopyWith<_MemberPlanResponse> get copyWith => __$MemberPlanResponseCopyWithImpl<_MemberPlanResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberPlanResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberPlanResponse&&(identical(other.isBillingEnabled, isBillingEnabled) || other.isBillingEnabled == isBillingEnabled)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.proExpiresAt, proExpiresAt) || other.proExpiresAt == proExpiresAt)&&(identical(other.todayRandomSolvedCount, todayRandomSolvedCount) || other.todayRandomSolvedCount == todayRandomSolvedCount)&&(identical(other.dailyFreeLimit, dailyFreeLimit) || other.dailyFreeLimit == dailyFreeLimit)&&(identical(other.todayFreeLimit, todayFreeLimit) || other.todayFreeLimit == todayFreeLimit)&&(identical(other.dailyBonus, dailyBonus) || other.dailyBonus == dailyBonus)&&(identical(other.purchasableUntil, purchasableUntil) || other.purchasableUntil == purchasableUntil)&&const DeepCollectionEquality().equals(other._passOptions, _passOptions)&&(identical(other.lastPurchasedAt, lastPurchasedAt) || other.lastPurchasedAt == lastPurchasedAt)&&(identical(other.lastOrderId, lastOrderId) || other.lastOrderId == lastOrderId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isBillingEnabled,plan,proExpiresAt,todayRandomSolvedCount,dailyFreeLimit,todayFreeLimit,dailyBonus,purchasableUntil,const DeepCollectionEquality().hash(_passOptions),lastPurchasedAt,lastOrderId);

@override
String toString() {
  return 'MemberPlanResponse(isBillingEnabled: $isBillingEnabled, plan: $plan, proExpiresAt: $proExpiresAt, todayRandomSolvedCount: $todayRandomSolvedCount, dailyFreeLimit: $dailyFreeLimit, todayFreeLimit: $todayFreeLimit, dailyBonus: $dailyBonus, purchasableUntil: $purchasableUntil, passOptions: $passOptions, lastPurchasedAt: $lastPurchasedAt, lastOrderId: $lastOrderId)';
}


}

/// @nodoc
abstract mixin class _$MemberPlanResponseCopyWith<$Res> implements $MemberPlanResponseCopyWith<$Res> {
  factory _$MemberPlanResponseCopyWith(_MemberPlanResponse value, $Res Function(_MemberPlanResponse) _then) = __$MemberPlanResponseCopyWithImpl;
@override @useResult
$Res call({
 bool isBillingEnabled,@JsonKey(unknownEnumValue: MemberPlanType.free) MemberPlanType plan, DateTime? proExpiresAt, int todayRandomSolvedCount, int dailyFreeLimit, int todayFreeLimit, DailyFreeBonus dailyBonus, DateTime? purchasableUntil, List<PassOption> passOptions, DateTime? lastPurchasedAt, String? lastOrderId
});


@override $DailyFreeBonusCopyWith<$Res> get dailyBonus;

}
/// @nodoc
class __$MemberPlanResponseCopyWithImpl<$Res>
    implements _$MemberPlanResponseCopyWith<$Res> {
  __$MemberPlanResponseCopyWithImpl(this._self, this._then);

  final _MemberPlanResponse _self;
  final $Res Function(_MemberPlanResponse) _then;

/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isBillingEnabled = null,Object? plan = null,Object? proExpiresAt = freezed,Object? todayRandomSolvedCount = null,Object? dailyFreeLimit = null,Object? todayFreeLimit = null,Object? dailyBonus = null,Object? purchasableUntil = freezed,Object? passOptions = null,Object? lastPurchasedAt = freezed,Object? lastOrderId = freezed,}) {
  return _then(_MemberPlanResponse(
isBillingEnabled: null == isBillingEnabled ? _self.isBillingEnabled : isBillingEnabled // ignore: cast_nullable_to_non_nullable
as bool,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as MemberPlanType,proExpiresAt: freezed == proExpiresAt ? _self.proExpiresAt : proExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,todayRandomSolvedCount: null == todayRandomSolvedCount ? _self.todayRandomSolvedCount : todayRandomSolvedCount // ignore: cast_nullable_to_non_nullable
as int,dailyFreeLimit: null == dailyFreeLimit ? _self.dailyFreeLimit : dailyFreeLimit // ignore: cast_nullable_to_non_nullable
as int,todayFreeLimit: null == todayFreeLimit ? _self.todayFreeLimit : todayFreeLimit // ignore: cast_nullable_to_non_nullable
as int,dailyBonus: null == dailyBonus ? _self.dailyBonus : dailyBonus // ignore: cast_nullable_to_non_nullable
as DailyFreeBonus,purchasableUntil: freezed == purchasableUntil ? _self.purchasableUntil : purchasableUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,passOptions: null == passOptions ? _self._passOptions : passOptions // ignore: cast_nullable_to_non_nullable
as List<PassOption>,lastPurchasedAt: freezed == lastPurchasedAt ? _self.lastPurchasedAt : lastPurchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOrderId: freezed == lastOrderId ? _self.lastOrderId : lastOrderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MemberPlanResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyFreeBonusCopyWith<$Res> get dailyBonus {
  
  return $DailyFreeBonusCopyWith<$Res>(_self.dailyBonus, (value) {
    return _then(_self.copyWith(dailyBonus: value));
  });
}
}


/// @nodoc
mixin _$DailyFreeBonus {

// 오늘의 세트 완료(배정 문제 전부 제출) 보너스 받음
 bool get isDailySetCompletionEarned;// 오늘의 세트 정답 80% 이상 보너스 받음
 bool get isDailySetAccuracyEarned;// 오늘 받은 광고 보너스 횟수
 int get adBonusUsedCount;// 옛 앱 호환 값 (서버가 받은 횟수 + 1 을 줌, 횟수 제한 없음 #963). 새 앱은 0보다 큰지(광고 보너스 대상)만 봄
 int get adBonusMaxCount;// 보너스 1회분 문제 수
 int get bonusQuestionCount;
/// Create a copy of DailyFreeBonus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyFreeBonusCopyWith<DailyFreeBonus> get copyWith => _$DailyFreeBonusCopyWithImpl<DailyFreeBonus>(this as DailyFreeBonus, _$identity);

  /// Serializes this DailyFreeBonus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyFreeBonus&&(identical(other.isDailySetCompletionEarned, isDailySetCompletionEarned) || other.isDailySetCompletionEarned == isDailySetCompletionEarned)&&(identical(other.isDailySetAccuracyEarned, isDailySetAccuracyEarned) || other.isDailySetAccuracyEarned == isDailySetAccuracyEarned)&&(identical(other.adBonusUsedCount, adBonusUsedCount) || other.adBonusUsedCount == adBonusUsedCount)&&(identical(other.adBonusMaxCount, adBonusMaxCount) || other.adBonusMaxCount == adBonusMaxCount)&&(identical(other.bonusQuestionCount, bonusQuestionCount) || other.bonusQuestionCount == bonusQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isDailySetCompletionEarned,isDailySetAccuracyEarned,adBonusUsedCount,adBonusMaxCount,bonusQuestionCount);

@override
String toString() {
  return 'DailyFreeBonus(isDailySetCompletionEarned: $isDailySetCompletionEarned, isDailySetAccuracyEarned: $isDailySetAccuracyEarned, adBonusUsedCount: $adBonusUsedCount, adBonusMaxCount: $adBonusMaxCount, bonusQuestionCount: $bonusQuestionCount)';
}


}

/// @nodoc
abstract mixin class $DailyFreeBonusCopyWith<$Res>  {
  factory $DailyFreeBonusCopyWith(DailyFreeBonus value, $Res Function(DailyFreeBonus) _then) = _$DailyFreeBonusCopyWithImpl;
@useResult
$Res call({
 bool isDailySetCompletionEarned, bool isDailySetAccuracyEarned, int adBonusUsedCount, int adBonusMaxCount, int bonusQuestionCount
});




}
/// @nodoc
class _$DailyFreeBonusCopyWithImpl<$Res>
    implements $DailyFreeBonusCopyWith<$Res> {
  _$DailyFreeBonusCopyWithImpl(this._self, this._then);

  final DailyFreeBonus _self;
  final $Res Function(DailyFreeBonus) _then;

/// Create a copy of DailyFreeBonus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDailySetCompletionEarned = null,Object? isDailySetAccuracyEarned = null,Object? adBonusUsedCount = null,Object? adBonusMaxCount = null,Object? bonusQuestionCount = null,}) {
  return _then(_self.copyWith(
isDailySetCompletionEarned: null == isDailySetCompletionEarned ? _self.isDailySetCompletionEarned : isDailySetCompletionEarned // ignore: cast_nullable_to_non_nullable
as bool,isDailySetAccuracyEarned: null == isDailySetAccuracyEarned ? _self.isDailySetAccuracyEarned : isDailySetAccuracyEarned // ignore: cast_nullable_to_non_nullable
as bool,adBonusUsedCount: null == adBonusUsedCount ? _self.adBonusUsedCount : adBonusUsedCount // ignore: cast_nullable_to_non_nullable
as int,adBonusMaxCount: null == adBonusMaxCount ? _self.adBonusMaxCount : adBonusMaxCount // ignore: cast_nullable_to_non_nullable
as int,bonusQuestionCount: null == bonusQuestionCount ? _self.bonusQuestionCount : bonusQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyFreeBonus].
extension DailyFreeBonusPatterns on DailyFreeBonus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyFreeBonus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyFreeBonus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyFreeBonus value)  $default,){
final _that = this;
switch (_that) {
case _DailyFreeBonus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyFreeBonus value)?  $default,){
final _that = this;
switch (_that) {
case _DailyFreeBonus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isDailySetCompletionEarned,  bool isDailySetAccuracyEarned,  int adBonusUsedCount,  int adBonusMaxCount,  int bonusQuestionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyFreeBonus() when $default != null:
return $default(_that.isDailySetCompletionEarned,_that.isDailySetAccuracyEarned,_that.adBonusUsedCount,_that.adBonusMaxCount,_that.bonusQuestionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isDailySetCompletionEarned,  bool isDailySetAccuracyEarned,  int adBonusUsedCount,  int adBonusMaxCount,  int bonusQuestionCount)  $default,) {final _that = this;
switch (_that) {
case _DailyFreeBonus():
return $default(_that.isDailySetCompletionEarned,_that.isDailySetAccuracyEarned,_that.adBonusUsedCount,_that.adBonusMaxCount,_that.bonusQuestionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isDailySetCompletionEarned,  bool isDailySetAccuracyEarned,  int adBonusUsedCount,  int adBonusMaxCount,  int bonusQuestionCount)?  $default,) {final _that = this;
switch (_that) {
case _DailyFreeBonus() when $default != null:
return $default(_that.isDailySetCompletionEarned,_that.isDailySetAccuracyEarned,_that.adBonusUsedCount,_that.adBonusMaxCount,_that.bonusQuestionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyFreeBonus extends DailyFreeBonus {
  const _DailyFreeBonus({this.isDailySetCompletionEarned = false, this.isDailySetAccuracyEarned = false, this.adBonusUsedCount = 0, this.adBonusMaxCount = 0, this.bonusQuestionCount = 0}): super._();
  factory _DailyFreeBonus.fromJson(Map<String, dynamic> json) => _$DailyFreeBonusFromJson(json);

// 오늘의 세트 완료(배정 문제 전부 제출) 보너스 받음
@override@JsonKey() final  bool isDailySetCompletionEarned;
// 오늘의 세트 정답 80% 이상 보너스 받음
@override@JsonKey() final  bool isDailySetAccuracyEarned;
// 오늘 받은 광고 보너스 횟수
@override@JsonKey() final  int adBonusUsedCount;
// 옛 앱 호환 값 (서버가 받은 횟수 + 1 을 줌, 횟수 제한 없음 #963). 새 앱은 0보다 큰지(광고 보너스 대상)만 봄
@override@JsonKey() final  int adBonusMaxCount;
// 보너스 1회분 문제 수
@override@JsonKey() final  int bonusQuestionCount;

/// Create a copy of DailyFreeBonus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyFreeBonusCopyWith<_DailyFreeBonus> get copyWith => __$DailyFreeBonusCopyWithImpl<_DailyFreeBonus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyFreeBonusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyFreeBonus&&(identical(other.isDailySetCompletionEarned, isDailySetCompletionEarned) || other.isDailySetCompletionEarned == isDailySetCompletionEarned)&&(identical(other.isDailySetAccuracyEarned, isDailySetAccuracyEarned) || other.isDailySetAccuracyEarned == isDailySetAccuracyEarned)&&(identical(other.adBonusUsedCount, adBonusUsedCount) || other.adBonusUsedCount == adBonusUsedCount)&&(identical(other.adBonusMaxCount, adBonusMaxCount) || other.adBonusMaxCount == adBonusMaxCount)&&(identical(other.bonusQuestionCount, bonusQuestionCount) || other.bonusQuestionCount == bonusQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isDailySetCompletionEarned,isDailySetAccuracyEarned,adBonusUsedCount,adBonusMaxCount,bonusQuestionCount);

@override
String toString() {
  return 'DailyFreeBonus(isDailySetCompletionEarned: $isDailySetCompletionEarned, isDailySetAccuracyEarned: $isDailySetAccuracyEarned, adBonusUsedCount: $adBonusUsedCount, adBonusMaxCount: $adBonusMaxCount, bonusQuestionCount: $bonusQuestionCount)';
}


}

/// @nodoc
abstract mixin class _$DailyFreeBonusCopyWith<$Res> implements $DailyFreeBonusCopyWith<$Res> {
  factory _$DailyFreeBonusCopyWith(_DailyFreeBonus value, $Res Function(_DailyFreeBonus) _then) = __$DailyFreeBonusCopyWithImpl;
@override @useResult
$Res call({
 bool isDailySetCompletionEarned, bool isDailySetAccuracyEarned, int adBonusUsedCount, int adBonusMaxCount, int bonusQuestionCount
});




}
/// @nodoc
class __$DailyFreeBonusCopyWithImpl<$Res>
    implements _$DailyFreeBonusCopyWith<$Res> {
  __$DailyFreeBonusCopyWithImpl(this._self, this._then);

  final _DailyFreeBonus _self;
  final $Res Function(_DailyFreeBonus) _then;

/// Create a copy of DailyFreeBonus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDailySetCompletionEarned = null,Object? isDailySetAccuracyEarned = null,Object? adBonusUsedCount = null,Object? adBonusMaxCount = null,Object? bonusQuestionCount = null,}) {
  return _then(_DailyFreeBonus(
isDailySetCompletionEarned: null == isDailySetCompletionEarned ? _self.isDailySetCompletionEarned : isDailySetCompletionEarned // ignore: cast_nullable_to_non_nullable
as bool,isDailySetAccuracyEarned: null == isDailySetAccuracyEarned ? _self.isDailySetAccuracyEarned : isDailySetAccuracyEarned // ignore: cast_nullable_to_non_nullable
as bool,adBonusUsedCount: null == adBonusUsedCount ? _self.adBonusUsedCount : adBonusUsedCount // ignore: cast_nullable_to_non_nullable
as int,adBonusMaxCount: null == adBonusMaxCount ? _self.adBonusMaxCount : adBonusMaxCount // ignore: cast_nullable_to_non_nullable
as int,bonusQuestionCount: null == bonusQuestionCount ? _self.bonusQuestionCount : bonusQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PassOption {

// Play 일회성 상품 ID (예: pro_pass_3m)
 String get productId;// 이용 일수 (30 = 1개월, 90 = 3개월)
 int get durationDays;// 지금 구매하면 될 만료 시각 (보유 중이면 현재 만료일에 이어 붙인 값)
 DateTime get expiresAtIfPurchased;
/// Create a copy of PassOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassOptionCopyWith<PassOption> get copyWith => _$PassOptionCopyWithImpl<PassOption>(this as PassOption, _$identity);

  /// Serializes this PassOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassOption&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.expiresAtIfPurchased, expiresAtIfPurchased) || other.expiresAtIfPurchased == expiresAtIfPurchased));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,durationDays,expiresAtIfPurchased);

@override
String toString() {
  return 'PassOption(productId: $productId, durationDays: $durationDays, expiresAtIfPurchased: $expiresAtIfPurchased)';
}


}

/// @nodoc
abstract mixin class $PassOptionCopyWith<$Res>  {
  factory $PassOptionCopyWith(PassOption value, $Res Function(PassOption) _then) = _$PassOptionCopyWithImpl;
@useResult
$Res call({
 String productId, int durationDays, DateTime expiresAtIfPurchased
});




}
/// @nodoc
class _$PassOptionCopyWithImpl<$Res>
    implements $PassOptionCopyWith<$Res> {
  _$PassOptionCopyWithImpl(this._self, this._then);

  final PassOption _self;
  final $Res Function(PassOption) _then;

/// Create a copy of PassOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? durationDays = null,Object? expiresAtIfPurchased = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,expiresAtIfPurchased: null == expiresAtIfPurchased ? _self.expiresAtIfPurchased : expiresAtIfPurchased // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PassOption].
extension PassOptionPatterns on PassOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassOption value)  $default,){
final _that = this;
switch (_that) {
case _PassOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassOption value)?  $default,){
final _that = this;
switch (_that) {
case _PassOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  int durationDays,  DateTime expiresAtIfPurchased)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassOption() when $default != null:
return $default(_that.productId,_that.durationDays,_that.expiresAtIfPurchased);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  int durationDays,  DateTime expiresAtIfPurchased)  $default,) {final _that = this;
switch (_that) {
case _PassOption():
return $default(_that.productId,_that.durationDays,_that.expiresAtIfPurchased);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  int durationDays,  DateTime expiresAtIfPurchased)?  $default,) {final _that = this;
switch (_that) {
case _PassOption() when $default != null:
return $default(_that.productId,_that.durationDays,_that.expiresAtIfPurchased);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassOption implements PassOption {
  const _PassOption({required this.productId, required this.durationDays, required this.expiresAtIfPurchased});
  factory _PassOption.fromJson(Map<String, dynamic> json) => _$PassOptionFromJson(json);

// Play 일회성 상품 ID (예: pro_pass_3m)
@override final  String productId;
// 이용 일수 (30 = 1개월, 90 = 3개월)
@override final  int durationDays;
// 지금 구매하면 될 만료 시각 (보유 중이면 현재 만료일에 이어 붙인 값)
@override final  DateTime expiresAtIfPurchased;

/// Create a copy of PassOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassOptionCopyWith<_PassOption> get copyWith => __$PassOptionCopyWithImpl<_PassOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassOption&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays)&&(identical(other.expiresAtIfPurchased, expiresAtIfPurchased) || other.expiresAtIfPurchased == expiresAtIfPurchased));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,durationDays,expiresAtIfPurchased);

@override
String toString() {
  return 'PassOption(productId: $productId, durationDays: $durationDays, expiresAtIfPurchased: $expiresAtIfPurchased)';
}


}

/// @nodoc
abstract mixin class _$PassOptionCopyWith<$Res> implements $PassOptionCopyWith<$Res> {
  factory _$PassOptionCopyWith(_PassOption value, $Res Function(_PassOption) _then) = __$PassOptionCopyWithImpl;
@override @useResult
$Res call({
 String productId, int durationDays, DateTime expiresAtIfPurchased
});




}
/// @nodoc
class __$PassOptionCopyWithImpl<$Res>
    implements _$PassOptionCopyWith<$Res> {
  __$PassOptionCopyWithImpl(this._self, this._then);

  final _PassOption _self;
  final $Res Function(_PassOption) _then;

/// Create a copy of PassOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? durationDays = null,Object? expiresAtIfPurchased = null,}) {
  return _then(_PassOption(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,durationDays: null == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int,expiresAtIfPurchased: null == expiresAtIfPurchased ? _self.expiresAtIfPurchased : expiresAtIfPurchased // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on

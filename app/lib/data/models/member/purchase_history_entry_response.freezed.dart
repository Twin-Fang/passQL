// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_history_entry_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseHistoryEntryResponse {

// 서버에 새 종류가 생겨도 깨지지 않게 모르는 값은 스토어 구매로 봄
@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase) PurchaseHistoryKind get kind;// 구매·지급 시각 (KST)
 DateTime get purchasedAt;// 스토어 상품 ID (운영 지급이면 null)
 String? get productId;// 스토어 서버 값 PLAY·APP_STORE (운영 지급이면 null)
 String? get store;// 구매 상태 서버 값 VERIFIED·REVOKED (운영 지급이면 null)
 String? get status;// 이 구매·지급으로 정해진 프로 만료 시각 (KST)
 DateTime? get grantedExpiresAt;// 더한 이용 일수 (모르면 null)
 int? get grantedDays;// 결제 금액 x 1,000,000 (스토어가 알려 준 값만)
 int? get priceAmountMicros;// 결제 통화 ISO 4217 (예: KRW)
 String? get currencyCode;
/// Create a copy of PurchaseHistoryEntryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseHistoryEntryResponseCopyWith<PurchaseHistoryEntryResponse> get copyWith => _$PurchaseHistoryEntryResponseCopyWithImpl<PurchaseHistoryEntryResponse>(this as PurchaseHistoryEntryResponse, _$identity);

  /// Serializes this PurchaseHistoryEntryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseHistoryEntryResponse&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.store, store) || other.store == store)&&(identical(other.status, status) || other.status == status)&&(identical(other.grantedExpiresAt, grantedExpiresAt) || other.grantedExpiresAt == grantedExpiresAt)&&(identical(other.grantedDays, grantedDays) || other.grantedDays == grantedDays)&&(identical(other.priceAmountMicros, priceAmountMicros) || other.priceAmountMicros == priceAmountMicros)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,purchasedAt,productId,store,status,grantedExpiresAt,grantedDays,priceAmountMicros,currencyCode);

@override
String toString() {
  return 'PurchaseHistoryEntryResponse(kind: $kind, purchasedAt: $purchasedAt, productId: $productId, store: $store, status: $status, grantedExpiresAt: $grantedExpiresAt, grantedDays: $grantedDays, priceAmountMicros: $priceAmountMicros, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class $PurchaseHistoryEntryResponseCopyWith<$Res>  {
  factory $PurchaseHistoryEntryResponseCopyWith(PurchaseHistoryEntryResponse value, $Res Function(PurchaseHistoryEntryResponse) _then) = _$PurchaseHistoryEntryResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase) PurchaseHistoryKind kind, DateTime purchasedAt, String? productId, String? store, String? status, DateTime? grantedExpiresAt, int? grantedDays, int? priceAmountMicros, String? currencyCode
});




}
/// @nodoc
class _$PurchaseHistoryEntryResponseCopyWithImpl<$Res>
    implements $PurchaseHistoryEntryResponseCopyWith<$Res> {
  _$PurchaseHistoryEntryResponseCopyWithImpl(this._self, this._then);

  final PurchaseHistoryEntryResponse _self;
  final $Res Function(PurchaseHistoryEntryResponse) _then;

/// Create a copy of PurchaseHistoryEntryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? purchasedAt = null,Object? productId = freezed,Object? store = freezed,Object? status = freezed,Object? grantedExpiresAt = freezed,Object? grantedDays = freezed,Object? priceAmountMicros = freezed,Object? currencyCode = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PurchaseHistoryKind,purchasedAt: null == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,grantedExpiresAt: freezed == grantedExpiresAt ? _self.grantedExpiresAt : grantedExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,grantedDays: freezed == grantedDays ? _self.grantedDays : grantedDays // ignore: cast_nullable_to_non_nullable
as int?,priceAmountMicros: freezed == priceAmountMicros ? _self.priceAmountMicros : priceAmountMicros // ignore: cast_nullable_to_non_nullable
as int?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseHistoryEntryResponse].
extension PurchaseHistoryEntryResponsePatterns on PurchaseHistoryEntryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseHistoryEntryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseHistoryEntryResponse value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseHistoryEntryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase)  PurchaseHistoryKind kind,  DateTime purchasedAt,  String? productId,  String? store,  String? status,  DateTime? grantedExpiresAt,  int? grantedDays,  int? priceAmountMicros,  String? currencyCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse() when $default != null:
return $default(_that.kind,_that.purchasedAt,_that.productId,_that.store,_that.status,_that.grantedExpiresAt,_that.grantedDays,_that.priceAmountMicros,_that.currencyCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase)  PurchaseHistoryKind kind,  DateTime purchasedAt,  String? productId,  String? store,  String? status,  DateTime? grantedExpiresAt,  int? grantedDays,  int? priceAmountMicros,  String? currencyCode)  $default,) {final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse():
return $default(_that.kind,_that.purchasedAt,_that.productId,_that.store,_that.status,_that.grantedExpiresAt,_that.grantedDays,_that.priceAmountMicros,_that.currencyCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase)  PurchaseHistoryKind kind,  DateTime purchasedAt,  String? productId,  String? store,  String? status,  DateTime? grantedExpiresAt,  int? grantedDays,  int? priceAmountMicros,  String? currencyCode)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseHistoryEntryResponse() when $default != null:
return $default(_that.kind,_that.purchasedAt,_that.productId,_that.store,_that.status,_that.grantedExpiresAt,_that.grantedDays,_that.priceAmountMicros,_that.currencyCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseHistoryEntryResponse extends PurchaseHistoryEntryResponse {
  const _PurchaseHistoryEntryResponse({@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase) this.kind = PurchaseHistoryKind.storePurchase, required this.purchasedAt, this.productId, this.store, this.status, this.grantedExpiresAt, this.grantedDays, this.priceAmountMicros, this.currencyCode}): super._();
  factory _PurchaseHistoryEntryResponse.fromJson(Map<String, dynamic> json) => _$PurchaseHistoryEntryResponseFromJson(json);

// 서버에 새 종류가 생겨도 깨지지 않게 모르는 값은 스토어 구매로 봄
@override@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase) final  PurchaseHistoryKind kind;
// 구매·지급 시각 (KST)
@override final  DateTime purchasedAt;
// 스토어 상품 ID (운영 지급이면 null)
@override final  String? productId;
// 스토어 서버 값 PLAY·APP_STORE (운영 지급이면 null)
@override final  String? store;
// 구매 상태 서버 값 VERIFIED·REVOKED (운영 지급이면 null)
@override final  String? status;
// 이 구매·지급으로 정해진 프로 만료 시각 (KST)
@override final  DateTime? grantedExpiresAt;
// 더한 이용 일수 (모르면 null)
@override final  int? grantedDays;
// 결제 금액 x 1,000,000 (스토어가 알려 준 값만)
@override final  int? priceAmountMicros;
// 결제 통화 ISO 4217 (예: KRW)
@override final  String? currencyCode;

/// Create a copy of PurchaseHistoryEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseHistoryEntryResponseCopyWith<_PurchaseHistoryEntryResponse> get copyWith => __$PurchaseHistoryEntryResponseCopyWithImpl<_PurchaseHistoryEntryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseHistoryEntryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseHistoryEntryResponse&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.store, store) || other.store == store)&&(identical(other.status, status) || other.status == status)&&(identical(other.grantedExpiresAt, grantedExpiresAt) || other.grantedExpiresAt == grantedExpiresAt)&&(identical(other.grantedDays, grantedDays) || other.grantedDays == grantedDays)&&(identical(other.priceAmountMicros, priceAmountMicros) || other.priceAmountMicros == priceAmountMicros)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,purchasedAt,productId,store,status,grantedExpiresAt,grantedDays,priceAmountMicros,currencyCode);

@override
String toString() {
  return 'PurchaseHistoryEntryResponse(kind: $kind, purchasedAt: $purchasedAt, productId: $productId, store: $store, status: $status, grantedExpiresAt: $grantedExpiresAt, grantedDays: $grantedDays, priceAmountMicros: $priceAmountMicros, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class _$PurchaseHistoryEntryResponseCopyWith<$Res> implements $PurchaseHistoryEntryResponseCopyWith<$Res> {
  factory _$PurchaseHistoryEntryResponseCopyWith(_PurchaseHistoryEntryResponse value, $Res Function(_PurchaseHistoryEntryResponse) _then) = __$PurchaseHistoryEntryResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: PurchaseHistoryKind.storePurchase) PurchaseHistoryKind kind, DateTime purchasedAt, String? productId, String? store, String? status, DateTime? grantedExpiresAt, int? grantedDays, int? priceAmountMicros, String? currencyCode
});




}
/// @nodoc
class __$PurchaseHistoryEntryResponseCopyWithImpl<$Res>
    implements _$PurchaseHistoryEntryResponseCopyWith<$Res> {
  __$PurchaseHistoryEntryResponseCopyWithImpl(this._self, this._then);

  final _PurchaseHistoryEntryResponse _self;
  final $Res Function(_PurchaseHistoryEntryResponse) _then;

/// Create a copy of PurchaseHistoryEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? purchasedAt = null,Object? productId = freezed,Object? store = freezed,Object? status = freezed,Object? grantedExpiresAt = freezed,Object? grantedDays = freezed,Object? priceAmountMicros = freezed,Object? currencyCode = freezed,}) {
  return _then(_PurchaseHistoryEntryResponse(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PurchaseHistoryKind,purchasedAt: null == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,grantedExpiresAt: freezed == grantedExpiresAt ? _self.grantedExpiresAt : grantedExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,grantedDays: freezed == grantedDays ? _self.grantedDays : grantedDays // ignore: cast_nullable_to_non_nullable
as int?,priceAmountMicros: freezed == priceAmountMicros ? _self.priceAmountMicros : priceAmountMicros // ignore: cast_nullable_to_non_nullable
as int?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

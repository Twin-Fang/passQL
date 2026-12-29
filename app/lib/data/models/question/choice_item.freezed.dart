// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChoiceItem {

 String get key; String get kind; String get body; bool? get isCorrect; String? get rationale; int? get sortOrder;
/// Create a copy of ChoiceItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceItemCopyWith<ChoiceItem> get copyWith => _$ChoiceItemCopyWithImpl<ChoiceItem>(this as ChoiceItem, _$identity);

  /// Serializes this ChoiceItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceItem&&(identical(other.key, key) || other.key == key)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,kind,body,isCorrect,rationale,sortOrder);

@override
String toString() {
  return 'ChoiceItem(key: $key, kind: $kind, body: $body, isCorrect: $isCorrect, rationale: $rationale, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $ChoiceItemCopyWith<$Res>  {
  factory $ChoiceItemCopyWith(ChoiceItem value, $Res Function(ChoiceItem) _then) = _$ChoiceItemCopyWithImpl;
@useResult
$Res call({
 String key, String kind, String body, bool? isCorrect, String? rationale, int? sortOrder
});




}
/// @nodoc
class _$ChoiceItemCopyWithImpl<$Res>
    implements $ChoiceItemCopyWith<$Res> {
  _$ChoiceItemCopyWithImpl(this._self, this._then);

  final ChoiceItem _self;
  final $Res Function(ChoiceItem) _then;

/// Create a copy of ChoiceItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? kind = null,Object? body = null,Object? isCorrect = freezed,Object? rationale = freezed,Object? sortOrder = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChoiceItem].
extension ChoiceItemPatterns on ChoiceItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceItem value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceItem value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale,  int? sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChoiceItem() when $default != null:
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale,  int? sortOrder)  $default,) {final _that = this;
switch (_that) {
case _ChoiceItem():
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale,  int? sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _ChoiceItem() when $default != null:
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceItem implements ChoiceItem {
  const _ChoiceItem({required this.key, required this.kind, required this.body, this.isCorrect, this.rationale, this.sortOrder});
  factory _ChoiceItem.fromJson(Map<String, dynamic> json) => _$ChoiceItemFromJson(json);

@override final  String key;
@override final  String kind;
@override final  String body;
@override final  bool? isCorrect;
@override final  String? rationale;
@override final  int? sortOrder;

/// Create a copy of ChoiceItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceItemCopyWith<_ChoiceItem> get copyWith => __$ChoiceItemCopyWithImpl<_ChoiceItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceItem&&(identical(other.key, key) || other.key == key)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,kind,body,isCorrect,rationale,sortOrder);

@override
String toString() {
  return 'ChoiceItem(key: $key, kind: $kind, body: $body, isCorrect: $isCorrect, rationale: $rationale, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ChoiceItemCopyWith<$Res> implements $ChoiceItemCopyWith<$Res> {
  factory _$ChoiceItemCopyWith(_ChoiceItem value, $Res Function(_ChoiceItem) _then) = __$ChoiceItemCopyWithImpl;
@override @useResult
$Res call({
 String key, String kind, String body, bool? isCorrect, String? rationale, int? sortOrder
});




}
/// @nodoc
class __$ChoiceItemCopyWithImpl<$Res>
    implements _$ChoiceItemCopyWith<$Res> {
  __$ChoiceItemCopyWithImpl(this._self, this._then);

  final _ChoiceItem _self;
  final $Res Function(_ChoiceItem) _then;

/// Create a copy of ChoiceItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? kind = null,Object? body = null,Object? isCorrect = freezed,Object? rationale = freezed,Object? sortOrder = freezed,}) {
  return _then(_ChoiceItem(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on

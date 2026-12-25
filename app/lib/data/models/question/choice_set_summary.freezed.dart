// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice_set_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChoiceSetSummary {

 String get choiceSetUuid; String get source; String get status; bool? get sandboxValidationPassed; String? get createdAt; List<ChoiceItem> get items;
/// Create a copy of ChoiceSetSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceSetSummaryCopyWith<ChoiceSetSummary> get copyWith => _$ChoiceSetSummaryCopyWithImpl<ChoiceSetSummary>(this as ChoiceSetSummary, _$identity);

  /// Serializes this ChoiceSetSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceSetSummary&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.sandboxValidationPassed, sandboxValidationPassed) || other.sandboxValidationPassed == sandboxValidationPassed)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceSetUuid,source,status,sandboxValidationPassed,createdAt,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ChoiceSetSummary(choiceSetUuid: $choiceSetUuid, source: $source, status: $status, sandboxValidationPassed: $sandboxValidationPassed, createdAt: $createdAt, items: $items)';
}


}

/// @nodoc
abstract mixin class $ChoiceSetSummaryCopyWith<$Res>  {
  factory $ChoiceSetSummaryCopyWith(ChoiceSetSummary value, $Res Function(ChoiceSetSummary) _then) = _$ChoiceSetSummaryCopyWithImpl;
@useResult
$Res call({
 String choiceSetUuid, String source, String status, bool? sandboxValidationPassed, String? createdAt, List<ChoiceItem> items
});




}
/// @nodoc
class _$ChoiceSetSummaryCopyWithImpl<$Res>
    implements $ChoiceSetSummaryCopyWith<$Res> {
  _$ChoiceSetSummaryCopyWithImpl(this._self, this._then);

  final ChoiceSetSummary _self;
  final $Res Function(ChoiceSetSummary) _then;

/// Create a copy of ChoiceSetSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceSetUuid = null,Object? source = null,Object? status = null,Object? sandboxValidationPassed = freezed,Object? createdAt = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
choiceSetUuid: null == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sandboxValidationPassed: freezed == sandboxValidationPassed ? _self.sandboxValidationPassed : sandboxValidationPassed // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ChoiceItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChoiceSetSummary].
extension ChoiceSetSummaryPatterns on ChoiceSetSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceSetSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceSetSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceSetSummary value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceSetSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceSetSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceSetSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String choiceSetUuid,  String source,  String status,  bool? sandboxValidationPassed,  String? createdAt,  List<ChoiceItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChoiceSetSummary() when $default != null:
return $default(_that.choiceSetUuid,_that.source,_that.status,_that.sandboxValidationPassed,_that.createdAt,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String choiceSetUuid,  String source,  String status,  bool? sandboxValidationPassed,  String? createdAt,  List<ChoiceItem> items)  $default,) {final _that = this;
switch (_that) {
case _ChoiceSetSummary():
return $default(_that.choiceSetUuid,_that.source,_that.status,_that.sandboxValidationPassed,_that.createdAt,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String choiceSetUuid,  String source,  String status,  bool? sandboxValidationPassed,  String? createdAt,  List<ChoiceItem> items)?  $default,) {final _that = this;
switch (_that) {
case _ChoiceSetSummary() when $default != null:
return $default(_that.choiceSetUuid,_that.source,_that.status,_that.sandboxValidationPassed,_that.createdAt,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceSetSummary implements ChoiceSetSummary {
  const _ChoiceSetSummary({required this.choiceSetUuid, required this.source, required this.status, this.sandboxValidationPassed, this.createdAt, final  List<ChoiceItem> items = const []}): _items = items;
  factory _ChoiceSetSummary.fromJson(Map<String, dynamic> json) => _$ChoiceSetSummaryFromJson(json);

@override final  String choiceSetUuid;
@override final  String source;
@override final  String status;
@override final  bool? sandboxValidationPassed;
@override final  String? createdAt;
 final  List<ChoiceItem> _items;
@override@JsonKey() List<ChoiceItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ChoiceSetSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceSetSummaryCopyWith<_ChoiceSetSummary> get copyWith => __$ChoiceSetSummaryCopyWithImpl<_ChoiceSetSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceSetSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceSetSummary&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid)&&(identical(other.source, source) || other.source == source)&&(identical(other.status, status) || other.status == status)&&(identical(other.sandboxValidationPassed, sandboxValidationPassed) || other.sandboxValidationPassed == sandboxValidationPassed)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceSetUuid,source,status,sandboxValidationPassed,createdAt,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ChoiceSetSummary(choiceSetUuid: $choiceSetUuid, source: $source, status: $status, sandboxValidationPassed: $sandboxValidationPassed, createdAt: $createdAt, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ChoiceSetSummaryCopyWith<$Res> implements $ChoiceSetSummaryCopyWith<$Res> {
  factory _$ChoiceSetSummaryCopyWith(_ChoiceSetSummary value, $Res Function(_ChoiceSetSummary) _then) = __$ChoiceSetSummaryCopyWithImpl;
@override @useResult
$Res call({
 String choiceSetUuid, String source, String status, bool? sandboxValidationPassed, String? createdAt, List<ChoiceItem> items
});




}
/// @nodoc
class __$ChoiceSetSummaryCopyWithImpl<$Res>
    implements _$ChoiceSetSummaryCopyWith<$Res> {
  __$ChoiceSetSummaryCopyWithImpl(this._self, this._then);

  final _ChoiceSetSummary _self;
  final $Res Function(_ChoiceSetSummary) _then;

/// Create a copy of ChoiceSetSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceSetUuid = null,Object? source = null,Object? status = null,Object? sandboxValidationPassed = freezed,Object? createdAt = freezed,Object? items = null,}) {
  return _then(_ChoiceSetSummary(
choiceSetUuid: null == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,sandboxValidationPassed: freezed == sandboxValidationPassed ? _self.sandboxValidationPassed : sandboxValidationPassed // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ChoiceItem>,
  ));
}


}

// dart format on

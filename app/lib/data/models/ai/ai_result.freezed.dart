// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AiResult {

 String get text; int? get promptVersion;
/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiResultCopyWith<AiResult> get copyWith => _$AiResultCopyWithImpl<AiResult>(this as AiResult, _$identity);

  /// Serializes this AiResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiResult&&(identical(other.text, text) || other.text == text)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,promptVersion);

@override
String toString() {
  return 'AiResult(text: $text, promptVersion: $promptVersion)';
}


}

/// @nodoc
abstract mixin class $AiResultCopyWith<$Res>  {
  factory $AiResultCopyWith(AiResult value, $Res Function(AiResult) _then) = _$AiResultCopyWithImpl;
@useResult
$Res call({
 String text, int? promptVersion
});




}
/// @nodoc
class _$AiResultCopyWithImpl<$Res>
    implements $AiResultCopyWith<$Res> {
  _$AiResultCopyWithImpl(this._self, this._then);

  final AiResult _self;
  final $Res Function(AiResult) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? promptVersion = freezed,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AiResult].
extension AiResultPatterns on AiResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiResult value)  $default,){
final _that = this;
switch (_that) {
case _AiResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiResult value)?  $default,){
final _that = this;
switch (_that) {
case _AiResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int? promptVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that.text,_that.promptVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int? promptVersion)  $default,) {final _that = this;
switch (_that) {
case _AiResult():
return $default(_that.text,_that.promptVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int? promptVersion)?  $default,) {final _that = this;
switch (_that) {
case _AiResult() when $default != null:
return $default(_that.text,_that.promptVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiResult implements AiResult {
  const _AiResult({required this.text, this.promptVersion});
  factory _AiResult.fromJson(Map<String, dynamic> json) => _$AiResultFromJson(json);

@override final  String text;
@override final  int? promptVersion;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiResultCopyWith<_AiResult> get copyWith => __$AiResultCopyWithImpl<_AiResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiResult&&(identical(other.text, text) || other.text == text)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,promptVersion);

@override
String toString() {
  return 'AiResult(text: $text, promptVersion: $promptVersion)';
}


}

/// @nodoc
abstract mixin class _$AiResultCopyWith<$Res> implements $AiResultCopyWith<$Res> {
  factory _$AiResultCopyWith(_AiResult value, $Res Function(_AiResult) _then) = __$AiResultCopyWithImpl;
@override @useResult
$Res call({
 String text, int? promptVersion
});




}
/// @nodoc
class __$AiResultCopyWithImpl<$Res>
    implements _$AiResultCopyWith<$Res> {
  __$AiResultCopyWithImpl(this._self, this._then);

  final _AiResult _self;
  final $Res Function(_AiResult) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? promptVersion = freezed,}) {
  return _then(_AiResult(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on

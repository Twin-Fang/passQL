// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopicStat {

 String get topicUuid; String get displayName; double get correctRate; int get solvedCount;
/// Create a copy of TopicStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicStatCopyWith<TopicStat> get copyWith => _$TopicStatCopyWithImpl<TopicStat>(this as TopicStat, _$identity);

  /// Serializes this TopicStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicStat&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,correctRate,solvedCount);

@override
String toString() {
  return 'TopicStat(topicUuid: $topicUuid, displayName: $displayName, correctRate: $correctRate, solvedCount: $solvedCount)';
}


}

/// @nodoc
abstract mixin class $TopicStatCopyWith<$Res>  {
  factory $TopicStatCopyWith(TopicStat value, $Res Function(TopicStat) _then) = _$TopicStatCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String displayName, double correctRate, int solvedCount
});




}
/// @nodoc
class _$TopicStatCopyWithImpl<$Res>
    implements $TopicStatCopyWith<$Res> {
  _$TopicStatCopyWithImpl(this._self, this._then);

  final TopicStat _self;
  final $Res Function(TopicStat) _then;

/// Create a copy of TopicStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? displayName = null,Object? correctRate = null,Object? solvedCount = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicStat].
extension TopicStatPatterns on TopicStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicStat value)  $default,){
final _that = this;
switch (_that) {
case _TopicStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicStat value)?  $default,){
final _that = this;
switch (_that) {
case _TopicStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  double correctRate,  int solvedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicStat() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.correctRate,_that.solvedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  double correctRate,  int solvedCount)  $default,) {final _that = this;
switch (_that) {
case _TopicStat():
return $default(_that.topicUuid,_that.displayName,_that.correctRate,_that.solvedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String displayName,  double correctRate,  int solvedCount)?  $default,) {final _that = this;
switch (_that) {
case _TopicStat() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.correctRate,_that.solvedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicStat implements TopicStat {
  const _TopicStat({required this.topicUuid, required this.displayName, this.correctRate = 0.0, this.solvedCount = 0});
  factory _TopicStat.fromJson(Map<String, dynamic> json) => _$TopicStatFromJson(json);

@override final  String topicUuid;
@override final  String displayName;
@override@JsonKey() final  double correctRate;
@override@JsonKey() final  int solvedCount;

/// Create a copy of TopicStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicStatCopyWith<_TopicStat> get copyWith => __$TopicStatCopyWithImpl<_TopicStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicStatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicStat&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,correctRate,solvedCount);

@override
String toString() {
  return 'TopicStat(topicUuid: $topicUuid, displayName: $displayName, correctRate: $correctRate, solvedCount: $solvedCount)';
}


}

/// @nodoc
abstract mixin class _$TopicStatCopyWith<$Res> implements $TopicStatCopyWith<$Res> {
  factory _$TopicStatCopyWith(_TopicStat value, $Res Function(_TopicStat) _then) = __$TopicStatCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String displayName, double correctRate, int solvedCount
});




}
/// @nodoc
class __$TopicStatCopyWithImpl<$Res>
    implements _$TopicStatCopyWith<$Res> {
  __$TopicStatCopyWithImpl(this._self, this._then);

  final _TopicStat _self;
  final $Res Function(_TopicStat) _then;

/// Create a copy of TopicStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? displayName = null,Object? correctRate = null,Object? solvedCount = null,}) {
  return _then(_TopicStat(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

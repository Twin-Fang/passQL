// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_analysis_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopicAnalysisResponse {

 List<TopicStat> get topicStats;
/// Create a copy of TopicAnalysisResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicAnalysisResponseCopyWith<TopicAnalysisResponse> get copyWith => _$TopicAnalysisResponseCopyWithImpl<TopicAnalysisResponse>(this as TopicAnalysisResponse, _$identity);

  /// Serializes this TopicAnalysisResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicAnalysisResponse&&const DeepCollectionEquality().equals(other.topicStats, topicStats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(topicStats));

@override
String toString() {
  return 'TopicAnalysisResponse(topicStats: $topicStats)';
}


}

/// @nodoc
abstract mixin class $TopicAnalysisResponseCopyWith<$Res>  {
  factory $TopicAnalysisResponseCopyWith(TopicAnalysisResponse value, $Res Function(TopicAnalysisResponse) _then) = _$TopicAnalysisResponseCopyWithImpl;
@useResult
$Res call({
 List<TopicStat> topicStats
});




}
/// @nodoc
class _$TopicAnalysisResponseCopyWithImpl<$Res>
    implements $TopicAnalysisResponseCopyWith<$Res> {
  _$TopicAnalysisResponseCopyWithImpl(this._self, this._then);

  final TopicAnalysisResponse _self;
  final $Res Function(TopicAnalysisResponse) _then;

/// Create a copy of TopicAnalysisResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicStats = null,}) {
  return _then(_self.copyWith(
topicStats: null == topicStats ? _self.topicStats : topicStats // ignore: cast_nullable_to_non_nullable
as List<TopicStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicAnalysisResponse].
extension TopicAnalysisResponsePatterns on TopicAnalysisResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicAnalysisResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicAnalysisResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicAnalysisResponse value)  $default,){
final _that = this;
switch (_that) {
case _TopicAnalysisResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicAnalysisResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TopicAnalysisResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TopicStat> topicStats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicAnalysisResponse() when $default != null:
return $default(_that.topicStats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TopicStat> topicStats)  $default,) {final _that = this;
switch (_that) {
case _TopicAnalysisResponse():
return $default(_that.topicStats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TopicStat> topicStats)?  $default,) {final _that = this;
switch (_that) {
case _TopicAnalysisResponse() when $default != null:
return $default(_that.topicStats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicAnalysisResponse implements TopicAnalysisResponse {
  const _TopicAnalysisResponse({final  List<TopicStat> topicStats = const []}): _topicStats = topicStats;
  factory _TopicAnalysisResponse.fromJson(Map<String, dynamic> json) => _$TopicAnalysisResponseFromJson(json);

 final  List<TopicStat> _topicStats;
@override@JsonKey() List<TopicStat> get topicStats {
  if (_topicStats is EqualUnmodifiableListView) return _topicStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topicStats);
}


/// Create a copy of TopicAnalysisResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicAnalysisResponseCopyWith<_TopicAnalysisResponse> get copyWith => __$TopicAnalysisResponseCopyWithImpl<_TopicAnalysisResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicAnalysisResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicAnalysisResponse&&const DeepCollectionEquality().equals(other._topicStats, _topicStats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_topicStats));

@override
String toString() {
  return 'TopicAnalysisResponse(topicStats: $topicStats)';
}


}

/// @nodoc
abstract mixin class _$TopicAnalysisResponseCopyWith<$Res> implements $TopicAnalysisResponseCopyWith<$Res> {
  factory _$TopicAnalysisResponseCopyWith(_TopicAnalysisResponse value, $Res Function(_TopicAnalysisResponse) _then) = __$TopicAnalysisResponseCopyWithImpl;
@override @useResult
$Res call({
 List<TopicStat> topicStats
});




}
/// @nodoc
class __$TopicAnalysisResponseCopyWithImpl<$Res>
    implements _$TopicAnalysisResponseCopyWith<$Res> {
  __$TopicAnalysisResponseCopyWithImpl(this._self, this._then);

  final _TopicAnalysisResponse _self;
  final $Res Function(_TopicAnalysisResponse) _then;

/// Create a copy of TopicAnalysisResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicStats = null,}) {
  return _then(_TopicAnalysisResponse(
topicStats: null == topicStats ? _self._topicStats : topicStats // ignore: cast_nullable_to_non_nullable
as List<TopicStat>,
  ));
}


}

// dart format on

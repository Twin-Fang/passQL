// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'concept_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConceptTopicListResponse {

 bool get isAvailable; int get freeTopicCount; List<ConceptTopicSummary> get topics;
/// Create a copy of ConceptTopicListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptTopicListResponseCopyWith<ConceptTopicListResponse> get copyWith => _$ConceptTopicListResponseCopyWithImpl<ConceptTopicListResponse>(this as ConceptTopicListResponse, _$identity);

  /// Serializes this ConceptTopicListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptTopicListResponse&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.freeTopicCount, freeTopicCount) || other.freeTopicCount == freeTopicCount)&&const DeepCollectionEquality().equals(other.topics, topics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isAvailable,freeTopicCount,const DeepCollectionEquality().hash(topics));

@override
String toString() {
  return 'ConceptTopicListResponse(isAvailable: $isAvailable, freeTopicCount: $freeTopicCount, topics: $topics)';
}


}

/// @nodoc
abstract mixin class $ConceptTopicListResponseCopyWith<$Res>  {
  factory $ConceptTopicListResponseCopyWith(ConceptTopicListResponse value, $Res Function(ConceptTopicListResponse) _then) = _$ConceptTopicListResponseCopyWithImpl;
@useResult
$Res call({
 bool isAvailable, int freeTopicCount, List<ConceptTopicSummary> topics
});




}
/// @nodoc
class _$ConceptTopicListResponseCopyWithImpl<$Res>
    implements $ConceptTopicListResponseCopyWith<$Res> {
  _$ConceptTopicListResponseCopyWithImpl(this._self, this._then);

  final ConceptTopicListResponse _self;
  final $Res Function(ConceptTopicListResponse) _then;

/// Create a copy of ConceptTopicListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isAvailable = null,Object? freeTopicCount = null,Object? topics = null,}) {
  return _then(_self.copyWith(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,freeTopicCount: null == freeTopicCount ? _self.freeTopicCount : freeTopicCount // ignore: cast_nullable_to_non_nullable
as int,topics: null == topics ? _self.topics : topics // ignore: cast_nullable_to_non_nullable
as List<ConceptTopicSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptTopicListResponse].
extension ConceptTopicListResponsePatterns on ConceptTopicListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptTopicListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptTopicListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptTopicListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptTopicListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptTopicListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptTopicListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isAvailable,  int freeTopicCount,  List<ConceptTopicSummary> topics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptTopicListResponse() when $default != null:
return $default(_that.isAvailable,_that.freeTopicCount,_that.topics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isAvailable,  int freeTopicCount,  List<ConceptTopicSummary> topics)  $default,) {final _that = this;
switch (_that) {
case _ConceptTopicListResponse():
return $default(_that.isAvailable,_that.freeTopicCount,_that.topics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isAvailable,  int freeTopicCount,  List<ConceptTopicSummary> topics)?  $default,) {final _that = this;
switch (_that) {
case _ConceptTopicListResponse() when $default != null:
return $default(_that.isAvailable,_that.freeTopicCount,_that.topics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptTopicListResponse implements ConceptTopicListResponse {
  const _ConceptTopicListResponse({this.isAvailable = false, this.freeTopicCount = 2, final  List<ConceptTopicSummary> topics = const []}): _topics = topics;
  factory _ConceptTopicListResponse.fromJson(Map<String, dynamic> json) => _$ConceptTopicListResponseFromJson(json);

@override@JsonKey() final  bool isAvailable;
@override@JsonKey() final  int freeTopicCount;
 final  List<ConceptTopicSummary> _topics;
@override@JsonKey() List<ConceptTopicSummary> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}


/// Create a copy of ConceptTopicListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptTopicListResponseCopyWith<_ConceptTopicListResponse> get copyWith => __$ConceptTopicListResponseCopyWithImpl<_ConceptTopicListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptTopicListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptTopicListResponse&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.freeTopicCount, freeTopicCount) || other.freeTopicCount == freeTopicCount)&&const DeepCollectionEquality().equals(other._topics, _topics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isAvailable,freeTopicCount,const DeepCollectionEquality().hash(_topics));

@override
String toString() {
  return 'ConceptTopicListResponse(isAvailable: $isAvailable, freeTopicCount: $freeTopicCount, topics: $topics)';
}


}

/// @nodoc
abstract mixin class _$ConceptTopicListResponseCopyWith<$Res> implements $ConceptTopicListResponseCopyWith<$Res> {
  factory _$ConceptTopicListResponseCopyWith(_ConceptTopicListResponse value, $Res Function(_ConceptTopicListResponse) _then) = __$ConceptTopicListResponseCopyWithImpl;
@override @useResult
$Res call({
 bool isAvailable, int freeTopicCount, List<ConceptTopicSummary> topics
});




}
/// @nodoc
class __$ConceptTopicListResponseCopyWithImpl<$Res>
    implements _$ConceptTopicListResponseCopyWith<$Res> {
  __$ConceptTopicListResponseCopyWithImpl(this._self, this._then);

  final _ConceptTopicListResponse _self;
  final $Res Function(_ConceptTopicListResponse) _then;

/// Create a copy of ConceptTopicListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isAvailable = null,Object? freeTopicCount = null,Object? topics = null,}) {
  return _then(_ConceptTopicListResponse(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,freeTopicCount: null == freeTopicCount ? _self.freeTopicCount : freeTopicCount // ignore: cast_nullable_to_non_nullable
as int,topics: null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<ConceptTopicSummary>,
  ));
}


}


/// @nodoc
mixin _$ConceptTopicSummary {

 String get topicUuid; String get displayName; int get orderIndex; int get conceptCount; int get completedCount; bool get isLocked;
/// Create a copy of ConceptTopicSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptTopicSummaryCopyWith<ConceptTopicSummary> get copyWith => _$ConceptTopicSummaryCopyWithImpl<ConceptTopicSummary>(this as ConceptTopicSummary, _$identity);

  /// Serializes this ConceptTopicSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptTopicSummary&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.orderIndex, orderIndex) || other.orderIndex == orderIndex)&&(identical(other.conceptCount, conceptCount) || other.conceptCount == conceptCount)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,orderIndex,conceptCount,completedCount,isLocked);

@override
String toString() {
  return 'ConceptTopicSummary(topicUuid: $topicUuid, displayName: $displayName, orderIndex: $orderIndex, conceptCount: $conceptCount, completedCount: $completedCount, isLocked: $isLocked)';
}


}

/// @nodoc
abstract mixin class $ConceptTopicSummaryCopyWith<$Res>  {
  factory $ConceptTopicSummaryCopyWith(ConceptTopicSummary value, $Res Function(ConceptTopicSummary) _then) = _$ConceptTopicSummaryCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String displayName, int orderIndex, int conceptCount, int completedCount, bool isLocked
});




}
/// @nodoc
class _$ConceptTopicSummaryCopyWithImpl<$Res>
    implements $ConceptTopicSummaryCopyWith<$Res> {
  _$ConceptTopicSummaryCopyWithImpl(this._self, this._then);

  final ConceptTopicSummary _self;
  final $Res Function(ConceptTopicSummary) _then;

/// Create a copy of ConceptTopicSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? displayName = null,Object? orderIndex = null,Object? conceptCount = null,Object? completedCount = null,Object? isLocked = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,orderIndex: null == orderIndex ? _self.orderIndex : orderIndex // ignore: cast_nullable_to_non_nullable
as int,conceptCount: null == conceptCount ? _self.conceptCount : conceptCount // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptTopicSummary].
extension ConceptTopicSummaryPatterns on ConceptTopicSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptTopicSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptTopicSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptTopicSummary value)  $default,){
final _that = this;
switch (_that) {
case _ConceptTopicSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptTopicSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptTopicSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  int orderIndex,  int conceptCount,  int completedCount,  bool isLocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptTopicSummary() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.orderIndex,_that.conceptCount,_that.completedCount,_that.isLocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  int orderIndex,  int conceptCount,  int completedCount,  bool isLocked)  $default,) {final _that = this;
switch (_that) {
case _ConceptTopicSummary():
return $default(_that.topicUuid,_that.displayName,_that.orderIndex,_that.conceptCount,_that.completedCount,_that.isLocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String displayName,  int orderIndex,  int conceptCount,  int completedCount,  bool isLocked)?  $default,) {final _that = this;
switch (_that) {
case _ConceptTopicSummary() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.orderIndex,_that.conceptCount,_that.completedCount,_that.isLocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptTopicSummary implements ConceptTopicSummary {
  const _ConceptTopicSummary({required this.topicUuid, required this.displayName, this.orderIndex = 0, this.conceptCount = 0, this.completedCount = 0, this.isLocked = false});
  factory _ConceptTopicSummary.fromJson(Map<String, dynamic> json) => _$ConceptTopicSummaryFromJson(json);

@override final  String topicUuid;
@override final  String displayName;
@override@JsonKey() final  int orderIndex;
@override@JsonKey() final  int conceptCount;
@override@JsonKey() final  int completedCount;
@override@JsonKey() final  bool isLocked;

/// Create a copy of ConceptTopicSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptTopicSummaryCopyWith<_ConceptTopicSummary> get copyWith => __$ConceptTopicSummaryCopyWithImpl<_ConceptTopicSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptTopicSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptTopicSummary&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.orderIndex, orderIndex) || other.orderIndex == orderIndex)&&(identical(other.conceptCount, conceptCount) || other.conceptCount == conceptCount)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,orderIndex,conceptCount,completedCount,isLocked);

@override
String toString() {
  return 'ConceptTopicSummary(topicUuid: $topicUuid, displayName: $displayName, orderIndex: $orderIndex, conceptCount: $conceptCount, completedCount: $completedCount, isLocked: $isLocked)';
}


}

/// @nodoc
abstract mixin class _$ConceptTopicSummaryCopyWith<$Res> implements $ConceptTopicSummaryCopyWith<$Res> {
  factory _$ConceptTopicSummaryCopyWith(_ConceptTopicSummary value, $Res Function(_ConceptTopicSummary) _then) = __$ConceptTopicSummaryCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String displayName, int orderIndex, int conceptCount, int completedCount, bool isLocked
});




}
/// @nodoc
class __$ConceptTopicSummaryCopyWithImpl<$Res>
    implements _$ConceptTopicSummaryCopyWith<$Res> {
  __$ConceptTopicSummaryCopyWithImpl(this._self, this._then);

  final _ConceptTopicSummary _self;
  final $Res Function(_ConceptTopicSummary) _then;

/// Create a copy of ConceptTopicSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? displayName = null,Object? orderIndex = null,Object? conceptCount = null,Object? completedCount = null,Object? isLocked = null,}) {
  return _then(_ConceptTopicSummary(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,orderIndex: null == orderIndex ? _self.orderIndex : orderIndex // ignore: cast_nullable_to_non_nullable
as int,conceptCount: null == conceptCount ? _self.conceptCount : conceptCount // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ConceptListResponse {

 String get topicUuid; String get displayName; bool get isLocked; List<ConceptSummary> get concepts;
/// Create a copy of ConceptListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptListResponseCopyWith<ConceptListResponse> get copyWith => _$ConceptListResponseCopyWithImpl<ConceptListResponse>(this as ConceptListResponse, _$identity);

  /// Serializes this ConceptListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptListResponse&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&const DeepCollectionEquality().equals(other.concepts, concepts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,isLocked,const DeepCollectionEquality().hash(concepts));

@override
String toString() {
  return 'ConceptListResponse(topicUuid: $topicUuid, displayName: $displayName, isLocked: $isLocked, concepts: $concepts)';
}


}

/// @nodoc
abstract mixin class $ConceptListResponseCopyWith<$Res>  {
  factory $ConceptListResponseCopyWith(ConceptListResponse value, $Res Function(ConceptListResponse) _then) = _$ConceptListResponseCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String displayName, bool isLocked, List<ConceptSummary> concepts
});




}
/// @nodoc
class _$ConceptListResponseCopyWithImpl<$Res>
    implements $ConceptListResponseCopyWith<$Res> {
  _$ConceptListResponseCopyWithImpl(this._self, this._then);

  final ConceptListResponse _self;
  final $Res Function(ConceptListResponse) _then;

/// Create a copy of ConceptListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? displayName = null,Object? isLocked = null,Object? concepts = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,concepts: null == concepts ? _self.concepts : concepts // ignore: cast_nullable_to_non_nullable
as List<ConceptSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptListResponse].
extension ConceptListResponsePatterns on ConceptListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  bool isLocked,  List<ConceptSummary> concepts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptListResponse() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.isLocked,_that.concepts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String displayName,  bool isLocked,  List<ConceptSummary> concepts)  $default,) {final _that = this;
switch (_that) {
case _ConceptListResponse():
return $default(_that.topicUuid,_that.displayName,_that.isLocked,_that.concepts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String displayName,  bool isLocked,  List<ConceptSummary> concepts)?  $default,) {final _that = this;
switch (_that) {
case _ConceptListResponse() when $default != null:
return $default(_that.topicUuid,_that.displayName,_that.isLocked,_that.concepts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptListResponse implements ConceptListResponse {
  const _ConceptListResponse({required this.topicUuid, required this.displayName, this.isLocked = false, final  List<ConceptSummary> concepts = const []}): _concepts = concepts;
  factory _ConceptListResponse.fromJson(Map<String, dynamic> json) => _$ConceptListResponseFromJson(json);

@override final  String topicUuid;
@override final  String displayName;
@override@JsonKey() final  bool isLocked;
 final  List<ConceptSummary> _concepts;
@override@JsonKey() List<ConceptSummary> get concepts {
  if (_concepts is EqualUnmodifiableListView) return _concepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_concepts);
}


/// Create a copy of ConceptListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptListResponseCopyWith<_ConceptListResponse> get copyWith => __$ConceptListResponseCopyWithImpl<_ConceptListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptListResponse&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&const DeepCollectionEquality().equals(other._concepts, _concepts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,displayName,isLocked,const DeepCollectionEquality().hash(_concepts));

@override
String toString() {
  return 'ConceptListResponse(topicUuid: $topicUuid, displayName: $displayName, isLocked: $isLocked, concepts: $concepts)';
}


}

/// @nodoc
abstract mixin class _$ConceptListResponseCopyWith<$Res> implements $ConceptListResponseCopyWith<$Res> {
  factory _$ConceptListResponseCopyWith(_ConceptListResponse value, $Res Function(_ConceptListResponse) _then) = __$ConceptListResponseCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String displayName, bool isLocked, List<ConceptSummary> concepts
});




}
/// @nodoc
class __$ConceptListResponseCopyWithImpl<$Res>
    implements _$ConceptListResponseCopyWith<$Res> {
  __$ConceptListResponseCopyWithImpl(this._self, this._then);

  final _ConceptListResponse _self;
  final $Res Function(_ConceptListResponse) _then;

/// Create a copy of ConceptListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? displayName = null,Object? isLocked = null,Object? concepts = null,}) {
  return _then(_ConceptListResponse(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,concepts: null == concepts ? _self._concepts : concepts // ignore: cast_nullable_to_non_nullable
as List<ConceptSummary>,
  ));
}


}


/// @nodoc
mixin _$ConceptSummary {

 String get conceptUuid; String get title; String? get summary;@JsonKey(unknownEnumValue: ConceptStatus.notStarted) ConceptStatus get status; int get checkCorrectCount; int get checkQuestionCount;
/// Create a copy of ConceptSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptSummaryCopyWith<ConceptSummary> get copyWith => _$ConceptSummaryCopyWithImpl<ConceptSummary>(this as ConceptSummary, _$identity);

  /// Serializes this ConceptSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptSummary&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.status, status) || other.status == status)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&(identical(other.checkQuestionCount, checkQuestionCount) || other.checkQuestionCount == checkQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conceptUuid,title,summary,status,checkCorrectCount,checkQuestionCount);

@override
String toString() {
  return 'ConceptSummary(conceptUuid: $conceptUuid, title: $title, summary: $summary, status: $status, checkCorrectCount: $checkCorrectCount, checkQuestionCount: $checkQuestionCount)';
}


}

/// @nodoc
abstract mixin class $ConceptSummaryCopyWith<$Res>  {
  factory $ConceptSummaryCopyWith(ConceptSummary value, $Res Function(ConceptSummary) _then) = _$ConceptSummaryCopyWithImpl;
@useResult
$Res call({
 String conceptUuid, String title, String? summary,@JsonKey(unknownEnumValue: ConceptStatus.notStarted) ConceptStatus status, int checkCorrectCount, int checkQuestionCount
});




}
/// @nodoc
class _$ConceptSummaryCopyWithImpl<$Res>
    implements $ConceptSummaryCopyWith<$Res> {
  _$ConceptSummaryCopyWithImpl(this._self, this._then);

  final ConceptSummary _self;
  final $Res Function(ConceptSummary) _then;

/// Create a copy of ConceptSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conceptUuid = null,Object? title = null,Object? summary = freezed,Object? status = null,Object? checkCorrectCount = null,Object? checkQuestionCount = null,}) {
  return _then(_self.copyWith(
conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ConceptStatus,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,checkQuestionCount: null == checkQuestionCount ? _self.checkQuestionCount : checkQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptSummary].
extension ConceptSummaryPatterns on ConceptSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptSummary value)  $default,){
final _that = this;
switch (_that) {
case _ConceptSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String conceptUuid,  String title,  String? summary, @JsonKey(unknownEnumValue: ConceptStatus.notStarted)  ConceptStatus status,  int checkCorrectCount,  int checkQuestionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptSummary() when $default != null:
return $default(_that.conceptUuid,_that.title,_that.summary,_that.status,_that.checkCorrectCount,_that.checkQuestionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String conceptUuid,  String title,  String? summary, @JsonKey(unknownEnumValue: ConceptStatus.notStarted)  ConceptStatus status,  int checkCorrectCount,  int checkQuestionCount)  $default,) {final _that = this;
switch (_that) {
case _ConceptSummary():
return $default(_that.conceptUuid,_that.title,_that.summary,_that.status,_that.checkCorrectCount,_that.checkQuestionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String conceptUuid,  String title,  String? summary, @JsonKey(unknownEnumValue: ConceptStatus.notStarted)  ConceptStatus status,  int checkCorrectCount,  int checkQuestionCount)?  $default,) {final _that = this;
switch (_that) {
case _ConceptSummary() when $default != null:
return $default(_that.conceptUuid,_that.title,_that.summary,_that.status,_that.checkCorrectCount,_that.checkQuestionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptSummary implements ConceptSummary {
  const _ConceptSummary({required this.conceptUuid, required this.title, this.summary, @JsonKey(unknownEnumValue: ConceptStatus.notStarted) this.status = ConceptStatus.notStarted, this.checkCorrectCount = 0, this.checkQuestionCount = 0});
  factory _ConceptSummary.fromJson(Map<String, dynamic> json) => _$ConceptSummaryFromJson(json);

@override final  String conceptUuid;
@override final  String title;
@override final  String? summary;
@override@JsonKey(unknownEnumValue: ConceptStatus.notStarted) final  ConceptStatus status;
@override@JsonKey() final  int checkCorrectCount;
@override@JsonKey() final  int checkQuestionCount;

/// Create a copy of ConceptSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptSummaryCopyWith<_ConceptSummary> get copyWith => __$ConceptSummaryCopyWithImpl<_ConceptSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptSummary&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.status, status) || other.status == status)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&(identical(other.checkQuestionCount, checkQuestionCount) || other.checkQuestionCount == checkQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conceptUuid,title,summary,status,checkCorrectCount,checkQuestionCount);

@override
String toString() {
  return 'ConceptSummary(conceptUuid: $conceptUuid, title: $title, summary: $summary, status: $status, checkCorrectCount: $checkCorrectCount, checkQuestionCount: $checkQuestionCount)';
}


}

/// @nodoc
abstract mixin class _$ConceptSummaryCopyWith<$Res> implements $ConceptSummaryCopyWith<$Res> {
  factory _$ConceptSummaryCopyWith(_ConceptSummary value, $Res Function(_ConceptSummary) _then) = __$ConceptSummaryCopyWithImpl;
@override @useResult
$Res call({
 String conceptUuid, String title, String? summary,@JsonKey(unknownEnumValue: ConceptStatus.notStarted) ConceptStatus status, int checkCorrectCount, int checkQuestionCount
});




}
/// @nodoc
class __$ConceptSummaryCopyWithImpl<$Res>
    implements _$ConceptSummaryCopyWith<$Res> {
  __$ConceptSummaryCopyWithImpl(this._self, this._then);

  final _ConceptSummary _self;
  final $Res Function(_ConceptSummary) _then;

/// Create a copy of ConceptSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conceptUuid = null,Object? title = null,Object? summary = freezed,Object? status = null,Object? checkCorrectCount = null,Object? checkQuestionCount = null,}) {
  return _then(_ConceptSummary(
conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ConceptStatus,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,checkQuestionCount: null == checkQuestionCount ? _self.checkQuestionCount : checkQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ConceptDetailResponse {

 String get conceptUuid; String get topicUuid; String get title; String? get summary; String? get coreMd; List<ConceptDetailSection> get detailSections; String? get previousConceptUuid; String? get nextConceptUuid;@JsonKey(unknownEnumValue: ConceptStudyMode.read) ConceptStudyMode get lastMode;@JsonKey(unknownEnumValue: ConceptReadingDepth.core) ConceptReadingDepth get lastDepth; bool get isRead; int get checkCorrectCount; List<String> get relatedQuestionUuids;
/// Create a copy of ConceptDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptDetailResponseCopyWith<ConceptDetailResponse> get copyWith => _$ConceptDetailResponseCopyWithImpl<ConceptDetailResponse>(this as ConceptDetailResponse, _$identity);

  /// Serializes this ConceptDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptDetailResponse&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.coreMd, coreMd) || other.coreMd == coreMd)&&const DeepCollectionEquality().equals(other.detailSections, detailSections)&&(identical(other.previousConceptUuid, previousConceptUuid) || other.previousConceptUuid == previousConceptUuid)&&(identical(other.nextConceptUuid, nextConceptUuid) || other.nextConceptUuid == nextConceptUuid)&&(identical(other.lastMode, lastMode) || other.lastMode == lastMode)&&(identical(other.lastDepth, lastDepth) || other.lastDepth == lastDepth)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&const DeepCollectionEquality().equals(other.relatedQuestionUuids, relatedQuestionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conceptUuid,topicUuid,title,summary,coreMd,const DeepCollectionEquality().hash(detailSections),previousConceptUuid,nextConceptUuid,lastMode,lastDepth,isRead,checkCorrectCount,const DeepCollectionEquality().hash(relatedQuestionUuids));

@override
String toString() {
  return 'ConceptDetailResponse(conceptUuid: $conceptUuid, topicUuid: $topicUuid, title: $title, summary: $summary, coreMd: $coreMd, detailSections: $detailSections, previousConceptUuid: $previousConceptUuid, nextConceptUuid: $nextConceptUuid, lastMode: $lastMode, lastDepth: $lastDepth, isRead: $isRead, checkCorrectCount: $checkCorrectCount, relatedQuestionUuids: $relatedQuestionUuids)';
}


}

/// @nodoc
abstract mixin class $ConceptDetailResponseCopyWith<$Res>  {
  factory $ConceptDetailResponseCopyWith(ConceptDetailResponse value, $Res Function(ConceptDetailResponse) _then) = _$ConceptDetailResponseCopyWithImpl;
@useResult
$Res call({
 String conceptUuid, String topicUuid, String title, String? summary, String? coreMd, List<ConceptDetailSection> detailSections, String? previousConceptUuid, String? nextConceptUuid,@JsonKey(unknownEnumValue: ConceptStudyMode.read) ConceptStudyMode lastMode,@JsonKey(unknownEnumValue: ConceptReadingDepth.core) ConceptReadingDepth lastDepth, bool isRead, int checkCorrectCount, List<String> relatedQuestionUuids
});




}
/// @nodoc
class _$ConceptDetailResponseCopyWithImpl<$Res>
    implements $ConceptDetailResponseCopyWith<$Res> {
  _$ConceptDetailResponseCopyWithImpl(this._self, this._then);

  final ConceptDetailResponse _self;
  final $Res Function(ConceptDetailResponse) _then;

/// Create a copy of ConceptDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conceptUuid = null,Object? topicUuid = null,Object? title = null,Object? summary = freezed,Object? coreMd = freezed,Object? detailSections = null,Object? previousConceptUuid = freezed,Object? nextConceptUuid = freezed,Object? lastMode = null,Object? lastDepth = null,Object? isRead = null,Object? checkCorrectCount = null,Object? relatedQuestionUuids = null,}) {
  return _then(_self.copyWith(
conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,coreMd: freezed == coreMd ? _self.coreMd : coreMd // ignore: cast_nullable_to_non_nullable
as String?,detailSections: null == detailSections ? _self.detailSections : detailSections // ignore: cast_nullable_to_non_nullable
as List<ConceptDetailSection>,previousConceptUuid: freezed == previousConceptUuid ? _self.previousConceptUuid : previousConceptUuid // ignore: cast_nullable_to_non_nullable
as String?,nextConceptUuid: freezed == nextConceptUuid ? _self.nextConceptUuid : nextConceptUuid // ignore: cast_nullable_to_non_nullable
as String?,lastMode: null == lastMode ? _self.lastMode : lastMode // ignore: cast_nullable_to_non_nullable
as ConceptStudyMode,lastDepth: null == lastDepth ? _self.lastDepth : lastDepth // ignore: cast_nullable_to_non_nullable
as ConceptReadingDepth,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,relatedQuestionUuids: null == relatedQuestionUuids ? _self.relatedQuestionUuids : relatedQuestionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptDetailResponse].
extension ConceptDetailResponsePatterns on ConceptDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String conceptUuid,  String topicUuid,  String title,  String? summary,  String? coreMd,  List<ConceptDetailSection> detailSections,  String? previousConceptUuid,  String? nextConceptUuid, @JsonKey(unknownEnumValue: ConceptStudyMode.read)  ConceptStudyMode lastMode, @JsonKey(unknownEnumValue: ConceptReadingDepth.core)  ConceptReadingDepth lastDepth,  bool isRead,  int checkCorrectCount,  List<String> relatedQuestionUuids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptDetailResponse() when $default != null:
return $default(_that.conceptUuid,_that.topicUuid,_that.title,_that.summary,_that.coreMd,_that.detailSections,_that.previousConceptUuid,_that.nextConceptUuid,_that.lastMode,_that.lastDepth,_that.isRead,_that.checkCorrectCount,_that.relatedQuestionUuids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String conceptUuid,  String topicUuid,  String title,  String? summary,  String? coreMd,  List<ConceptDetailSection> detailSections,  String? previousConceptUuid,  String? nextConceptUuid, @JsonKey(unknownEnumValue: ConceptStudyMode.read)  ConceptStudyMode lastMode, @JsonKey(unknownEnumValue: ConceptReadingDepth.core)  ConceptReadingDepth lastDepth,  bool isRead,  int checkCorrectCount,  List<String> relatedQuestionUuids)  $default,) {final _that = this;
switch (_that) {
case _ConceptDetailResponse():
return $default(_that.conceptUuid,_that.topicUuid,_that.title,_that.summary,_that.coreMd,_that.detailSections,_that.previousConceptUuid,_that.nextConceptUuid,_that.lastMode,_that.lastDepth,_that.isRead,_that.checkCorrectCount,_that.relatedQuestionUuids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String conceptUuid,  String topicUuid,  String title,  String? summary,  String? coreMd,  List<ConceptDetailSection> detailSections,  String? previousConceptUuid,  String? nextConceptUuid, @JsonKey(unknownEnumValue: ConceptStudyMode.read)  ConceptStudyMode lastMode, @JsonKey(unknownEnumValue: ConceptReadingDepth.core)  ConceptReadingDepth lastDepth,  bool isRead,  int checkCorrectCount,  List<String> relatedQuestionUuids)?  $default,) {final _that = this;
switch (_that) {
case _ConceptDetailResponse() when $default != null:
return $default(_that.conceptUuid,_that.topicUuid,_that.title,_that.summary,_that.coreMd,_that.detailSections,_that.previousConceptUuid,_that.nextConceptUuid,_that.lastMode,_that.lastDepth,_that.isRead,_that.checkCorrectCount,_that.relatedQuestionUuids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptDetailResponse implements ConceptDetailResponse {
  const _ConceptDetailResponse({required this.conceptUuid, required this.topicUuid, required this.title, this.summary, this.coreMd, final  List<ConceptDetailSection> detailSections = const [], this.previousConceptUuid, this.nextConceptUuid, @JsonKey(unknownEnumValue: ConceptStudyMode.read) this.lastMode = ConceptStudyMode.read, @JsonKey(unknownEnumValue: ConceptReadingDepth.core) this.lastDepth = ConceptReadingDepth.core, this.isRead = false, this.checkCorrectCount = 0, final  List<String> relatedQuestionUuids = const []}): _detailSections = detailSections,_relatedQuestionUuids = relatedQuestionUuids;
  factory _ConceptDetailResponse.fromJson(Map<String, dynamic> json) => _$ConceptDetailResponseFromJson(json);

@override final  String conceptUuid;
@override final  String topicUuid;
@override final  String title;
@override final  String? summary;
@override final  String? coreMd;
 final  List<ConceptDetailSection> _detailSections;
@override@JsonKey() List<ConceptDetailSection> get detailSections {
  if (_detailSections is EqualUnmodifiableListView) return _detailSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_detailSections);
}

@override final  String? previousConceptUuid;
@override final  String? nextConceptUuid;
@override@JsonKey(unknownEnumValue: ConceptStudyMode.read) final  ConceptStudyMode lastMode;
@override@JsonKey(unknownEnumValue: ConceptReadingDepth.core) final  ConceptReadingDepth lastDepth;
@override@JsonKey() final  bool isRead;
@override@JsonKey() final  int checkCorrectCount;
 final  List<String> _relatedQuestionUuids;
@override@JsonKey() List<String> get relatedQuestionUuids {
  if (_relatedQuestionUuids is EqualUnmodifiableListView) return _relatedQuestionUuids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relatedQuestionUuids);
}


/// Create a copy of ConceptDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptDetailResponseCopyWith<_ConceptDetailResponse> get copyWith => __$ConceptDetailResponseCopyWithImpl<_ConceptDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptDetailResponse&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.coreMd, coreMd) || other.coreMd == coreMd)&&const DeepCollectionEquality().equals(other._detailSections, _detailSections)&&(identical(other.previousConceptUuid, previousConceptUuid) || other.previousConceptUuid == previousConceptUuid)&&(identical(other.nextConceptUuid, nextConceptUuid) || other.nextConceptUuid == nextConceptUuid)&&(identical(other.lastMode, lastMode) || other.lastMode == lastMode)&&(identical(other.lastDepth, lastDepth) || other.lastDepth == lastDepth)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&const DeepCollectionEquality().equals(other._relatedQuestionUuids, _relatedQuestionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,conceptUuid,topicUuid,title,summary,coreMd,const DeepCollectionEquality().hash(_detailSections),previousConceptUuid,nextConceptUuid,lastMode,lastDepth,isRead,checkCorrectCount,const DeepCollectionEquality().hash(_relatedQuestionUuids));

@override
String toString() {
  return 'ConceptDetailResponse(conceptUuid: $conceptUuid, topicUuid: $topicUuid, title: $title, summary: $summary, coreMd: $coreMd, detailSections: $detailSections, previousConceptUuid: $previousConceptUuid, nextConceptUuid: $nextConceptUuid, lastMode: $lastMode, lastDepth: $lastDepth, isRead: $isRead, checkCorrectCount: $checkCorrectCount, relatedQuestionUuids: $relatedQuestionUuids)';
}


}

/// @nodoc
abstract mixin class _$ConceptDetailResponseCopyWith<$Res> implements $ConceptDetailResponseCopyWith<$Res> {
  factory _$ConceptDetailResponseCopyWith(_ConceptDetailResponse value, $Res Function(_ConceptDetailResponse) _then) = __$ConceptDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 String conceptUuid, String topicUuid, String title, String? summary, String? coreMd, List<ConceptDetailSection> detailSections, String? previousConceptUuid, String? nextConceptUuid,@JsonKey(unknownEnumValue: ConceptStudyMode.read) ConceptStudyMode lastMode,@JsonKey(unknownEnumValue: ConceptReadingDepth.core) ConceptReadingDepth lastDepth, bool isRead, int checkCorrectCount, List<String> relatedQuestionUuids
});




}
/// @nodoc
class __$ConceptDetailResponseCopyWithImpl<$Res>
    implements _$ConceptDetailResponseCopyWith<$Res> {
  __$ConceptDetailResponseCopyWithImpl(this._self, this._then);

  final _ConceptDetailResponse _self;
  final $Res Function(_ConceptDetailResponse) _then;

/// Create a copy of ConceptDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conceptUuid = null,Object? topicUuid = null,Object? title = null,Object? summary = freezed,Object? coreMd = freezed,Object? detailSections = null,Object? previousConceptUuid = freezed,Object? nextConceptUuid = freezed,Object? lastMode = null,Object? lastDepth = null,Object? isRead = null,Object? checkCorrectCount = null,Object? relatedQuestionUuids = null,}) {
  return _then(_ConceptDetailResponse(
conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,coreMd: freezed == coreMd ? _self.coreMd : coreMd // ignore: cast_nullable_to_non_nullable
as String?,detailSections: null == detailSections ? _self._detailSections : detailSections // ignore: cast_nullable_to_non_nullable
as List<ConceptDetailSection>,previousConceptUuid: freezed == previousConceptUuid ? _self.previousConceptUuid : previousConceptUuid // ignore: cast_nullable_to_non_nullable
as String?,nextConceptUuid: freezed == nextConceptUuid ? _self.nextConceptUuid : nextConceptUuid // ignore: cast_nullable_to_non_nullable
as String?,lastMode: null == lastMode ? _self.lastMode : lastMode // ignore: cast_nullable_to_non_nullable
as ConceptStudyMode,lastDepth: null == lastDepth ? _self.lastDepth : lastDepth // ignore: cast_nullable_to_non_nullable
as ConceptReadingDepth,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,relatedQuestionUuids: null == relatedQuestionUuids ? _self._relatedQuestionUuids : relatedQuestionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ConceptDetailSection {

 String get anchor; String get title; String get bodyMd;
/// Create a copy of ConceptDetailSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptDetailSectionCopyWith<ConceptDetailSection> get copyWith => _$ConceptDetailSectionCopyWithImpl<ConceptDetailSection>(this as ConceptDetailSection, _$identity);

  /// Serializes this ConceptDetailSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptDetailSection&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.title, title) || other.title == title)&&(identical(other.bodyMd, bodyMd) || other.bodyMd == bodyMd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,anchor,title,bodyMd);

@override
String toString() {
  return 'ConceptDetailSection(anchor: $anchor, title: $title, bodyMd: $bodyMd)';
}


}

/// @nodoc
abstract mixin class $ConceptDetailSectionCopyWith<$Res>  {
  factory $ConceptDetailSectionCopyWith(ConceptDetailSection value, $Res Function(ConceptDetailSection) _then) = _$ConceptDetailSectionCopyWithImpl;
@useResult
$Res call({
 String anchor, String title, String bodyMd
});




}
/// @nodoc
class _$ConceptDetailSectionCopyWithImpl<$Res>
    implements $ConceptDetailSectionCopyWith<$Res> {
  _$ConceptDetailSectionCopyWithImpl(this._self, this._then);

  final ConceptDetailSection _self;
  final $Res Function(ConceptDetailSection) _then;

/// Create a copy of ConceptDetailSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? anchor = null,Object? title = null,Object? bodyMd = null,}) {
  return _then(_self.copyWith(
anchor: null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,bodyMd: null == bodyMd ? _self.bodyMd : bodyMd // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptDetailSection].
extension ConceptDetailSectionPatterns on ConceptDetailSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptDetailSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptDetailSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptDetailSection value)  $default,){
final _that = this;
switch (_that) {
case _ConceptDetailSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptDetailSection value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptDetailSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String anchor,  String title,  String bodyMd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptDetailSection() when $default != null:
return $default(_that.anchor,_that.title,_that.bodyMd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String anchor,  String title,  String bodyMd)  $default,) {final _that = this;
switch (_that) {
case _ConceptDetailSection():
return $default(_that.anchor,_that.title,_that.bodyMd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String anchor,  String title,  String bodyMd)?  $default,) {final _that = this;
switch (_that) {
case _ConceptDetailSection() when $default != null:
return $default(_that.anchor,_that.title,_that.bodyMd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptDetailSection implements ConceptDetailSection {
  const _ConceptDetailSection({required this.anchor, required this.title, this.bodyMd = ''});
  factory _ConceptDetailSection.fromJson(Map<String, dynamic> json) => _$ConceptDetailSectionFromJson(json);

@override final  String anchor;
@override final  String title;
@override@JsonKey() final  String bodyMd;

/// Create a copy of ConceptDetailSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptDetailSectionCopyWith<_ConceptDetailSection> get copyWith => __$ConceptDetailSectionCopyWithImpl<_ConceptDetailSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptDetailSectionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptDetailSection&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.title, title) || other.title == title)&&(identical(other.bodyMd, bodyMd) || other.bodyMd == bodyMd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,anchor,title,bodyMd);

@override
String toString() {
  return 'ConceptDetailSection(anchor: $anchor, title: $title, bodyMd: $bodyMd)';
}


}

/// @nodoc
abstract mixin class _$ConceptDetailSectionCopyWith<$Res> implements $ConceptDetailSectionCopyWith<$Res> {
  factory _$ConceptDetailSectionCopyWith(_ConceptDetailSection value, $Res Function(_ConceptDetailSection) _then) = __$ConceptDetailSectionCopyWithImpl;
@override @useResult
$Res call({
 String anchor, String title, String bodyMd
});




}
/// @nodoc
class __$ConceptDetailSectionCopyWithImpl<$Res>
    implements _$ConceptDetailSectionCopyWith<$Res> {
  __$ConceptDetailSectionCopyWithImpl(this._self, this._then);

  final _ConceptDetailSection _self;
  final $Res Function(_ConceptDetailSection) _then;

/// Create a copy of ConceptDetailSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? anchor = null,Object? title = null,Object? bodyMd = null,}) {
  return _then(_ConceptDetailSection(
anchor: null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,bodyMd: null == bodyMd ? _self.bodyMd : bodyMd // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ConceptCheckQuestionResponse {

 String get questionUuid; int get sortOrder; String get stem; String? get stemSql; List<ConceptCheckChoiceResponse> get choices;
/// Create a copy of ConceptCheckQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptCheckQuestionResponseCopyWith<ConceptCheckQuestionResponse> get copyWith => _$ConceptCheckQuestionResponseCopyWithImpl<ConceptCheckQuestionResponse>(this as ConceptCheckQuestionResponse, _$identity);

  /// Serializes this ConceptCheckQuestionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptCheckQuestionResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.stemSql, stemSql) || other.stemSql == stemSql)&&const DeepCollectionEquality().equals(other.choices, choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,sortOrder,stem,stemSql,const DeepCollectionEquality().hash(choices));

@override
String toString() {
  return 'ConceptCheckQuestionResponse(questionUuid: $questionUuid, sortOrder: $sortOrder, stem: $stem, stemSql: $stemSql, choices: $choices)';
}


}

/// @nodoc
abstract mixin class $ConceptCheckQuestionResponseCopyWith<$Res>  {
  factory $ConceptCheckQuestionResponseCopyWith(ConceptCheckQuestionResponse value, $Res Function(ConceptCheckQuestionResponse) _then) = _$ConceptCheckQuestionResponseCopyWithImpl;
@useResult
$Res call({
 String questionUuid, int sortOrder, String stem, String? stemSql, List<ConceptCheckChoiceResponse> choices
});




}
/// @nodoc
class _$ConceptCheckQuestionResponseCopyWithImpl<$Res>
    implements $ConceptCheckQuestionResponseCopyWith<$Res> {
  _$ConceptCheckQuestionResponseCopyWithImpl(this._self, this._then);

  final ConceptCheckQuestionResponse _self;
  final $Res Function(ConceptCheckQuestionResponse) _then;

/// Create a copy of ConceptCheckQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? sortOrder = null,Object? stem = null,Object? stemSql = freezed,Object? choices = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,stemSql: freezed == stemSql ? _self.stemSql : stemSql // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<ConceptCheckChoiceResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptCheckQuestionResponse].
extension ConceptCheckQuestionResponsePatterns on ConceptCheckQuestionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptCheckQuestionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptCheckQuestionResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptCheckQuestionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  int sortOrder,  String stem,  String? stemSql,  List<ConceptCheckChoiceResponse> choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse() when $default != null:
return $default(_that.questionUuid,_that.sortOrder,_that.stem,_that.stemSql,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  int sortOrder,  String stem,  String? stemSql,  List<ConceptCheckChoiceResponse> choices)  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse():
return $default(_that.questionUuid,_that.sortOrder,_that.stem,_that.stemSql,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  int sortOrder,  String stem,  String? stemSql,  List<ConceptCheckChoiceResponse> choices)?  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckQuestionResponse() when $default != null:
return $default(_that.questionUuid,_that.sortOrder,_that.stem,_that.stemSql,_that.choices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptCheckQuestionResponse implements ConceptCheckQuestionResponse {
  const _ConceptCheckQuestionResponse({required this.questionUuid, this.sortOrder = 0, required this.stem, this.stemSql, final  List<ConceptCheckChoiceResponse> choices = const []}): _choices = choices;
  factory _ConceptCheckQuestionResponse.fromJson(Map<String, dynamic> json) => _$ConceptCheckQuestionResponseFromJson(json);

@override final  String questionUuid;
@override@JsonKey() final  int sortOrder;
@override final  String stem;
@override final  String? stemSql;
 final  List<ConceptCheckChoiceResponse> _choices;
@override@JsonKey() List<ConceptCheckChoiceResponse> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}


/// Create a copy of ConceptCheckQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptCheckQuestionResponseCopyWith<_ConceptCheckQuestionResponse> get copyWith => __$ConceptCheckQuestionResponseCopyWithImpl<_ConceptCheckQuestionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptCheckQuestionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptCheckQuestionResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.stemSql, stemSql) || other.stemSql == stemSql)&&const DeepCollectionEquality().equals(other._choices, _choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,sortOrder,stem,stemSql,const DeepCollectionEquality().hash(_choices));

@override
String toString() {
  return 'ConceptCheckQuestionResponse(questionUuid: $questionUuid, sortOrder: $sortOrder, stem: $stem, stemSql: $stemSql, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$ConceptCheckQuestionResponseCopyWith<$Res> implements $ConceptCheckQuestionResponseCopyWith<$Res> {
  factory _$ConceptCheckQuestionResponseCopyWith(_ConceptCheckQuestionResponse value, $Res Function(_ConceptCheckQuestionResponse) _then) = __$ConceptCheckQuestionResponseCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, int sortOrder, String stem, String? stemSql, List<ConceptCheckChoiceResponse> choices
});




}
/// @nodoc
class __$ConceptCheckQuestionResponseCopyWithImpl<$Res>
    implements _$ConceptCheckQuestionResponseCopyWith<$Res> {
  __$ConceptCheckQuestionResponseCopyWithImpl(this._self, this._then);

  final _ConceptCheckQuestionResponse _self;
  final $Res Function(_ConceptCheckQuestionResponse) _then;

/// Create a copy of ConceptCheckQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? sortOrder = null,Object? stem = null,Object? stemSql = freezed,Object? choices = null,}) {
  return _then(_ConceptCheckQuestionResponse(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,stemSql: freezed == stemSql ? _self.stemSql : stemSql // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<ConceptCheckChoiceResponse>,
  ));
}


}


/// @nodoc
mixin _$ConceptCheckChoiceResponse {

 String get choiceKey; String get body;
/// Create a copy of ConceptCheckChoiceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptCheckChoiceResponseCopyWith<ConceptCheckChoiceResponse> get copyWith => _$ConceptCheckChoiceResponseCopyWithImpl<ConceptCheckChoiceResponse>(this as ConceptCheckChoiceResponse, _$identity);

  /// Serializes this ConceptCheckChoiceResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptCheckChoiceResponse&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey,body);

@override
String toString() {
  return 'ConceptCheckChoiceResponse(choiceKey: $choiceKey, body: $body)';
}


}

/// @nodoc
abstract mixin class $ConceptCheckChoiceResponseCopyWith<$Res>  {
  factory $ConceptCheckChoiceResponseCopyWith(ConceptCheckChoiceResponse value, $Res Function(ConceptCheckChoiceResponse) _then) = _$ConceptCheckChoiceResponseCopyWithImpl;
@useResult
$Res call({
 String choiceKey, String body
});




}
/// @nodoc
class _$ConceptCheckChoiceResponseCopyWithImpl<$Res>
    implements $ConceptCheckChoiceResponseCopyWith<$Res> {
  _$ConceptCheckChoiceResponseCopyWithImpl(this._self, this._then);

  final ConceptCheckChoiceResponse _self;
  final $Res Function(ConceptCheckChoiceResponse) _then;

/// Create a copy of ConceptCheckChoiceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceKey = null,Object? body = null,}) {
  return _then(_self.copyWith(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptCheckChoiceResponse].
extension ConceptCheckChoiceResponsePatterns on ConceptCheckChoiceResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptCheckChoiceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptCheckChoiceResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptCheckChoiceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String choiceKey,  String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse() when $default != null:
return $default(_that.choiceKey,_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String choiceKey,  String body)  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse():
return $default(_that.choiceKey,_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String choiceKey,  String body)?  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckChoiceResponse() when $default != null:
return $default(_that.choiceKey,_that.body);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptCheckChoiceResponse implements ConceptCheckChoiceResponse {
  const _ConceptCheckChoiceResponse({required this.choiceKey, required this.body});
  factory _ConceptCheckChoiceResponse.fromJson(Map<String, dynamic> json) => _$ConceptCheckChoiceResponseFromJson(json);

@override final  String choiceKey;
@override final  String body;

/// Create a copy of ConceptCheckChoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptCheckChoiceResponseCopyWith<_ConceptCheckChoiceResponse> get copyWith => __$ConceptCheckChoiceResponseCopyWithImpl<_ConceptCheckChoiceResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptCheckChoiceResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptCheckChoiceResponse&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey)&&(identical(other.body, body) || other.body == body));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey,body);

@override
String toString() {
  return 'ConceptCheckChoiceResponse(choiceKey: $choiceKey, body: $body)';
}


}

/// @nodoc
abstract mixin class _$ConceptCheckChoiceResponseCopyWith<$Res> implements $ConceptCheckChoiceResponseCopyWith<$Res> {
  factory _$ConceptCheckChoiceResponseCopyWith(_ConceptCheckChoiceResponse value, $Res Function(_ConceptCheckChoiceResponse) _then) = __$ConceptCheckChoiceResponseCopyWithImpl;
@override @useResult
$Res call({
 String choiceKey, String body
});




}
/// @nodoc
class __$ConceptCheckChoiceResponseCopyWithImpl<$Res>
    implements _$ConceptCheckChoiceResponseCopyWith<$Res> {
  __$ConceptCheckChoiceResponseCopyWithImpl(this._self, this._then);

  final _ConceptCheckChoiceResponse _self;
  final $Res Function(_ConceptCheckChoiceResponse) _then;

/// Create a copy of ConceptCheckChoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceKey = null,Object? body = null,}) {
  return _then(_ConceptCheckChoiceResponse(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ConceptCheckAnswerRequest {

 String get choiceKey;
/// Create a copy of ConceptCheckAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptCheckAnswerRequestCopyWith<ConceptCheckAnswerRequest> get copyWith => _$ConceptCheckAnswerRequestCopyWithImpl<ConceptCheckAnswerRequest>(this as ConceptCheckAnswerRequest, _$identity);

  /// Serializes this ConceptCheckAnswerRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptCheckAnswerRequest&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey);

@override
String toString() {
  return 'ConceptCheckAnswerRequest(choiceKey: $choiceKey)';
}


}

/// @nodoc
abstract mixin class $ConceptCheckAnswerRequestCopyWith<$Res>  {
  factory $ConceptCheckAnswerRequestCopyWith(ConceptCheckAnswerRequest value, $Res Function(ConceptCheckAnswerRequest) _then) = _$ConceptCheckAnswerRequestCopyWithImpl;
@useResult
$Res call({
 String choiceKey
});




}
/// @nodoc
class _$ConceptCheckAnswerRequestCopyWithImpl<$Res>
    implements $ConceptCheckAnswerRequestCopyWith<$Res> {
  _$ConceptCheckAnswerRequestCopyWithImpl(this._self, this._then);

  final ConceptCheckAnswerRequest _self;
  final $Res Function(ConceptCheckAnswerRequest) _then;

/// Create a copy of ConceptCheckAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceKey = null,}) {
  return _then(_self.copyWith(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptCheckAnswerRequest].
extension ConceptCheckAnswerRequestPatterns on ConceptCheckAnswerRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptCheckAnswerRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptCheckAnswerRequest value)  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptCheckAnswerRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String choiceKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest() when $default != null:
return $default(_that.choiceKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String choiceKey)  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest():
return $default(_that.choiceKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String choiceKey)?  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerRequest() when $default != null:
return $default(_that.choiceKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptCheckAnswerRequest implements ConceptCheckAnswerRequest {
  const _ConceptCheckAnswerRequest({required this.choiceKey});
  factory _ConceptCheckAnswerRequest.fromJson(Map<String, dynamic> json) => _$ConceptCheckAnswerRequestFromJson(json);

@override final  String choiceKey;

/// Create a copy of ConceptCheckAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptCheckAnswerRequestCopyWith<_ConceptCheckAnswerRequest> get copyWith => __$ConceptCheckAnswerRequestCopyWithImpl<_ConceptCheckAnswerRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptCheckAnswerRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptCheckAnswerRequest&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey);

@override
String toString() {
  return 'ConceptCheckAnswerRequest(choiceKey: $choiceKey)';
}


}

/// @nodoc
abstract mixin class _$ConceptCheckAnswerRequestCopyWith<$Res> implements $ConceptCheckAnswerRequestCopyWith<$Res> {
  factory _$ConceptCheckAnswerRequestCopyWith(_ConceptCheckAnswerRequest value, $Res Function(_ConceptCheckAnswerRequest) _then) = __$ConceptCheckAnswerRequestCopyWithImpl;
@override @useResult
$Res call({
 String choiceKey
});




}
/// @nodoc
class __$ConceptCheckAnswerRequestCopyWithImpl<$Res>
    implements _$ConceptCheckAnswerRequestCopyWith<$Res> {
  __$ConceptCheckAnswerRequestCopyWithImpl(this._self, this._then);

  final _ConceptCheckAnswerRequest _self;
  final $Res Function(_ConceptCheckAnswerRequest) _then;

/// Create a copy of ConceptCheckAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceKey = null,}) {
  return _then(_ConceptCheckAnswerRequest(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ConceptCheckAnswerResponse {

 bool get isCorrect; String get correctKey; String get explanation; String get rereadAnchor; Map<String, String> get rationaleByChoiceKey; int get checkCorrectCount; int get checkSolvedCount;
/// Create a copy of ConceptCheckAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptCheckAnswerResponseCopyWith<ConceptCheckAnswerResponse> get copyWith => _$ConceptCheckAnswerResponseCopyWithImpl<ConceptCheckAnswerResponse>(this as ConceptCheckAnswerResponse, _$identity);

  /// Serializes this ConceptCheckAnswerResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptCheckAnswerResponse&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.correctKey, correctKey) || other.correctKey == correctKey)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.rereadAnchor, rereadAnchor) || other.rereadAnchor == rereadAnchor)&&const DeepCollectionEquality().equals(other.rationaleByChoiceKey, rationaleByChoiceKey)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&(identical(other.checkSolvedCount, checkSolvedCount) || other.checkSolvedCount == checkSolvedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isCorrect,correctKey,explanation,rereadAnchor,const DeepCollectionEquality().hash(rationaleByChoiceKey),checkCorrectCount,checkSolvedCount);

@override
String toString() {
  return 'ConceptCheckAnswerResponse(isCorrect: $isCorrect, correctKey: $correctKey, explanation: $explanation, rereadAnchor: $rereadAnchor, rationaleByChoiceKey: $rationaleByChoiceKey, checkCorrectCount: $checkCorrectCount, checkSolvedCount: $checkSolvedCount)';
}


}

/// @nodoc
abstract mixin class $ConceptCheckAnswerResponseCopyWith<$Res>  {
  factory $ConceptCheckAnswerResponseCopyWith(ConceptCheckAnswerResponse value, $Res Function(ConceptCheckAnswerResponse) _then) = _$ConceptCheckAnswerResponseCopyWithImpl;
@useResult
$Res call({
 bool isCorrect, String correctKey, String explanation, String rereadAnchor, Map<String, String> rationaleByChoiceKey, int checkCorrectCount, int checkSolvedCount
});




}
/// @nodoc
class _$ConceptCheckAnswerResponseCopyWithImpl<$Res>
    implements $ConceptCheckAnswerResponseCopyWith<$Res> {
  _$ConceptCheckAnswerResponseCopyWithImpl(this._self, this._then);

  final ConceptCheckAnswerResponse _self;
  final $Res Function(ConceptCheckAnswerResponse) _then;

/// Create a copy of ConceptCheckAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isCorrect = null,Object? correctKey = null,Object? explanation = null,Object? rereadAnchor = null,Object? rationaleByChoiceKey = null,Object? checkCorrectCount = null,Object? checkSolvedCount = null,}) {
  return _then(_self.copyWith(
isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,correctKey: null == correctKey ? _self.correctKey : correctKey // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,rereadAnchor: null == rereadAnchor ? _self.rereadAnchor : rereadAnchor // ignore: cast_nullable_to_non_nullable
as String,rationaleByChoiceKey: null == rationaleByChoiceKey ? _self.rationaleByChoiceKey : rationaleByChoiceKey // ignore: cast_nullable_to_non_nullable
as Map<String, String>,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,checkSolvedCount: null == checkSolvedCount ? _self.checkSolvedCount : checkSolvedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptCheckAnswerResponse].
extension ConceptCheckAnswerResponsePatterns on ConceptCheckAnswerResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptCheckAnswerResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptCheckAnswerResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptCheckAnswerResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isCorrect,  String correctKey,  String explanation,  String rereadAnchor,  Map<String, String> rationaleByChoiceKey,  int checkCorrectCount,  int checkSolvedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse() when $default != null:
return $default(_that.isCorrect,_that.correctKey,_that.explanation,_that.rereadAnchor,_that.rationaleByChoiceKey,_that.checkCorrectCount,_that.checkSolvedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isCorrect,  String correctKey,  String explanation,  String rereadAnchor,  Map<String, String> rationaleByChoiceKey,  int checkCorrectCount,  int checkSolvedCount)  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse():
return $default(_that.isCorrect,_that.correctKey,_that.explanation,_that.rereadAnchor,_that.rationaleByChoiceKey,_that.checkCorrectCount,_that.checkSolvedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isCorrect,  String correctKey,  String explanation,  String rereadAnchor,  Map<String, String> rationaleByChoiceKey,  int checkCorrectCount,  int checkSolvedCount)?  $default,) {final _that = this;
switch (_that) {
case _ConceptCheckAnswerResponse() when $default != null:
return $default(_that.isCorrect,_that.correctKey,_that.explanation,_that.rereadAnchor,_that.rationaleByChoiceKey,_that.checkCorrectCount,_that.checkSolvedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptCheckAnswerResponse implements ConceptCheckAnswerResponse {
  const _ConceptCheckAnswerResponse({this.isCorrect = false, required this.correctKey, this.explanation = '', this.rereadAnchor = '', final  Map<String, String> rationaleByChoiceKey = const {}, this.checkCorrectCount = 0, this.checkSolvedCount = 0}): _rationaleByChoiceKey = rationaleByChoiceKey;
  factory _ConceptCheckAnswerResponse.fromJson(Map<String, dynamic> json) => _$ConceptCheckAnswerResponseFromJson(json);

@override@JsonKey() final  bool isCorrect;
@override final  String correctKey;
@override@JsonKey() final  String explanation;
@override@JsonKey() final  String rereadAnchor;
 final  Map<String, String> _rationaleByChoiceKey;
@override@JsonKey() Map<String, String> get rationaleByChoiceKey {
  if (_rationaleByChoiceKey is EqualUnmodifiableMapView) return _rationaleByChoiceKey;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rationaleByChoiceKey);
}

@override@JsonKey() final  int checkCorrectCount;
@override@JsonKey() final  int checkSolvedCount;

/// Create a copy of ConceptCheckAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptCheckAnswerResponseCopyWith<_ConceptCheckAnswerResponse> get copyWith => __$ConceptCheckAnswerResponseCopyWithImpl<_ConceptCheckAnswerResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptCheckAnswerResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptCheckAnswerResponse&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.correctKey, correctKey) || other.correctKey == correctKey)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.rereadAnchor, rereadAnchor) || other.rereadAnchor == rereadAnchor)&&const DeepCollectionEquality().equals(other._rationaleByChoiceKey, _rationaleByChoiceKey)&&(identical(other.checkCorrectCount, checkCorrectCount) || other.checkCorrectCount == checkCorrectCount)&&(identical(other.checkSolvedCount, checkSolvedCount) || other.checkSolvedCount == checkSolvedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isCorrect,correctKey,explanation,rereadAnchor,const DeepCollectionEquality().hash(_rationaleByChoiceKey),checkCorrectCount,checkSolvedCount);

@override
String toString() {
  return 'ConceptCheckAnswerResponse(isCorrect: $isCorrect, correctKey: $correctKey, explanation: $explanation, rereadAnchor: $rereadAnchor, rationaleByChoiceKey: $rationaleByChoiceKey, checkCorrectCount: $checkCorrectCount, checkSolvedCount: $checkSolvedCount)';
}


}

/// @nodoc
abstract mixin class _$ConceptCheckAnswerResponseCopyWith<$Res> implements $ConceptCheckAnswerResponseCopyWith<$Res> {
  factory _$ConceptCheckAnswerResponseCopyWith(_ConceptCheckAnswerResponse value, $Res Function(_ConceptCheckAnswerResponse) _then) = __$ConceptCheckAnswerResponseCopyWithImpl;
@override @useResult
$Res call({
 bool isCorrect, String correctKey, String explanation, String rereadAnchor, Map<String, String> rationaleByChoiceKey, int checkCorrectCount, int checkSolvedCount
});




}
/// @nodoc
class __$ConceptCheckAnswerResponseCopyWithImpl<$Res>
    implements _$ConceptCheckAnswerResponseCopyWith<$Res> {
  __$ConceptCheckAnswerResponseCopyWithImpl(this._self, this._then);

  final _ConceptCheckAnswerResponse _self;
  final $Res Function(_ConceptCheckAnswerResponse) _then;

/// Create a copy of ConceptCheckAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isCorrect = null,Object? correctKey = null,Object? explanation = null,Object? rereadAnchor = null,Object? rationaleByChoiceKey = null,Object? checkCorrectCount = null,Object? checkSolvedCount = null,}) {
  return _then(_ConceptCheckAnswerResponse(
isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,correctKey: null == correctKey ? _self.correctKey : correctKey // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,rereadAnchor: null == rereadAnchor ? _self.rereadAnchor : rereadAnchor // ignore: cast_nullable_to_non_nullable
as String,rationaleByChoiceKey: null == rationaleByChoiceKey ? _self._rationaleByChoiceKey : rationaleByChoiceKey // ignore: cast_nullable_to_non_nullable
as Map<String, String>,checkCorrectCount: null == checkCorrectCount ? _self.checkCorrectCount : checkCorrectCount // ignore: cast_nullable_to_non_nullable
as int,checkSolvedCount: null == checkSolvedCount ? _self.checkSolvedCount : checkSolvedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ConceptProgressRequest {

 bool? get isRead; ConceptStudyMode? get lastMode; ConceptReadingDepth? get lastDepth;
/// Create a copy of ConceptProgressRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConceptProgressRequestCopyWith<ConceptProgressRequest> get copyWith => _$ConceptProgressRequestCopyWithImpl<ConceptProgressRequest>(this as ConceptProgressRequest, _$identity);

  /// Serializes this ConceptProgressRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConceptProgressRequest&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.lastMode, lastMode) || other.lastMode == lastMode)&&(identical(other.lastDepth, lastDepth) || other.lastDepth == lastDepth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isRead,lastMode,lastDepth);

@override
String toString() {
  return 'ConceptProgressRequest(isRead: $isRead, lastMode: $lastMode, lastDepth: $lastDepth)';
}


}

/// @nodoc
abstract mixin class $ConceptProgressRequestCopyWith<$Res>  {
  factory $ConceptProgressRequestCopyWith(ConceptProgressRequest value, $Res Function(ConceptProgressRequest) _then) = _$ConceptProgressRequestCopyWithImpl;
@useResult
$Res call({
 bool? isRead, ConceptStudyMode? lastMode, ConceptReadingDepth? lastDepth
});




}
/// @nodoc
class _$ConceptProgressRequestCopyWithImpl<$Res>
    implements $ConceptProgressRequestCopyWith<$Res> {
  _$ConceptProgressRequestCopyWithImpl(this._self, this._then);

  final ConceptProgressRequest _self;
  final $Res Function(ConceptProgressRequest) _then;

/// Create a copy of ConceptProgressRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isRead = freezed,Object? lastMode = freezed,Object? lastDepth = freezed,}) {
  return _then(_self.copyWith(
isRead: freezed == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool?,lastMode: freezed == lastMode ? _self.lastMode : lastMode // ignore: cast_nullable_to_non_nullable
as ConceptStudyMode?,lastDepth: freezed == lastDepth ? _self.lastDepth : lastDepth // ignore: cast_nullable_to_non_nullable
as ConceptReadingDepth?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConceptProgressRequest].
extension ConceptProgressRequestPatterns on ConceptProgressRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConceptProgressRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConceptProgressRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConceptProgressRequest value)  $default,){
final _that = this;
switch (_that) {
case _ConceptProgressRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConceptProgressRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ConceptProgressRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? isRead,  ConceptStudyMode? lastMode,  ConceptReadingDepth? lastDepth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConceptProgressRequest() when $default != null:
return $default(_that.isRead,_that.lastMode,_that.lastDepth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? isRead,  ConceptStudyMode? lastMode,  ConceptReadingDepth? lastDepth)  $default,) {final _that = this;
switch (_that) {
case _ConceptProgressRequest():
return $default(_that.isRead,_that.lastMode,_that.lastDepth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? isRead,  ConceptStudyMode? lastMode,  ConceptReadingDepth? lastDepth)?  $default,) {final _that = this;
switch (_that) {
case _ConceptProgressRequest() when $default != null:
return $default(_that.isRead,_that.lastMode,_that.lastDepth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConceptProgressRequest implements ConceptProgressRequest {
  const _ConceptProgressRequest({this.isRead, this.lastMode, this.lastDepth});
  factory _ConceptProgressRequest.fromJson(Map<String, dynamic> json) => _$ConceptProgressRequestFromJson(json);

@override final  bool? isRead;
@override final  ConceptStudyMode? lastMode;
@override final  ConceptReadingDepth? lastDepth;

/// Create a copy of ConceptProgressRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConceptProgressRequestCopyWith<_ConceptProgressRequest> get copyWith => __$ConceptProgressRequestCopyWithImpl<_ConceptProgressRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConceptProgressRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConceptProgressRequest&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.lastMode, lastMode) || other.lastMode == lastMode)&&(identical(other.lastDepth, lastDepth) || other.lastDepth == lastDepth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isRead,lastMode,lastDepth);

@override
String toString() {
  return 'ConceptProgressRequest(isRead: $isRead, lastMode: $lastMode, lastDepth: $lastDepth)';
}


}

/// @nodoc
abstract mixin class _$ConceptProgressRequestCopyWith<$Res> implements $ConceptProgressRequestCopyWith<$Res> {
  factory _$ConceptProgressRequestCopyWith(_ConceptProgressRequest value, $Res Function(_ConceptProgressRequest) _then) = __$ConceptProgressRequestCopyWithImpl;
@override @useResult
$Res call({
 bool? isRead, ConceptStudyMode? lastMode, ConceptReadingDepth? lastDepth
});




}
/// @nodoc
class __$ConceptProgressRequestCopyWithImpl<$Res>
    implements _$ConceptProgressRequestCopyWith<$Res> {
  __$ConceptProgressRequestCopyWithImpl(this._self, this._then);

  final _ConceptProgressRequest _self;
  final $Res Function(_ConceptProgressRequest) _then;

/// Create a copy of ConceptProgressRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isRead = freezed,Object? lastMode = freezed,Object? lastDepth = freezed,}) {
  return _then(_ConceptProgressRequest(
isRead: freezed == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool?,lastMode: freezed == lastMode ? _self.lastMode : lastMode // ignore: cast_nullable_to_non_nullable
as ConceptStudyMode?,lastDepth: freezed == lastDepth ? _self.lastDepth : lastDepth // ignore: cast_nullable_to_non_nullable
as ConceptReadingDepth?,
  ));
}


}

// dart format on

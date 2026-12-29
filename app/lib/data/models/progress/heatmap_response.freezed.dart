// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'heatmap_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HeatmapEntry {

 String get date; int get solvedCount; int get correctCount;
/// Create a copy of HeatmapEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeatmapEntryCopyWith<HeatmapEntry> get copyWith => _$HeatmapEntryCopyWithImpl<HeatmapEntry>(this as HeatmapEntry, _$identity);

  /// Serializes this HeatmapEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeatmapEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,solvedCount,correctCount);

@override
String toString() {
  return 'HeatmapEntry(date: $date, solvedCount: $solvedCount, correctCount: $correctCount)';
}


}

/// @nodoc
abstract mixin class $HeatmapEntryCopyWith<$Res>  {
  factory $HeatmapEntryCopyWith(HeatmapEntry value, $Res Function(HeatmapEntry) _then) = _$HeatmapEntryCopyWithImpl;
@useResult
$Res call({
 String date, int solvedCount, int correctCount
});




}
/// @nodoc
class _$HeatmapEntryCopyWithImpl<$Res>
    implements $HeatmapEntryCopyWith<$Res> {
  _$HeatmapEntryCopyWithImpl(this._self, this._then);

  final HeatmapEntry _self;
  final $Res Function(HeatmapEntry) _then;

/// Create a copy of HeatmapEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? solvedCount = null,Object? correctCount = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HeatmapEntry].
extension HeatmapEntryPatterns on HeatmapEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeatmapEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeatmapEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeatmapEntry value)  $default,){
final _that = this;
switch (_that) {
case _HeatmapEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeatmapEntry value)?  $default,){
final _that = this;
switch (_that) {
case _HeatmapEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int solvedCount,  int correctCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeatmapEntry() when $default != null:
return $default(_that.date,_that.solvedCount,_that.correctCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int solvedCount,  int correctCount)  $default,) {final _that = this;
switch (_that) {
case _HeatmapEntry():
return $default(_that.date,_that.solvedCount,_that.correctCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int solvedCount,  int correctCount)?  $default,) {final _that = this;
switch (_that) {
case _HeatmapEntry() when $default != null:
return $default(_that.date,_that.solvedCount,_that.correctCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HeatmapEntry implements HeatmapEntry {
  const _HeatmapEntry({required this.date, required this.solvedCount, required this.correctCount});
  factory _HeatmapEntry.fromJson(Map<String, dynamic> json) => _$HeatmapEntryFromJson(json);

@override final  String date;
@override final  int solvedCount;
@override final  int correctCount;

/// Create a copy of HeatmapEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeatmapEntryCopyWith<_HeatmapEntry> get copyWith => __$HeatmapEntryCopyWithImpl<_HeatmapEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeatmapEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeatmapEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,solvedCount,correctCount);

@override
String toString() {
  return 'HeatmapEntry(date: $date, solvedCount: $solvedCount, correctCount: $correctCount)';
}


}

/// @nodoc
abstract mixin class _$HeatmapEntryCopyWith<$Res> implements $HeatmapEntryCopyWith<$Res> {
  factory _$HeatmapEntryCopyWith(_HeatmapEntry value, $Res Function(_HeatmapEntry) _then) = __$HeatmapEntryCopyWithImpl;
@override @useResult
$Res call({
 String date, int solvedCount, int correctCount
});




}
/// @nodoc
class __$HeatmapEntryCopyWithImpl<$Res>
    implements _$HeatmapEntryCopyWith<$Res> {
  __$HeatmapEntryCopyWithImpl(this._self, this._then);

  final _HeatmapEntry _self;
  final $Res Function(_HeatmapEntry) _then;

/// Create a copy of HeatmapEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? solvedCount = null,Object? correctCount = null,}) {
  return _then(_HeatmapEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$HeatmapResponse {

 List<HeatmapEntry> get entries;
/// Create a copy of HeatmapResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeatmapResponseCopyWith<HeatmapResponse> get copyWith => _$HeatmapResponseCopyWithImpl<HeatmapResponse>(this as HeatmapResponse, _$identity);

  /// Serializes this HeatmapResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeatmapResponse&&const DeepCollectionEquality().equals(other.entries, entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries));

@override
String toString() {
  return 'HeatmapResponse(entries: $entries)';
}


}

/// @nodoc
abstract mixin class $HeatmapResponseCopyWith<$Res>  {
  factory $HeatmapResponseCopyWith(HeatmapResponse value, $Res Function(HeatmapResponse) _then) = _$HeatmapResponseCopyWithImpl;
@useResult
$Res call({
 List<HeatmapEntry> entries
});




}
/// @nodoc
class _$HeatmapResponseCopyWithImpl<$Res>
    implements $HeatmapResponseCopyWith<$Res> {
  _$HeatmapResponseCopyWithImpl(this._self, this._then);

  final HeatmapResponse _self;
  final $Res Function(HeatmapResponse) _then;

/// Create a copy of HeatmapResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<HeatmapEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [HeatmapResponse].
extension HeatmapResponsePatterns on HeatmapResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeatmapResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeatmapResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeatmapResponse value)  $default,){
final _that = this;
switch (_that) {
case _HeatmapResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeatmapResponse value)?  $default,){
final _that = this;
switch (_that) {
case _HeatmapResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HeatmapEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeatmapResponse() when $default != null:
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HeatmapEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _HeatmapResponse():
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HeatmapEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _HeatmapResponse() when $default != null:
return $default(_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HeatmapResponse implements HeatmapResponse {
  const _HeatmapResponse({final  List<HeatmapEntry> entries = const []}): _entries = entries;
  factory _HeatmapResponse.fromJson(Map<String, dynamic> json) => _$HeatmapResponseFromJson(json);

 final  List<HeatmapEntry> _entries;
@override@JsonKey() List<HeatmapEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of HeatmapResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeatmapResponseCopyWith<_HeatmapResponse> get copyWith => __$HeatmapResponseCopyWithImpl<_HeatmapResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeatmapResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeatmapResponse&&const DeepCollectionEquality().equals(other._entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));

@override
String toString() {
  return 'HeatmapResponse(entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$HeatmapResponseCopyWith<$Res> implements $HeatmapResponseCopyWith<$Res> {
  factory _$HeatmapResponseCopyWith(_HeatmapResponse value, $Res Function(_HeatmapResponse) _then) = __$HeatmapResponseCopyWithImpl;
@override @useResult
$Res call({
 List<HeatmapEntry> entries
});




}
/// @nodoc
class __$HeatmapResponseCopyWithImpl<$Res>
    implements _$HeatmapResponseCopyWith<$Res> {
  __$HeatmapResponseCopyWithImpl(this._self, this._then);

  final _HeatmapResponse _self;
  final $Res Function(_HeatmapResponse) _then;

/// Create a copy of HeatmapResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(_HeatmapResponse(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<HeatmapEntry>,
  ));
}


}

// dart format on

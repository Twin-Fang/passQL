// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'execute_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExecuteResult {

 String? get status; List<String> get columns; List<List<dynamic>> get rows; int? get rowCount; int? get elapsedMs; String? get errorCode; String? get errorMessage;
/// Create a copy of ExecuteResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecuteResultCopyWith<ExecuteResult> get copyWith => _$ExecuteResultCopyWithImpl<ExecuteResult>(this as ExecuteResult, _$identity);

  /// Serializes this ExecuteResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecuteResult&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.columns, columns)&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.rowCount, rowCount) || other.rowCount == rowCount)&&(identical(other.elapsedMs, elapsedMs) || other.elapsedMs == elapsedMs)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(columns),const DeepCollectionEquality().hash(rows),rowCount,elapsedMs,errorCode,errorMessage);

@override
String toString() {
  return 'ExecuteResult(status: $status, columns: $columns, rows: $rows, rowCount: $rowCount, elapsedMs: $elapsedMs, errorCode: $errorCode, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ExecuteResultCopyWith<$Res>  {
  factory $ExecuteResultCopyWith(ExecuteResult value, $Res Function(ExecuteResult) _then) = _$ExecuteResultCopyWithImpl;
@useResult
$Res call({
 String? status, List<String> columns, List<List<dynamic>> rows, int? rowCount, int? elapsedMs, String? errorCode, String? errorMessage
});




}
/// @nodoc
class _$ExecuteResultCopyWithImpl<$Res>
    implements $ExecuteResultCopyWith<$Res> {
  _$ExecuteResultCopyWithImpl(this._self, this._then);

  final ExecuteResult _self;
  final $Res Function(ExecuteResult) _then;

/// Create a copy of ExecuteResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? columns = null,Object? rows = null,Object? rowCount = freezed,Object? elapsedMs = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<dynamic>>,rowCount: freezed == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int?,elapsedMs: freezed == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExecuteResult].
extension ExecuteResultPatterns on ExecuteResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExecuteResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExecuteResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExecuteResult value)  $default,){
final _that = this;
switch (_that) {
case _ExecuteResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExecuteResult value)?  $default,){
final _that = this;
switch (_that) {
case _ExecuteResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  List<String> columns,  List<List<dynamic>> rows,  int? rowCount,  int? elapsedMs,  String? errorCode,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExecuteResult() when $default != null:
return $default(_that.status,_that.columns,_that.rows,_that.rowCount,_that.elapsedMs,_that.errorCode,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  List<String> columns,  List<List<dynamic>> rows,  int? rowCount,  int? elapsedMs,  String? errorCode,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ExecuteResult():
return $default(_that.status,_that.columns,_that.rows,_that.rowCount,_that.elapsedMs,_that.errorCode,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  List<String> columns,  List<List<dynamic>> rows,  int? rowCount,  int? elapsedMs,  String? errorCode,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ExecuteResult() when $default != null:
return $default(_that.status,_that.columns,_that.rows,_that.rowCount,_that.elapsedMs,_that.errorCode,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExecuteResult implements ExecuteResult {
  const _ExecuteResult({this.status, final  List<String> columns = const [], final  List<List<dynamic>> rows = const [], this.rowCount, this.elapsedMs, this.errorCode, this.errorMessage}): _columns = columns,_rows = rows;
  factory _ExecuteResult.fromJson(Map<String, dynamic> json) => _$ExecuteResultFromJson(json);

@override final  String? status;
 final  List<String> _columns;
@override@JsonKey() List<String> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

 final  List<List<dynamic>> _rows;
@override@JsonKey() List<List<dynamic>> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override final  int? rowCount;
@override final  int? elapsedMs;
@override final  String? errorCode;
@override final  String? errorMessage;

/// Create a copy of ExecuteResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecuteResultCopyWith<_ExecuteResult> get copyWith => __$ExecuteResultCopyWithImpl<_ExecuteResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExecuteResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecuteResult&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._columns, _columns)&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.rowCount, rowCount) || other.rowCount == rowCount)&&(identical(other.elapsedMs, elapsedMs) || other.elapsedMs == elapsedMs)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_rows),rowCount,elapsedMs,errorCode,errorMessage);

@override
String toString() {
  return 'ExecuteResult(status: $status, columns: $columns, rows: $rows, rowCount: $rowCount, elapsedMs: $elapsedMs, errorCode: $errorCode, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ExecuteResultCopyWith<$Res> implements $ExecuteResultCopyWith<$Res> {
  factory _$ExecuteResultCopyWith(_ExecuteResult value, $Res Function(_ExecuteResult) _then) = __$ExecuteResultCopyWithImpl;
@override @useResult
$Res call({
 String? status, List<String> columns, List<List<dynamic>> rows, int? rowCount, int? elapsedMs, String? errorCode, String? errorMessage
});




}
/// @nodoc
class __$ExecuteResultCopyWithImpl<$Res>
    implements _$ExecuteResultCopyWith<$Res> {
  __$ExecuteResultCopyWithImpl(this._self, this._then);

  final _ExecuteResult _self;
  final $Res Function(_ExecuteResult) _then;

/// Create a copy of ExecuteResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? columns = null,Object? rows = null,Object? rowCount = freezed,Object? elapsedMs = freezed,Object? errorCode = freezed,Object? errorMessage = freezed,}) {
  return _then(_ExecuteResult(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<dynamic>>,rowCount: freezed == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int?,elapsedMs: freezed == elapsedMs ? _self.elapsedMs : elapsedMs // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

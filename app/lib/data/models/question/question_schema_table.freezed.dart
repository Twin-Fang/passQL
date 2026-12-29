// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_schema_table.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionSchemaTable {

 String get tableName; List<QuestionSchemaColumn> get columns; List<List<dynamic>> get sampleRows;
/// Create a copy of QuestionSchemaTable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionSchemaTableCopyWith<QuestionSchemaTable> get copyWith => _$QuestionSchemaTableCopyWithImpl<QuestionSchemaTable>(this as QuestionSchemaTable, _$identity);

  /// Serializes this QuestionSchemaTable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionSchemaTable&&(identical(other.tableName, tableName) || other.tableName == tableName)&&const DeepCollectionEquality().equals(other.columns, columns)&&const DeepCollectionEquality().equals(other.sampleRows, sampleRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tableName,const DeepCollectionEquality().hash(columns),const DeepCollectionEquality().hash(sampleRows));

@override
String toString() {
  return 'QuestionSchemaTable(tableName: $tableName, columns: $columns, sampleRows: $sampleRows)';
}


}

/// @nodoc
abstract mixin class $QuestionSchemaTableCopyWith<$Res>  {
  factory $QuestionSchemaTableCopyWith(QuestionSchemaTable value, $Res Function(QuestionSchemaTable) _then) = _$QuestionSchemaTableCopyWithImpl;
@useResult
$Res call({
 String tableName, List<QuestionSchemaColumn> columns, List<List<dynamic>> sampleRows
});




}
/// @nodoc
class _$QuestionSchemaTableCopyWithImpl<$Res>
    implements $QuestionSchemaTableCopyWith<$Res> {
  _$QuestionSchemaTableCopyWithImpl(this._self, this._then);

  final QuestionSchemaTable _self;
  final $Res Function(QuestionSchemaTable) _then;

/// Create a copy of QuestionSchemaTable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tableName = null,Object? columns = null,Object? sampleRows = null,}) {
  return _then(_self.copyWith(
tableName: null == tableName ? _self.tableName : tableName // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaColumn>,sampleRows: null == sampleRows ? _self.sampleRows : sampleRows // ignore: cast_nullable_to_non_nullable
as List<List<dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionSchemaTable].
extension QuestionSchemaTablePatterns on QuestionSchemaTable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionSchemaTable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionSchemaTable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionSchemaTable value)  $default,){
final _that = this;
switch (_that) {
case _QuestionSchemaTable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionSchemaTable value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionSchemaTable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tableName,  List<QuestionSchemaColumn> columns,  List<List<dynamic>> sampleRows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionSchemaTable() when $default != null:
return $default(_that.tableName,_that.columns,_that.sampleRows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tableName,  List<QuestionSchemaColumn> columns,  List<List<dynamic>> sampleRows)  $default,) {final _that = this;
switch (_that) {
case _QuestionSchemaTable():
return $default(_that.tableName,_that.columns,_that.sampleRows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tableName,  List<QuestionSchemaColumn> columns,  List<List<dynamic>> sampleRows)?  $default,) {final _that = this;
switch (_that) {
case _QuestionSchemaTable() when $default != null:
return $default(_that.tableName,_that.columns,_that.sampleRows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionSchemaTable implements QuestionSchemaTable {
  const _QuestionSchemaTable({required this.tableName, final  List<QuestionSchemaColumn> columns = const [], final  List<List<dynamic>> sampleRows = const []}): _columns = columns,_sampleRows = sampleRows;
  factory _QuestionSchemaTable.fromJson(Map<String, dynamic> json) => _$QuestionSchemaTableFromJson(json);

@override final  String tableName;
 final  List<QuestionSchemaColumn> _columns;
@override@JsonKey() List<QuestionSchemaColumn> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

 final  List<List<dynamic>> _sampleRows;
@override@JsonKey() List<List<dynamic>> get sampleRows {
  if (_sampleRows is EqualUnmodifiableListView) return _sampleRows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sampleRows);
}


/// Create a copy of QuestionSchemaTable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionSchemaTableCopyWith<_QuestionSchemaTable> get copyWith => __$QuestionSchemaTableCopyWithImpl<_QuestionSchemaTable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionSchemaTableToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionSchemaTable&&(identical(other.tableName, tableName) || other.tableName == tableName)&&const DeepCollectionEquality().equals(other._columns, _columns)&&const DeepCollectionEquality().equals(other._sampleRows, _sampleRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tableName,const DeepCollectionEquality().hash(_columns),const DeepCollectionEquality().hash(_sampleRows));

@override
String toString() {
  return 'QuestionSchemaTable(tableName: $tableName, columns: $columns, sampleRows: $sampleRows)';
}


}

/// @nodoc
abstract mixin class _$QuestionSchemaTableCopyWith<$Res> implements $QuestionSchemaTableCopyWith<$Res> {
  factory _$QuestionSchemaTableCopyWith(_QuestionSchemaTable value, $Res Function(_QuestionSchemaTable) _then) = __$QuestionSchemaTableCopyWithImpl;
@override @useResult
$Res call({
 String tableName, List<QuestionSchemaColumn> columns, List<List<dynamic>> sampleRows
});




}
/// @nodoc
class __$QuestionSchemaTableCopyWithImpl<$Res>
    implements _$QuestionSchemaTableCopyWith<$Res> {
  __$QuestionSchemaTableCopyWithImpl(this._self, this._then);

  final _QuestionSchemaTable _self;
  final $Res Function(_QuestionSchemaTable) _then;

/// Create a copy of QuestionSchemaTable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tableName = null,Object? columns = null,Object? sampleRows = null,}) {
  return _then(_QuestionSchemaTable(
tableName: null == tableName ? _self.tableName : tableName // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaColumn>,sampleRows: null == sampleRows ? _self._sampleRows : sampleRows // ignore: cast_nullable_to_non_nullable
as List<List<dynamic>>,
  ));
}


}

// dart format on

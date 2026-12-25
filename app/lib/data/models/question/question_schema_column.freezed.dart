// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_schema_column.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionSchemaColumn {

 String get name; String get type; bool get isPrimaryKey; bool get isForeignKey;
/// Create a copy of QuestionSchemaColumn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionSchemaColumnCopyWith<QuestionSchemaColumn> get copyWith => _$QuestionSchemaColumnCopyWithImpl<QuestionSchemaColumn>(this as QuestionSchemaColumn, _$identity);

  /// Serializes this QuestionSchemaColumn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionSchemaColumn&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.isPrimaryKey, isPrimaryKey) || other.isPrimaryKey == isPrimaryKey)&&(identical(other.isForeignKey, isForeignKey) || other.isForeignKey == isForeignKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,type,isPrimaryKey,isForeignKey);

@override
String toString() {
  return 'QuestionSchemaColumn(name: $name, type: $type, isPrimaryKey: $isPrimaryKey, isForeignKey: $isForeignKey)';
}


}

/// @nodoc
abstract mixin class $QuestionSchemaColumnCopyWith<$Res>  {
  factory $QuestionSchemaColumnCopyWith(QuestionSchemaColumn value, $Res Function(QuestionSchemaColumn) _then) = _$QuestionSchemaColumnCopyWithImpl;
@useResult
$Res call({
 String name, String type, bool isPrimaryKey, bool isForeignKey
});




}
/// @nodoc
class _$QuestionSchemaColumnCopyWithImpl<$Res>
    implements $QuestionSchemaColumnCopyWith<$Res> {
  _$QuestionSchemaColumnCopyWithImpl(this._self, this._then);

  final QuestionSchemaColumn _self;
  final $Res Function(QuestionSchemaColumn) _then;

/// Create a copy of QuestionSchemaColumn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? isPrimaryKey = null,Object? isForeignKey = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,isPrimaryKey: null == isPrimaryKey ? _self.isPrimaryKey : isPrimaryKey // ignore: cast_nullable_to_non_nullable
as bool,isForeignKey: null == isForeignKey ? _self.isForeignKey : isForeignKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionSchemaColumn].
extension QuestionSchemaColumnPatterns on QuestionSchemaColumn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionSchemaColumn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionSchemaColumn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionSchemaColumn value)  $default,){
final _that = this;
switch (_that) {
case _QuestionSchemaColumn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionSchemaColumn value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionSchemaColumn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String type,  bool isPrimaryKey,  bool isForeignKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionSchemaColumn() when $default != null:
return $default(_that.name,_that.type,_that.isPrimaryKey,_that.isForeignKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String type,  bool isPrimaryKey,  bool isForeignKey)  $default,) {final _that = this;
switch (_that) {
case _QuestionSchemaColumn():
return $default(_that.name,_that.type,_that.isPrimaryKey,_that.isForeignKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String type,  bool isPrimaryKey,  bool isForeignKey)?  $default,) {final _that = this;
switch (_that) {
case _QuestionSchemaColumn() when $default != null:
return $default(_that.name,_that.type,_that.isPrimaryKey,_that.isForeignKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionSchemaColumn implements QuestionSchemaColumn {
  const _QuestionSchemaColumn({required this.name, this.type = '', this.isPrimaryKey = false, this.isForeignKey = false});
  factory _QuestionSchemaColumn.fromJson(Map<String, dynamic> json) => _$QuestionSchemaColumnFromJson(json);

@override final  String name;
@override@JsonKey() final  String type;
@override@JsonKey() final  bool isPrimaryKey;
@override@JsonKey() final  bool isForeignKey;

/// Create a copy of QuestionSchemaColumn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionSchemaColumnCopyWith<_QuestionSchemaColumn> get copyWith => __$QuestionSchemaColumnCopyWithImpl<_QuestionSchemaColumn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionSchemaColumnToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionSchemaColumn&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.isPrimaryKey, isPrimaryKey) || other.isPrimaryKey == isPrimaryKey)&&(identical(other.isForeignKey, isForeignKey) || other.isForeignKey == isForeignKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,type,isPrimaryKey,isForeignKey);

@override
String toString() {
  return 'QuestionSchemaColumn(name: $name, type: $type, isPrimaryKey: $isPrimaryKey, isForeignKey: $isForeignKey)';
}


}

/// @nodoc
abstract mixin class _$QuestionSchemaColumnCopyWith<$Res> implements $QuestionSchemaColumnCopyWith<$Res> {
  factory _$QuestionSchemaColumnCopyWith(_QuestionSchemaColumn value, $Res Function(_QuestionSchemaColumn) _then) = __$QuestionSchemaColumnCopyWithImpl;
@override @useResult
$Res call({
 String name, String type, bool isPrimaryKey, bool isForeignKey
});




}
/// @nodoc
class __$QuestionSchemaColumnCopyWithImpl<$Res>
    implements _$QuestionSchemaColumnCopyWith<$Res> {
  __$QuestionSchemaColumnCopyWithImpl(this._self, this._then);

  final _QuestionSchemaColumn _self;
  final $Res Function(_QuestionSchemaColumn) _then;

/// Create a copy of QuestionSchemaColumn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? isPrimaryKey = null,Object? isForeignKey = null,}) {
  return _then(_QuestionSchemaColumn(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,isPrimaryKey: null == isPrimaryKey ? _self.isPrimaryKey : isPrimaryKey // ignore: cast_nullable_to_non_nullable
as bool,isForeignKey: null == isForeignKey ? _self.isForeignKey : isForeignKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

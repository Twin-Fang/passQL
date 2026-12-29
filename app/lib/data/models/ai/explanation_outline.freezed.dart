// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'explanation_outline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExplanationOutline {

 int get choiceCount; List<ExplanationOutlineSection> get sections;
/// Create a copy of ExplanationOutline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplanationOutlineCopyWith<ExplanationOutline> get copyWith => _$ExplanationOutlineCopyWithImpl<ExplanationOutline>(this as ExplanationOutline, _$identity);

  /// Serializes this ExplanationOutline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplanationOutline&&(identical(other.choiceCount, choiceCount) || other.choiceCount == choiceCount)&&const DeepCollectionEquality().equals(other.sections, sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceCount,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'ExplanationOutline(choiceCount: $choiceCount, sections: $sections)';
}


}

/// @nodoc
abstract mixin class $ExplanationOutlineCopyWith<$Res>  {
  factory $ExplanationOutlineCopyWith(ExplanationOutline value, $Res Function(ExplanationOutline) _then) = _$ExplanationOutlineCopyWithImpl;
@useResult
$Res call({
 int choiceCount, List<ExplanationOutlineSection> sections
});




}
/// @nodoc
class _$ExplanationOutlineCopyWithImpl<$Res>
    implements $ExplanationOutlineCopyWith<$Res> {
  _$ExplanationOutlineCopyWithImpl(this._self, this._then);

  final ExplanationOutline _self;
  final $Res Function(ExplanationOutline) _then;

/// Create a copy of ExplanationOutline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceCount = null,Object? sections = null,}) {
  return _then(_self.copyWith(
choiceCount: null == choiceCount ? _self.choiceCount : choiceCount // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<ExplanationOutlineSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplanationOutline].
extension ExplanationOutlinePatterns on ExplanationOutline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplanationOutline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplanationOutline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplanationOutline value)  $default,){
final _that = this;
switch (_that) {
case _ExplanationOutline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplanationOutline value)?  $default,){
final _that = this;
switch (_that) {
case _ExplanationOutline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int choiceCount,  List<ExplanationOutlineSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplanationOutline() when $default != null:
return $default(_that.choiceCount,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int choiceCount,  List<ExplanationOutlineSection> sections)  $default,) {final _that = this;
switch (_that) {
case _ExplanationOutline():
return $default(_that.choiceCount,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int choiceCount,  List<ExplanationOutlineSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _ExplanationOutline() when $default != null:
return $default(_that.choiceCount,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplanationOutline implements ExplanationOutline {
  const _ExplanationOutline({this.choiceCount = 0, final  List<ExplanationOutlineSection> sections = const []}): _sections = sections;
  factory _ExplanationOutline.fromJson(Map<String, dynamic> json) => _$ExplanationOutlineFromJson(json);

@override@JsonKey() final  int choiceCount;
 final  List<ExplanationOutlineSection> _sections;
@override@JsonKey() List<ExplanationOutlineSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of ExplanationOutline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplanationOutlineCopyWith<_ExplanationOutline> get copyWith => __$ExplanationOutlineCopyWithImpl<_ExplanationOutline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplanationOutlineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplanationOutline&&(identical(other.choiceCount, choiceCount) || other.choiceCount == choiceCount)&&const DeepCollectionEquality().equals(other._sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceCount,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'ExplanationOutline(choiceCount: $choiceCount, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$ExplanationOutlineCopyWith<$Res> implements $ExplanationOutlineCopyWith<$Res> {
  factory _$ExplanationOutlineCopyWith(_ExplanationOutline value, $Res Function(_ExplanationOutline) _then) = __$ExplanationOutlineCopyWithImpl;
@override @useResult
$Res call({
 int choiceCount, List<ExplanationOutlineSection> sections
});




}
/// @nodoc
class __$ExplanationOutlineCopyWithImpl<$Res>
    implements _$ExplanationOutlineCopyWith<$Res> {
  __$ExplanationOutlineCopyWithImpl(this._self, this._then);

  final _ExplanationOutline _self;
  final $Res Function(_ExplanationOutline) _then;

/// Create a copy of ExplanationOutline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceCount = null,Object? sections = null,}) {
  return _then(_ExplanationOutline(
choiceCount: null == choiceCount ? _self.choiceCount : choiceCount // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<ExplanationOutlineSection>,
  ));
}


}


/// @nodoc
mixin _$ExplanationOutlineSection {

@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown) ExplanationOutlineSectionKind get kind; List<int> get itemCharacterCounts;
/// Create a copy of ExplanationOutlineSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplanationOutlineSectionCopyWith<ExplanationOutlineSection> get copyWith => _$ExplanationOutlineSectionCopyWithImpl<ExplanationOutlineSection>(this as ExplanationOutlineSection, _$identity);

  /// Serializes this ExplanationOutlineSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplanationOutlineSection&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.itemCharacterCounts, itemCharacterCounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(itemCharacterCounts));

@override
String toString() {
  return 'ExplanationOutlineSection(kind: $kind, itemCharacterCounts: $itemCharacterCounts)';
}


}

/// @nodoc
abstract mixin class $ExplanationOutlineSectionCopyWith<$Res>  {
  factory $ExplanationOutlineSectionCopyWith(ExplanationOutlineSection value, $Res Function(ExplanationOutlineSection) _then) = _$ExplanationOutlineSectionCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown) ExplanationOutlineSectionKind kind, List<int> itemCharacterCounts
});




}
/// @nodoc
class _$ExplanationOutlineSectionCopyWithImpl<$Res>
    implements $ExplanationOutlineSectionCopyWith<$Res> {
  _$ExplanationOutlineSectionCopyWithImpl(this._self, this._then);

  final ExplanationOutlineSection _self;
  final $Res Function(ExplanationOutlineSection) _then;

/// Create a copy of ExplanationOutlineSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? itemCharacterCounts = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ExplanationOutlineSectionKind,itemCharacterCounts: null == itemCharacterCounts ? _self.itemCharacterCounts : itemCharacterCounts // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplanationOutlineSection].
extension ExplanationOutlineSectionPatterns on ExplanationOutlineSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplanationOutlineSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplanationOutlineSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplanationOutlineSection value)  $default,){
final _that = this;
switch (_that) {
case _ExplanationOutlineSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplanationOutlineSection value)?  $default,){
final _that = this;
switch (_that) {
case _ExplanationOutlineSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown)  ExplanationOutlineSectionKind kind,  List<int> itemCharacterCounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplanationOutlineSection() when $default != null:
return $default(_that.kind,_that.itemCharacterCounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown)  ExplanationOutlineSectionKind kind,  List<int> itemCharacterCounts)  $default,) {final _that = this;
switch (_that) {
case _ExplanationOutlineSection():
return $default(_that.kind,_that.itemCharacterCounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown)  ExplanationOutlineSectionKind kind,  List<int> itemCharacterCounts)?  $default,) {final _that = this;
switch (_that) {
case _ExplanationOutlineSection() when $default != null:
return $default(_that.kind,_that.itemCharacterCounts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplanationOutlineSection implements ExplanationOutlineSection {
  const _ExplanationOutlineSection({@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown) this.kind = ExplanationOutlineSectionKind.unknown, final  List<int> itemCharacterCounts = const []}): _itemCharacterCounts = itemCharacterCounts;
  factory _ExplanationOutlineSection.fromJson(Map<String, dynamic> json) => _$ExplanationOutlineSectionFromJson(json);

@override@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown) final  ExplanationOutlineSectionKind kind;
 final  List<int> _itemCharacterCounts;
@override@JsonKey() List<int> get itemCharacterCounts {
  if (_itemCharacterCounts is EqualUnmodifiableListView) return _itemCharacterCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemCharacterCounts);
}


/// Create a copy of ExplanationOutlineSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplanationOutlineSectionCopyWith<_ExplanationOutlineSection> get copyWith => __$ExplanationOutlineSectionCopyWithImpl<_ExplanationOutlineSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplanationOutlineSectionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplanationOutlineSection&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other._itemCharacterCounts, _itemCharacterCounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_itemCharacterCounts));

@override
String toString() {
  return 'ExplanationOutlineSection(kind: $kind, itemCharacterCounts: $itemCharacterCounts)';
}


}

/// @nodoc
abstract mixin class _$ExplanationOutlineSectionCopyWith<$Res> implements $ExplanationOutlineSectionCopyWith<$Res> {
  factory _$ExplanationOutlineSectionCopyWith(_ExplanationOutlineSection value, $Res Function(_ExplanationOutlineSection) _then) = __$ExplanationOutlineSectionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: ExplanationOutlineSectionKind.unknown) ExplanationOutlineSectionKind kind, List<int> itemCharacterCounts
});




}
/// @nodoc
class __$ExplanationOutlineSectionCopyWithImpl<$Res>
    implements _$ExplanationOutlineSectionCopyWith<$Res> {
  __$ExplanationOutlineSectionCopyWithImpl(this._self, this._then);

  final _ExplanationOutlineSection _self;
  final $Res Function(_ExplanationOutlineSection) _then;

/// Create a copy of ExplanationOutlineSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? itemCharacterCounts = null,}) {
  return _then(_ExplanationOutlineSection(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ExplanationOutlineSectionKind,itemCharacterCounts: null == itemCharacterCounts ? _self._itemCharacterCounts : itemCharacterCounts // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on

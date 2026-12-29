// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_tree.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubtopicItem {

 String get code; String get displayName; int? get sortOrder; bool? get isActive;
/// Create a copy of SubtopicItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubtopicItemCopyWith<SubtopicItem> get copyWith => _$SubtopicItemCopyWithImpl<SubtopicItem>(this as SubtopicItem, _$identity);

  /// Serializes this SubtopicItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubtopicItem&&(identical(other.code, code) || other.code == code)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,displayName,sortOrder,isActive);

@override
String toString() {
  return 'SubtopicItem(code: $code, displayName: $displayName, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $SubtopicItemCopyWith<$Res>  {
  factory $SubtopicItemCopyWith(SubtopicItem value, $Res Function(SubtopicItem) _then) = _$SubtopicItemCopyWithImpl;
@useResult
$Res call({
 String code, String displayName, int? sortOrder, bool? isActive
});




}
/// @nodoc
class _$SubtopicItemCopyWithImpl<$Res>
    implements $SubtopicItemCopyWith<$Res> {
  _$SubtopicItemCopyWithImpl(this._self, this._then);

  final SubtopicItem _self;
  final $Res Function(SubtopicItem) _then;

/// Create a copy of SubtopicItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? displayName = null,Object? sortOrder = freezed,Object? isActive = freezed,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubtopicItem].
extension SubtopicItemPatterns on SubtopicItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubtopicItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubtopicItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubtopicItem value)  $default,){
final _that = this;
switch (_that) {
case _SubtopicItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubtopicItem value)?  $default,){
final _that = this;
switch (_that) {
case _SubtopicItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String displayName,  int? sortOrder,  bool? isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubtopicItem() when $default != null:
return $default(_that.code,_that.displayName,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String displayName,  int? sortOrder,  bool? isActive)  $default,) {final _that = this;
switch (_that) {
case _SubtopicItem():
return $default(_that.code,_that.displayName,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String displayName,  int? sortOrder,  bool? isActive)?  $default,) {final _that = this;
switch (_that) {
case _SubtopicItem() when $default != null:
return $default(_that.code,_that.displayName,_that.sortOrder,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubtopicItem implements SubtopicItem {
  const _SubtopicItem({required this.code, required this.displayName, this.sortOrder, this.isActive});
  factory _SubtopicItem.fromJson(Map<String, dynamic> json) => _$SubtopicItemFromJson(json);

@override final  String code;
@override final  String displayName;
@override final  int? sortOrder;
@override final  bool? isActive;

/// Create a copy of SubtopicItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubtopicItemCopyWith<_SubtopicItem> get copyWith => __$SubtopicItemCopyWithImpl<_SubtopicItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubtopicItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubtopicItem&&(identical(other.code, code) || other.code == code)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,displayName,sortOrder,isActive);

@override
String toString() {
  return 'SubtopicItem(code: $code, displayName: $displayName, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$SubtopicItemCopyWith<$Res> implements $SubtopicItemCopyWith<$Res> {
  factory _$SubtopicItemCopyWith(_SubtopicItem value, $Res Function(_SubtopicItem) _then) = __$SubtopicItemCopyWithImpl;
@override @useResult
$Res call({
 String code, String displayName, int? sortOrder, bool? isActive
});




}
/// @nodoc
class __$SubtopicItemCopyWithImpl<$Res>
    implements _$SubtopicItemCopyWith<$Res> {
  __$SubtopicItemCopyWithImpl(this._self, this._then);

  final _SubtopicItem _self;
  final $Res Function(_SubtopicItem) _then;

/// Create a copy of SubtopicItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? displayName = null,Object? sortOrder = freezed,Object? isActive = freezed,}) {
  return _then(_SubtopicItem(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$TopicTree {

 String get topicUuid; String get code; String get displayName; int? get sortOrder; bool? get isActive; List<SubtopicItem> get subtopics;
/// Create a copy of TopicTree
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicTreeCopyWith<TopicTree> get copyWith => _$TopicTreeCopyWithImpl<TopicTree>(this as TopicTree, _$identity);

  /// Serializes this TopicTree to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicTree&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.code, code) || other.code == code)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other.subtopics, subtopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,code,displayName,sortOrder,isActive,const DeepCollectionEquality().hash(subtopics));

@override
String toString() {
  return 'TopicTree(topicUuid: $topicUuid, code: $code, displayName: $displayName, sortOrder: $sortOrder, isActive: $isActive, subtopics: $subtopics)';
}


}

/// @nodoc
abstract mixin class $TopicTreeCopyWith<$Res>  {
  factory $TopicTreeCopyWith(TopicTree value, $Res Function(TopicTree) _then) = _$TopicTreeCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String code, String displayName, int? sortOrder, bool? isActive, List<SubtopicItem> subtopics
});




}
/// @nodoc
class _$TopicTreeCopyWithImpl<$Res>
    implements $TopicTreeCopyWith<$Res> {
  _$TopicTreeCopyWithImpl(this._self, this._then);

  final TopicTree _self;
  final $Res Function(TopicTree) _then;

/// Create a copy of TopicTree
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? code = null,Object? displayName = null,Object? sortOrder = freezed,Object? isActive = freezed,Object? subtopics = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,subtopics: null == subtopics ? _self.subtopics : subtopics // ignore: cast_nullable_to_non_nullable
as List<SubtopicItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicTree].
extension TopicTreePatterns on TopicTree {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicTree value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicTree() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicTree value)  $default,){
final _that = this;
switch (_that) {
case _TopicTree():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicTree value)?  $default,){
final _that = this;
switch (_that) {
case _TopicTree() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String code,  String displayName,  int? sortOrder,  bool? isActive,  List<SubtopicItem> subtopics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicTree() when $default != null:
return $default(_that.topicUuid,_that.code,_that.displayName,_that.sortOrder,_that.isActive,_that.subtopics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String code,  String displayName,  int? sortOrder,  bool? isActive,  List<SubtopicItem> subtopics)  $default,) {final _that = this;
switch (_that) {
case _TopicTree():
return $default(_that.topicUuid,_that.code,_that.displayName,_that.sortOrder,_that.isActive,_that.subtopics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String code,  String displayName,  int? sortOrder,  bool? isActive,  List<SubtopicItem> subtopics)?  $default,) {final _that = this;
switch (_that) {
case _TopicTree() when $default != null:
return $default(_that.topicUuid,_that.code,_that.displayName,_that.sortOrder,_that.isActive,_that.subtopics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopicTree implements TopicTree {
  const _TopicTree({required this.topicUuid, required this.code, required this.displayName, this.sortOrder, this.isActive, final  List<SubtopicItem> subtopics = const []}): _subtopics = subtopics;
  factory _TopicTree.fromJson(Map<String, dynamic> json) => _$TopicTreeFromJson(json);

@override final  String topicUuid;
@override final  String code;
@override final  String displayName;
@override final  int? sortOrder;
@override final  bool? isActive;
 final  List<SubtopicItem> _subtopics;
@override@JsonKey() List<SubtopicItem> get subtopics {
  if (_subtopics is EqualUnmodifiableListView) return _subtopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subtopics);
}


/// Create a copy of TopicTree
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicTreeCopyWith<_TopicTree> get copyWith => __$TopicTreeCopyWithImpl<_TopicTree>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopicTreeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicTree&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.code, code) || other.code == code)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other._subtopics, _subtopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,code,displayName,sortOrder,isActive,const DeepCollectionEquality().hash(_subtopics));

@override
String toString() {
  return 'TopicTree(topicUuid: $topicUuid, code: $code, displayName: $displayName, sortOrder: $sortOrder, isActive: $isActive, subtopics: $subtopics)';
}


}

/// @nodoc
abstract mixin class _$TopicTreeCopyWith<$Res> implements $TopicTreeCopyWith<$Res> {
  factory _$TopicTreeCopyWith(_TopicTree value, $Res Function(_TopicTree) _then) = __$TopicTreeCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String code, String displayName, int? sortOrder, bool? isActive, List<SubtopicItem> subtopics
});




}
/// @nodoc
class __$TopicTreeCopyWithImpl<$Res>
    implements _$TopicTreeCopyWith<$Res> {
  __$TopicTreeCopyWithImpl(this._self, this._then);

  final _TopicTree _self;
  final $Res Function(_TopicTree) _then;

/// Create a copy of TopicTree
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? code = null,Object? displayName = null,Object? sortOrder = freezed,Object? isActive = freezed,Object? subtopics = null,}) {
  return _then(_TopicTree(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,subtopics: null == subtopics ? _self._subtopics : subtopics // ignore: cast_nullable_to_non_nullable
as List<SubtopicItem>,
  ));
}


}

// dart format on

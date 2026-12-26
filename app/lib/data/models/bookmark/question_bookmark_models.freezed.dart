// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_bookmark_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionBookmarkItem {

 String get questionUuid; String get stemPreview; String? get topicName;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; DateTime? get bookmarkedAt;
/// Create a copy of QuestionBookmarkItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionBookmarkItemCopyWith<QuestionBookmarkItem> get copyWith => _$QuestionBookmarkItemCopyWithImpl<QuestionBookmarkItem>(this as QuestionBookmarkItem, _$identity);

  /// Serializes this QuestionBookmarkItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionBookmarkItem&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stemPreview,topicName,subject,bookmarkedAt);

@override
String toString() {
  return 'QuestionBookmarkItem(questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, subject: $subject, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class $QuestionBookmarkItemCopyWith<$Res>  {
  factory $QuestionBookmarkItemCopyWith(QuestionBookmarkItem value, $Res Function(QuestionBookmarkItem) _then) = _$QuestionBookmarkItemCopyWithImpl;
@useResult
$Res call({
 String questionUuid, String stemPreview, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, DateTime? bookmarkedAt
});




}
/// @nodoc
class _$QuestionBookmarkItemCopyWithImpl<$Res>
    implements $QuestionBookmarkItemCopyWith<$Res> {
  _$QuestionBookmarkItemCopyWithImpl(this._self, this._then);

  final QuestionBookmarkItem _self;
  final $Res Function(QuestionBookmarkItem) _then;

/// Create a copy of QuestionBookmarkItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? subject = null,Object? bookmarkedAt = freezed,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,bookmarkedAt: freezed == bookmarkedAt ? _self.bookmarkedAt : bookmarkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionBookmarkItem].
extension QuestionBookmarkItemPatterns on QuestionBookmarkItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionBookmarkItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionBookmarkItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionBookmarkItem value)  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionBookmarkItem value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  DateTime? bookmarkedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionBookmarkItem() when $default != null:
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.bookmarkedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  DateTime? bookmarkedAt)  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkItem():
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.bookmarkedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  DateTime? bookmarkedAt)?  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkItem() when $default != null:
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.bookmarkedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionBookmarkItem implements QuestionBookmarkItem {
  const _QuestionBookmarkItem({required this.questionUuid, required this.stemPreview, this.topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown) this.subject = MockExamSubject.unknown, this.bookmarkedAt});
  factory _QuestionBookmarkItem.fromJson(Map<String, dynamic> json) => _$QuestionBookmarkItemFromJson(json);

@override final  String questionUuid;
@override final  String stemPreview;
@override final  String? topicName;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  DateTime? bookmarkedAt;

/// Create a copy of QuestionBookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionBookmarkItemCopyWith<_QuestionBookmarkItem> get copyWith => __$QuestionBookmarkItemCopyWithImpl<_QuestionBookmarkItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionBookmarkItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionBookmarkItem&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.bookmarkedAt, bookmarkedAt) || other.bookmarkedAt == bookmarkedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stemPreview,topicName,subject,bookmarkedAt);

@override
String toString() {
  return 'QuestionBookmarkItem(questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, subject: $subject, bookmarkedAt: $bookmarkedAt)';
}


}

/// @nodoc
abstract mixin class _$QuestionBookmarkItemCopyWith<$Res> implements $QuestionBookmarkItemCopyWith<$Res> {
  factory _$QuestionBookmarkItemCopyWith(_QuestionBookmarkItem value, $Res Function(_QuestionBookmarkItem) _then) = __$QuestionBookmarkItemCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, String stemPreview, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, DateTime? bookmarkedAt
});




}
/// @nodoc
class __$QuestionBookmarkItemCopyWithImpl<$Res>
    implements _$QuestionBookmarkItemCopyWith<$Res> {
  __$QuestionBookmarkItemCopyWithImpl(this._self, this._then);

  final _QuestionBookmarkItem _self;
  final $Res Function(_QuestionBookmarkItem) _then;

/// Create a copy of QuestionBookmarkItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? subject = null,Object? bookmarkedAt = freezed,}) {
  return _then(_QuestionBookmarkItem(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,bookmarkedAt: freezed == bookmarkedAt ? _self.bookmarkedAt : bookmarkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$QuestionBookmarksResponse {

 List<QuestionBookmarkItem> get items; int get totalCount; int get page; bool get hasNext;
/// Create a copy of QuestionBookmarksResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionBookmarksResponseCopyWith<QuestionBookmarksResponse> get copyWith => _$QuestionBookmarksResponseCopyWithImpl<QuestionBookmarksResponse>(this as QuestionBookmarksResponse, _$identity);

  /// Serializes this QuestionBookmarksResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionBookmarksResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),totalCount,page,hasNext);

@override
String toString() {
  return 'QuestionBookmarksResponse(items: $items, totalCount: $totalCount, page: $page, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class $QuestionBookmarksResponseCopyWith<$Res>  {
  factory $QuestionBookmarksResponseCopyWith(QuestionBookmarksResponse value, $Res Function(QuestionBookmarksResponse) _then) = _$QuestionBookmarksResponseCopyWithImpl;
@useResult
$Res call({
 List<QuestionBookmarkItem> items, int totalCount, int page, bool hasNext
});




}
/// @nodoc
class _$QuestionBookmarksResponseCopyWithImpl<$Res>
    implements $QuestionBookmarksResponseCopyWith<$Res> {
  _$QuestionBookmarksResponseCopyWithImpl(this._self, this._then);

  final QuestionBookmarksResponse _self;
  final $Res Function(QuestionBookmarksResponse) _then;

/// Create a copy of QuestionBookmarksResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? hasNext = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<QuestionBookmarkItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionBookmarksResponse].
extension QuestionBookmarksResponsePatterns on QuestionBookmarksResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionBookmarksResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionBookmarksResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionBookmarksResponse value)  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarksResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionBookmarksResponse value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarksResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuestionBookmarkItem> items,  int totalCount,  int page,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionBookmarksResponse() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuestionBookmarkItem> items,  int totalCount,  int page,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarksResponse():
return $default(_that.items,_that.totalCount,_that.page,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuestionBookmarkItem> items,  int totalCount,  int page,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarksResponse() when $default != null:
return $default(_that.items,_that.totalCount,_that.page,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionBookmarksResponse implements QuestionBookmarksResponse {
  const _QuestionBookmarksResponse({final  List<QuestionBookmarkItem> items = const [], this.totalCount = 0, this.page = 0, this.hasNext = false}): _items = items;
  factory _QuestionBookmarksResponse.fromJson(Map<String, dynamic> json) => _$QuestionBookmarksResponseFromJson(json);

 final  List<QuestionBookmarkItem> _items;
@override@JsonKey() List<QuestionBookmarkItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasNext;

/// Create a copy of QuestionBookmarksResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionBookmarksResponseCopyWith<_QuestionBookmarksResponse> get copyWith => __$QuestionBookmarksResponseCopyWithImpl<_QuestionBookmarksResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionBookmarksResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionBookmarksResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalCount,page,hasNext);

@override
String toString() {
  return 'QuestionBookmarksResponse(items: $items, totalCount: $totalCount, page: $page, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$QuestionBookmarksResponseCopyWith<$Res> implements $QuestionBookmarksResponseCopyWith<$Res> {
  factory _$QuestionBookmarksResponseCopyWith(_QuestionBookmarksResponse value, $Res Function(_QuestionBookmarksResponse) _then) = __$QuestionBookmarksResponseCopyWithImpl;
@override @useResult
$Res call({
 List<QuestionBookmarkItem> items, int totalCount, int page, bool hasNext
});




}
/// @nodoc
class __$QuestionBookmarksResponseCopyWithImpl<$Res>
    implements _$QuestionBookmarksResponseCopyWith<$Res> {
  __$QuestionBookmarksResponseCopyWithImpl(this._self, this._then);

  final _QuestionBookmarksResponse _self;
  final $Res Function(_QuestionBookmarksResponse) _then;

/// Create a copy of QuestionBookmarksResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalCount = null,Object? page = null,Object? hasNext = null,}) {
  return _then(_QuestionBookmarksResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<QuestionBookmarkItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$QuestionBookmarkStatusResponse {

 String get questionUuid; bool get isBookmarked;
/// Create a copy of QuestionBookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionBookmarkStatusResponseCopyWith<QuestionBookmarkStatusResponse> get copyWith => _$QuestionBookmarkStatusResponseCopyWithImpl<QuestionBookmarkStatusResponse>(this as QuestionBookmarkStatusResponse, _$identity);

  /// Serializes this QuestionBookmarkStatusResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionBookmarkStatusResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,isBookmarked);

@override
String toString() {
  return 'QuestionBookmarkStatusResponse(questionUuid: $questionUuid, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class $QuestionBookmarkStatusResponseCopyWith<$Res>  {
  factory $QuestionBookmarkStatusResponseCopyWith(QuestionBookmarkStatusResponse value, $Res Function(QuestionBookmarkStatusResponse) _then) = _$QuestionBookmarkStatusResponseCopyWithImpl;
@useResult
$Res call({
 String questionUuid, bool isBookmarked
});




}
/// @nodoc
class _$QuestionBookmarkStatusResponseCopyWithImpl<$Res>
    implements $QuestionBookmarkStatusResponseCopyWith<$Res> {
  _$QuestionBookmarkStatusResponseCopyWithImpl(this._self, this._then);

  final QuestionBookmarkStatusResponse _self;
  final $Res Function(QuestionBookmarkStatusResponse) _then;

/// Create a copy of QuestionBookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? isBookmarked = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionBookmarkStatusResponse].
extension QuestionBookmarkStatusResponsePatterns on QuestionBookmarkStatusResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionBookmarkStatusResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionBookmarkStatusResponse value)  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionBookmarkStatusResponse value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  bool isBookmarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse() when $default != null:
return $default(_that.questionUuid,_that.isBookmarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  bool isBookmarked)  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse():
return $default(_that.questionUuid,_that.isBookmarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  bool isBookmarked)?  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkStatusResponse() when $default != null:
return $default(_that.questionUuid,_that.isBookmarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionBookmarkStatusResponse implements QuestionBookmarkStatusResponse {
  const _QuestionBookmarkStatusResponse({required this.questionUuid, this.isBookmarked = false});
  factory _QuestionBookmarkStatusResponse.fromJson(Map<String, dynamic> json) => _$QuestionBookmarkStatusResponseFromJson(json);

@override final  String questionUuid;
@override@JsonKey() final  bool isBookmarked;

/// Create a copy of QuestionBookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionBookmarkStatusResponseCopyWith<_QuestionBookmarkStatusResponse> get copyWith => __$QuestionBookmarkStatusResponseCopyWithImpl<_QuestionBookmarkStatusResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionBookmarkStatusResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionBookmarkStatusResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,isBookmarked);

@override
String toString() {
  return 'QuestionBookmarkStatusResponse(questionUuid: $questionUuid, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class _$QuestionBookmarkStatusResponseCopyWith<$Res> implements $QuestionBookmarkStatusResponseCopyWith<$Res> {
  factory _$QuestionBookmarkStatusResponseCopyWith(_QuestionBookmarkStatusResponse value, $Res Function(_QuestionBookmarkStatusResponse) _then) = __$QuestionBookmarkStatusResponseCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, bool isBookmarked
});




}
/// @nodoc
class __$QuestionBookmarkStatusResponseCopyWithImpl<$Res>
    implements _$QuestionBookmarkStatusResponseCopyWith<$Res> {
  __$QuestionBookmarkStatusResponseCopyWithImpl(this._self, this._then);

  final _QuestionBookmarkStatusResponse _self;
  final $Res Function(_QuestionBookmarkStatusResponse) _then;

/// Create a copy of QuestionBookmarkStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? isBookmarked = null,}) {
  return _then(_QuestionBookmarkStatusResponse(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$QuestionBookmarkPracticeSetResponse {

 List<String> get questionUuids;
/// Create a copy of QuestionBookmarkPracticeSetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionBookmarkPracticeSetResponseCopyWith<QuestionBookmarkPracticeSetResponse> get copyWith => _$QuestionBookmarkPracticeSetResponseCopyWithImpl<QuestionBookmarkPracticeSetResponse>(this as QuestionBookmarkPracticeSetResponse, _$identity);

  /// Serializes this QuestionBookmarkPracticeSetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionBookmarkPracticeSetResponse&&const DeepCollectionEquality().equals(other.questionUuids, questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(questionUuids));

@override
String toString() {
  return 'QuestionBookmarkPracticeSetResponse(questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class $QuestionBookmarkPracticeSetResponseCopyWith<$Res>  {
  factory $QuestionBookmarkPracticeSetResponseCopyWith(QuestionBookmarkPracticeSetResponse value, $Res Function(QuestionBookmarkPracticeSetResponse) _then) = _$QuestionBookmarkPracticeSetResponseCopyWithImpl;
@useResult
$Res call({
 List<String> questionUuids
});




}
/// @nodoc
class _$QuestionBookmarkPracticeSetResponseCopyWithImpl<$Res>
    implements $QuestionBookmarkPracticeSetResponseCopyWith<$Res> {
  _$QuestionBookmarkPracticeSetResponseCopyWithImpl(this._self, this._then);

  final QuestionBookmarkPracticeSetResponse _self;
  final $Res Function(QuestionBookmarkPracticeSetResponse) _then;

/// Create a copy of QuestionBookmarkPracticeSetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuids = null,}) {
  return _then(_self.copyWith(
questionUuids: null == questionUuids ? _self.questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionBookmarkPracticeSetResponse].
extension QuestionBookmarkPracticeSetResponsePatterns on QuestionBookmarkPracticeSetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionBookmarkPracticeSetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionBookmarkPracticeSetResponse value)  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionBookmarkPracticeSetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> questionUuids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse() when $default != null:
return $default(_that.questionUuids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> questionUuids)  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse():
return $default(_that.questionUuids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> questionUuids)?  $default,) {final _that = this;
switch (_that) {
case _QuestionBookmarkPracticeSetResponse() when $default != null:
return $default(_that.questionUuids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionBookmarkPracticeSetResponse implements QuestionBookmarkPracticeSetResponse {
  const _QuestionBookmarkPracticeSetResponse({final  List<String> questionUuids = const []}): _questionUuids = questionUuids;
  factory _QuestionBookmarkPracticeSetResponse.fromJson(Map<String, dynamic> json) => _$QuestionBookmarkPracticeSetResponseFromJson(json);

 final  List<String> _questionUuids;
@override@JsonKey() List<String> get questionUuids {
  if (_questionUuids is EqualUnmodifiableListView) return _questionUuids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionUuids);
}


/// Create a copy of QuestionBookmarkPracticeSetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionBookmarkPracticeSetResponseCopyWith<_QuestionBookmarkPracticeSetResponse> get copyWith => __$QuestionBookmarkPracticeSetResponseCopyWithImpl<_QuestionBookmarkPracticeSetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionBookmarkPracticeSetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionBookmarkPracticeSetResponse&&const DeepCollectionEquality().equals(other._questionUuids, _questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questionUuids));

@override
String toString() {
  return 'QuestionBookmarkPracticeSetResponse(questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class _$QuestionBookmarkPracticeSetResponseCopyWith<$Res> implements $QuestionBookmarkPracticeSetResponseCopyWith<$Res> {
  factory _$QuestionBookmarkPracticeSetResponseCopyWith(_QuestionBookmarkPracticeSetResponse value, $Res Function(_QuestionBookmarkPracticeSetResponse) _then) = __$QuestionBookmarkPracticeSetResponseCopyWithImpl;
@override @useResult
$Res call({
 List<String> questionUuids
});




}
/// @nodoc
class __$QuestionBookmarkPracticeSetResponseCopyWithImpl<$Res>
    implements _$QuestionBookmarkPracticeSetResponseCopyWith<$Res> {
  __$QuestionBookmarkPracticeSetResponseCopyWithImpl(this._self, this._then);

  final _QuestionBookmarkPracticeSetResponse _self;
  final $Res Function(_QuestionBookmarkPracticeSetResponse) _then;

/// Create a copy of QuestionBookmarkPracticeSetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuids = null,}) {
  return _then(_QuestionBookmarkPracticeSetResponse(
questionUuids: null == questionUuids ? _self._questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on

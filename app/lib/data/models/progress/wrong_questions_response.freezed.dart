// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wrong_questions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WrongQuestionItem {

 String get questionUuid; String get stemPreview; String? get topicName; DateTime? get lastWrongAt;// 틀린 횟수 (구버전 서버면 0 > 표시 안 함, #1081)
 int get wrongCount;// 정리됨: 그 문제 최신 제출이 정답 (#1081)
 bool get isResolved;// 과목 (토픽 data_modeling 이면 1과목, #1081)
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject;
/// Create a copy of WrongQuestionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WrongQuestionItemCopyWith<WrongQuestionItem> get copyWith => _$WrongQuestionItemCopyWithImpl<WrongQuestionItem>(this as WrongQuestionItem, _$identity);

  /// Serializes this WrongQuestionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WrongQuestionItem&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.lastWrongAt, lastWrongAt) || other.lastWrongAt == lastWrongAt)&&(identical(other.wrongCount, wrongCount) || other.wrongCount == wrongCount)&&(identical(other.isResolved, isResolved) || other.isResolved == isResolved)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stemPreview,topicName,lastWrongAt,wrongCount,isResolved,subject);

@override
String toString() {
  return 'WrongQuestionItem(questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, lastWrongAt: $lastWrongAt, wrongCount: $wrongCount, isResolved: $isResolved, subject: $subject)';
}


}

/// @nodoc
abstract mixin class $WrongQuestionItemCopyWith<$Res>  {
  factory $WrongQuestionItemCopyWith(WrongQuestionItem value, $Res Function(WrongQuestionItem) _then) = _$WrongQuestionItemCopyWithImpl;
@useResult
$Res call({
 String questionUuid, String stemPreview, String? topicName, DateTime? lastWrongAt, int wrongCount, bool isResolved,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject
});




}
/// @nodoc
class _$WrongQuestionItemCopyWithImpl<$Res>
    implements $WrongQuestionItemCopyWith<$Res> {
  _$WrongQuestionItemCopyWithImpl(this._self, this._then);

  final WrongQuestionItem _self;
  final $Res Function(WrongQuestionItem) _then;

/// Create a copy of WrongQuestionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? lastWrongAt = freezed,Object? wrongCount = null,Object? isResolved = null,Object? subject = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,lastWrongAt: freezed == lastWrongAt ? _self.lastWrongAt : lastWrongAt // ignore: cast_nullable_to_non_nullable
as DateTime?,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,isResolved: null == isResolved ? _self.isResolved : isResolved // ignore: cast_nullable_to_non_nullable
as bool,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,
  ));
}

}


/// Adds pattern-matching-related methods to [WrongQuestionItem].
extension WrongQuestionItemPatterns on WrongQuestionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WrongQuestionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WrongQuestionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WrongQuestionItem value)  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WrongQuestionItem value)?  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  String stemPreview,  String? topicName,  DateTime? lastWrongAt,  int wrongCount,  bool isResolved, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WrongQuestionItem() when $default != null:
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.lastWrongAt,_that.wrongCount,_that.isResolved,_that.subject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  String stemPreview,  String? topicName,  DateTime? lastWrongAt,  int wrongCount,  bool isResolved, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject)  $default,) {final _that = this;
switch (_that) {
case _WrongQuestionItem():
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.lastWrongAt,_that.wrongCount,_that.isResolved,_that.subject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  String stemPreview,  String? topicName,  DateTime? lastWrongAt,  int wrongCount,  bool isResolved, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject)?  $default,) {final _that = this;
switch (_that) {
case _WrongQuestionItem() when $default != null:
return $default(_that.questionUuid,_that.stemPreview,_that.topicName,_that.lastWrongAt,_that.wrongCount,_that.isResolved,_that.subject);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WrongQuestionItem implements WrongQuestionItem {
  const _WrongQuestionItem({required this.questionUuid, required this.stemPreview, this.topicName, this.lastWrongAt, this.wrongCount = 0, this.isResolved = false, @JsonKey(unknownEnumValue: MockExamSubject.unknown) this.subject = MockExamSubject.unknown});
  factory _WrongQuestionItem.fromJson(Map<String, dynamic> json) => _$WrongQuestionItemFromJson(json);

@override final  String questionUuid;
@override final  String stemPreview;
@override final  String? topicName;
@override final  DateTime? lastWrongAt;
// 틀린 횟수 (구버전 서버면 0 > 표시 안 함, #1081)
@override@JsonKey() final  int wrongCount;
// 정리됨: 그 문제 최신 제출이 정답 (#1081)
@override@JsonKey() final  bool isResolved;
// 과목 (토픽 data_modeling 이면 1과목, #1081)
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;

/// Create a copy of WrongQuestionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WrongQuestionItemCopyWith<_WrongQuestionItem> get copyWith => __$WrongQuestionItemCopyWithImpl<_WrongQuestionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WrongQuestionItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WrongQuestionItem&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.lastWrongAt, lastWrongAt) || other.lastWrongAt == lastWrongAt)&&(identical(other.wrongCount, wrongCount) || other.wrongCount == wrongCount)&&(identical(other.isResolved, isResolved) || other.isResolved == isResolved)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,stemPreview,topicName,lastWrongAt,wrongCount,isResolved,subject);

@override
String toString() {
  return 'WrongQuestionItem(questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, lastWrongAt: $lastWrongAt, wrongCount: $wrongCount, isResolved: $isResolved, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$WrongQuestionItemCopyWith<$Res> implements $WrongQuestionItemCopyWith<$Res> {
  factory _$WrongQuestionItemCopyWith(_WrongQuestionItem value, $Res Function(_WrongQuestionItem) _then) = __$WrongQuestionItemCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, String stemPreview, String? topicName, DateTime? lastWrongAt, int wrongCount, bool isResolved,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject
});




}
/// @nodoc
class __$WrongQuestionItemCopyWithImpl<$Res>
    implements _$WrongQuestionItemCopyWith<$Res> {
  __$WrongQuestionItemCopyWithImpl(this._self, this._then);

  final _WrongQuestionItem _self;
  final $Res Function(_WrongQuestionItem) _then;

/// Create a copy of WrongQuestionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? lastWrongAt = freezed,Object? wrongCount = null,Object? isResolved = null,Object? subject = null,}) {
  return _then(_WrongQuestionItem(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,lastWrongAt: freezed == lastWrongAt ? _self.lastWrongAt : lastWrongAt // ignore: cast_nullable_to_non_nullable
as DateTime?,wrongCount: null == wrongCount ? _self.wrongCount : wrongCount // ignore: cast_nullable_to_non_nullable
as int,isResolved: null == isResolved ? _self.isResolved : isResolved // ignore: cast_nullable_to_non_nullable
as bool,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,
  ));
}


}


/// @nodoc
mixin _$WrongQuestionsResponse {

 List<WrongQuestionItem> get items; int get totalCount;
/// Create a copy of WrongQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WrongQuestionsResponseCopyWith<WrongQuestionsResponse> get copyWith => _$WrongQuestionsResponseCopyWithImpl<WrongQuestionsResponse>(this as WrongQuestionsResponse, _$identity);

  /// Serializes this WrongQuestionsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WrongQuestionsResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),totalCount);

@override
String toString() {
  return 'WrongQuestionsResponse(items: $items, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class $WrongQuestionsResponseCopyWith<$Res>  {
  factory $WrongQuestionsResponseCopyWith(WrongQuestionsResponse value, $Res Function(WrongQuestionsResponse) _then) = _$WrongQuestionsResponseCopyWithImpl;
@useResult
$Res call({
 List<WrongQuestionItem> items, int totalCount
});




}
/// @nodoc
class _$WrongQuestionsResponseCopyWithImpl<$Res>
    implements $WrongQuestionsResponseCopyWith<$Res> {
  _$WrongQuestionsResponseCopyWithImpl(this._self, this._then);

  final WrongQuestionsResponse _self;
  final $Res Function(WrongQuestionsResponse) _then;

/// Create a copy of WrongQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? totalCount = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WrongQuestionItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WrongQuestionsResponse].
extension WrongQuestionsResponsePatterns on WrongQuestionsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WrongQuestionsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WrongQuestionsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WrongQuestionsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WrongQuestionsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WrongQuestionItem> items,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WrongQuestionsResponse() when $default != null:
return $default(_that.items,_that.totalCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WrongQuestionItem> items,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _WrongQuestionsResponse():
return $default(_that.items,_that.totalCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WrongQuestionItem> items,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _WrongQuestionsResponse() when $default != null:
return $default(_that.items,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WrongQuestionsResponse implements WrongQuestionsResponse {
  const _WrongQuestionsResponse({final  List<WrongQuestionItem> items = const [], this.totalCount = 0}): _items = items;
  factory _WrongQuestionsResponse.fromJson(Map<String, dynamic> json) => _$WrongQuestionsResponseFromJson(json);

 final  List<WrongQuestionItem> _items;
@override@JsonKey() List<WrongQuestionItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalCount;

/// Create a copy of WrongQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WrongQuestionsResponseCopyWith<_WrongQuestionsResponse> get copyWith => __$WrongQuestionsResponseCopyWithImpl<_WrongQuestionsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WrongQuestionsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WrongQuestionsResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),totalCount);

@override
String toString() {
  return 'WrongQuestionsResponse(items: $items, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$WrongQuestionsResponseCopyWith<$Res> implements $WrongQuestionsResponseCopyWith<$Res> {
  factory _$WrongQuestionsResponseCopyWith(_WrongQuestionsResponse value, $Res Function(_WrongQuestionsResponse) _then) = __$WrongQuestionsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WrongQuestionItem> items, int totalCount
});




}
/// @nodoc
class __$WrongQuestionsResponseCopyWithImpl<$Res>
    implements _$WrongQuestionsResponseCopyWith<$Res> {
  __$WrongQuestionsResponseCopyWithImpl(this._self, this._then);

  final _WrongQuestionsResponse _self;
  final $Res Function(_WrongQuestionsResponse) _then;

/// Create a copy of WrongQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? totalCount = null,}) {
  return _then(_WrongQuestionsResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WrongQuestionItem>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WrongQuestionRetrySetResponse {

 List<String> get questionUuids;
/// Create a copy of WrongQuestionRetrySetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WrongQuestionRetrySetResponseCopyWith<WrongQuestionRetrySetResponse> get copyWith => _$WrongQuestionRetrySetResponseCopyWithImpl<WrongQuestionRetrySetResponse>(this as WrongQuestionRetrySetResponse, _$identity);

  /// Serializes this WrongQuestionRetrySetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WrongQuestionRetrySetResponse&&const DeepCollectionEquality().equals(other.questionUuids, questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(questionUuids));

@override
String toString() {
  return 'WrongQuestionRetrySetResponse(questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class $WrongQuestionRetrySetResponseCopyWith<$Res>  {
  factory $WrongQuestionRetrySetResponseCopyWith(WrongQuestionRetrySetResponse value, $Res Function(WrongQuestionRetrySetResponse) _then) = _$WrongQuestionRetrySetResponseCopyWithImpl;
@useResult
$Res call({
 List<String> questionUuids
});




}
/// @nodoc
class _$WrongQuestionRetrySetResponseCopyWithImpl<$Res>
    implements $WrongQuestionRetrySetResponseCopyWith<$Res> {
  _$WrongQuestionRetrySetResponseCopyWithImpl(this._self, this._then);

  final WrongQuestionRetrySetResponse _self;
  final $Res Function(WrongQuestionRetrySetResponse) _then;

/// Create a copy of WrongQuestionRetrySetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuids = null,}) {
  return _then(_self.copyWith(
questionUuids: null == questionUuids ? _self.questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WrongQuestionRetrySetResponse].
extension WrongQuestionRetrySetResponsePatterns on WrongQuestionRetrySetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WrongQuestionRetrySetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WrongQuestionRetrySetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WrongQuestionRetrySetResponse value)  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionRetrySetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WrongQuestionRetrySetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WrongQuestionRetrySetResponse() when $default != null:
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
case _WrongQuestionRetrySetResponse() when $default != null:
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
case _WrongQuestionRetrySetResponse():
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
case _WrongQuestionRetrySetResponse() when $default != null:
return $default(_that.questionUuids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WrongQuestionRetrySetResponse implements WrongQuestionRetrySetResponse {
  const _WrongQuestionRetrySetResponse({final  List<String> questionUuids = const []}): _questionUuids = questionUuids;
  factory _WrongQuestionRetrySetResponse.fromJson(Map<String, dynamic> json) => _$WrongQuestionRetrySetResponseFromJson(json);

 final  List<String> _questionUuids;
@override@JsonKey() List<String> get questionUuids {
  if (_questionUuids is EqualUnmodifiableListView) return _questionUuids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionUuids);
}


/// Create a copy of WrongQuestionRetrySetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WrongQuestionRetrySetResponseCopyWith<_WrongQuestionRetrySetResponse> get copyWith => __$WrongQuestionRetrySetResponseCopyWithImpl<_WrongQuestionRetrySetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WrongQuestionRetrySetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WrongQuestionRetrySetResponse&&const DeepCollectionEquality().equals(other._questionUuids, _questionUuids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questionUuids));

@override
String toString() {
  return 'WrongQuestionRetrySetResponse(questionUuids: $questionUuids)';
}


}

/// @nodoc
abstract mixin class _$WrongQuestionRetrySetResponseCopyWith<$Res> implements $WrongQuestionRetrySetResponseCopyWith<$Res> {
  factory _$WrongQuestionRetrySetResponseCopyWith(_WrongQuestionRetrySetResponse value, $Res Function(_WrongQuestionRetrySetResponse) _then) = __$WrongQuestionRetrySetResponseCopyWithImpl;
@override @useResult
$Res call({
 List<String> questionUuids
});




}
/// @nodoc
class __$WrongQuestionRetrySetResponseCopyWithImpl<$Res>
    implements _$WrongQuestionRetrySetResponseCopyWith<$Res> {
  __$WrongQuestionRetrySetResponseCopyWithImpl(this._self, this._then);

  final _WrongQuestionRetrySetResponse _self;
  final $Res Function(_WrongQuestionRetrySetResponse) _then;

/// Create a copy of WrongQuestionRetrySetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuids = null,}) {
  return _then(_WrongQuestionRetrySetResponse(
questionUuids: null == questionUuids ? _self._questionUuids : questionUuids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on

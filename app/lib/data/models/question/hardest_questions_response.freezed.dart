// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hardest_questions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HardestQuestionItem {

 int get rank; String get questionUuid; String get stemPreview; String? get topicName;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject;// 첫 제출 오답률 (%, 소수 1자리)
 double get wrongRatePercent;// 첫 제출 회원 수
 int get attemptCount;
/// Create a copy of HardestQuestionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HardestQuestionItemCopyWith<HardestQuestionItem> get copyWith => _$HardestQuestionItemCopyWithImpl<HardestQuestionItem>(this as HardestQuestionItem, _$identity);

  /// Serializes this HardestQuestionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HardestQuestionItem&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.wrongRatePercent, wrongRatePercent) || other.wrongRatePercent == wrongRatePercent)&&(identical(other.attemptCount, attemptCount) || other.attemptCount == attemptCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,questionUuid,stemPreview,topicName,subject,wrongRatePercent,attemptCount);

@override
String toString() {
  return 'HardestQuestionItem(rank: $rank, questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, subject: $subject, wrongRatePercent: $wrongRatePercent, attemptCount: $attemptCount)';
}


}

/// @nodoc
abstract mixin class $HardestQuestionItemCopyWith<$Res>  {
  factory $HardestQuestionItemCopyWith(HardestQuestionItem value, $Res Function(HardestQuestionItem) _then) = _$HardestQuestionItemCopyWithImpl;
@useResult
$Res call({
 int rank, String questionUuid, String stemPreview, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, double wrongRatePercent, int attemptCount
});




}
/// @nodoc
class _$HardestQuestionItemCopyWithImpl<$Res>
    implements $HardestQuestionItemCopyWith<$Res> {
  _$HardestQuestionItemCopyWithImpl(this._self, this._then);

  final HardestQuestionItem _self;
  final $Res Function(HardestQuestionItem) _then;

/// Create a copy of HardestQuestionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? subject = null,Object? wrongRatePercent = null,Object? attemptCount = null,}) {
  return _then(_self.copyWith(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,wrongRatePercent: null == wrongRatePercent ? _self.wrongRatePercent : wrongRatePercent // ignore: cast_nullable_to_non_nullable
as double,attemptCount: null == attemptCount ? _self.attemptCount : attemptCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HardestQuestionItem].
extension HardestQuestionItemPatterns on HardestQuestionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HardestQuestionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HardestQuestionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HardestQuestionItem value)  $default,){
final _that = this;
switch (_that) {
case _HardestQuestionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HardestQuestionItem value)?  $default,){
final _that = this;
switch (_that) {
case _HardestQuestionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  double wrongRatePercent,  int attemptCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HardestQuestionItem() when $default != null:
return $default(_that.rank,_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.wrongRatePercent,_that.attemptCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  double wrongRatePercent,  int attemptCount)  $default,) {final _that = this;
switch (_that) {
case _HardestQuestionItem():
return $default(_that.rank,_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.wrongRatePercent,_that.attemptCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  String questionUuid,  String stemPreview,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  double wrongRatePercent,  int attemptCount)?  $default,) {final _that = this;
switch (_that) {
case _HardestQuestionItem() when $default != null:
return $default(_that.rank,_that.questionUuid,_that.stemPreview,_that.topicName,_that.subject,_that.wrongRatePercent,_that.attemptCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HardestQuestionItem implements HardestQuestionItem {
  const _HardestQuestionItem({required this.rank, required this.questionUuid, required this.stemPreview, this.topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown) this.subject = MockExamSubject.unknown, this.wrongRatePercent = 0, this.attemptCount = 0});
  factory _HardestQuestionItem.fromJson(Map<String, dynamic> json) => _$HardestQuestionItemFromJson(json);

@override final  int rank;
@override final  String questionUuid;
@override final  String stemPreview;
@override final  String? topicName;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
// 첫 제출 오답률 (%, 소수 1자리)
@override@JsonKey() final  double wrongRatePercent;
// 첫 제출 회원 수
@override@JsonKey() final  int attemptCount;

/// Create a copy of HardestQuestionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HardestQuestionItemCopyWith<_HardestQuestionItem> get copyWith => __$HardestQuestionItemCopyWithImpl<_HardestQuestionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HardestQuestionItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HardestQuestionItem&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.stemPreview, stemPreview) || other.stemPreview == stemPreview)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.wrongRatePercent, wrongRatePercent) || other.wrongRatePercent == wrongRatePercent)&&(identical(other.attemptCount, attemptCount) || other.attemptCount == attemptCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,questionUuid,stemPreview,topicName,subject,wrongRatePercent,attemptCount);

@override
String toString() {
  return 'HardestQuestionItem(rank: $rank, questionUuid: $questionUuid, stemPreview: $stemPreview, topicName: $topicName, subject: $subject, wrongRatePercent: $wrongRatePercent, attemptCount: $attemptCount)';
}


}

/// @nodoc
abstract mixin class _$HardestQuestionItemCopyWith<$Res> implements $HardestQuestionItemCopyWith<$Res> {
  factory _$HardestQuestionItemCopyWith(_HardestQuestionItem value, $Res Function(_HardestQuestionItem) _then) = __$HardestQuestionItemCopyWithImpl;
@override @useResult
$Res call({
 int rank, String questionUuid, String stemPreview, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, double wrongRatePercent, int attemptCount
});




}
/// @nodoc
class __$HardestQuestionItemCopyWithImpl<$Res>
    implements _$HardestQuestionItemCopyWith<$Res> {
  __$HardestQuestionItemCopyWithImpl(this._self, this._then);

  final _HardestQuestionItem _self;
  final $Res Function(_HardestQuestionItem) _then;

/// Create a copy of HardestQuestionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? questionUuid = null,Object? stemPreview = null,Object? topicName = freezed,Object? subject = null,Object? wrongRatePercent = null,Object? attemptCount = null,}) {
  return _then(_HardestQuestionItem(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,stemPreview: null == stemPreview ? _self.stemPreview : stemPreview // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,wrongRatePercent: null == wrongRatePercent ? _self.wrongRatePercent : wrongRatePercent // ignore: cast_nullable_to_non_nullable
as double,attemptCount: null == attemptCount ? _self.attemptCount : attemptCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$HardestQuestionsResponse {

 List<HardestQuestionItem> get items; DateTime? get aggregatedAt;// 목록에 넣는 최소 첫 제출 회원 수
 int get minimumAttemptCount;
/// Create a copy of HardestQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HardestQuestionsResponseCopyWith<HardestQuestionsResponse> get copyWith => _$HardestQuestionsResponseCopyWithImpl<HardestQuestionsResponse>(this as HardestQuestionsResponse, _$identity);

  /// Serializes this HardestQuestionsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HardestQuestionsResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.aggregatedAt, aggregatedAt) || other.aggregatedAt == aggregatedAt)&&(identical(other.minimumAttemptCount, minimumAttemptCount) || other.minimumAttemptCount == minimumAttemptCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),aggregatedAt,minimumAttemptCount);

@override
String toString() {
  return 'HardestQuestionsResponse(items: $items, aggregatedAt: $aggregatedAt, minimumAttemptCount: $minimumAttemptCount)';
}


}

/// @nodoc
abstract mixin class $HardestQuestionsResponseCopyWith<$Res>  {
  factory $HardestQuestionsResponseCopyWith(HardestQuestionsResponse value, $Res Function(HardestQuestionsResponse) _then) = _$HardestQuestionsResponseCopyWithImpl;
@useResult
$Res call({
 List<HardestQuestionItem> items, DateTime? aggregatedAt, int minimumAttemptCount
});




}
/// @nodoc
class _$HardestQuestionsResponseCopyWithImpl<$Res>
    implements $HardestQuestionsResponseCopyWith<$Res> {
  _$HardestQuestionsResponseCopyWithImpl(this._self, this._then);

  final HardestQuestionsResponse _self;
  final $Res Function(HardestQuestionsResponse) _then;

/// Create a copy of HardestQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? aggregatedAt = freezed,Object? minimumAttemptCount = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<HardestQuestionItem>,aggregatedAt: freezed == aggregatedAt ? _self.aggregatedAt : aggregatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,minimumAttemptCount: null == minimumAttemptCount ? _self.minimumAttemptCount : minimumAttemptCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HardestQuestionsResponse].
extension HardestQuestionsResponsePatterns on HardestQuestionsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HardestQuestionsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HardestQuestionsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HardestQuestionsResponse value)  $default,){
final _that = this;
switch (_that) {
case _HardestQuestionsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HardestQuestionsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _HardestQuestionsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HardestQuestionItem> items,  DateTime? aggregatedAt,  int minimumAttemptCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HardestQuestionsResponse() when $default != null:
return $default(_that.items,_that.aggregatedAt,_that.minimumAttemptCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HardestQuestionItem> items,  DateTime? aggregatedAt,  int minimumAttemptCount)  $default,) {final _that = this;
switch (_that) {
case _HardestQuestionsResponse():
return $default(_that.items,_that.aggregatedAt,_that.minimumAttemptCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HardestQuestionItem> items,  DateTime? aggregatedAt,  int minimumAttemptCount)?  $default,) {final _that = this;
switch (_that) {
case _HardestQuestionsResponse() when $default != null:
return $default(_that.items,_that.aggregatedAt,_that.minimumAttemptCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HardestQuestionsResponse implements HardestQuestionsResponse {
  const _HardestQuestionsResponse({final  List<HardestQuestionItem> items = const [], this.aggregatedAt, this.minimumAttemptCount = 0}): _items = items;
  factory _HardestQuestionsResponse.fromJson(Map<String, dynamic> json) => _$HardestQuestionsResponseFromJson(json);

 final  List<HardestQuestionItem> _items;
@override@JsonKey() List<HardestQuestionItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  DateTime? aggregatedAt;
// 목록에 넣는 최소 첫 제출 회원 수
@override@JsonKey() final  int minimumAttemptCount;

/// Create a copy of HardestQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HardestQuestionsResponseCopyWith<_HardestQuestionsResponse> get copyWith => __$HardestQuestionsResponseCopyWithImpl<_HardestQuestionsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HardestQuestionsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HardestQuestionsResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.aggregatedAt, aggregatedAt) || other.aggregatedAt == aggregatedAt)&&(identical(other.minimumAttemptCount, minimumAttemptCount) || other.minimumAttemptCount == minimumAttemptCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),aggregatedAt,minimumAttemptCount);

@override
String toString() {
  return 'HardestQuestionsResponse(items: $items, aggregatedAt: $aggregatedAt, minimumAttemptCount: $minimumAttemptCount)';
}


}

/// @nodoc
abstract mixin class _$HardestQuestionsResponseCopyWith<$Res> implements $HardestQuestionsResponseCopyWith<$Res> {
  factory _$HardestQuestionsResponseCopyWith(_HardestQuestionsResponse value, $Res Function(_HardestQuestionsResponse) _then) = __$HardestQuestionsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<HardestQuestionItem> items, DateTime? aggregatedAt, int minimumAttemptCount
});




}
/// @nodoc
class __$HardestQuestionsResponseCopyWithImpl<$Res>
    implements _$HardestQuestionsResponseCopyWith<$Res> {
  __$HardestQuestionsResponseCopyWithImpl(this._self, this._then);

  final _HardestQuestionsResponse _self;
  final $Res Function(_HardestQuestionsResponse) _then;

/// Create a copy of HardestQuestionsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? aggregatedAt = freezed,Object? minimumAttemptCount = null,}) {
  return _then(_HardestQuestionsResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<HardestQuestionItem>,aggregatedAt: freezed == aggregatedAt ? _self.aggregatedAt : aggregatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,minimumAttemptCount: null == minimumAttemptCount ? _self.minimumAttemptCount : minimumAttemptCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

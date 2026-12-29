// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ox_quiz_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OxCardItem {

 String get cardKey; String get conceptUuid; String get conceptTitle; String get topicName; String get statement;// 정답 (true: O, false: X)
 bool get isTrue; String get reason;// 현재 Leitner 칸 (1~5), 처음 보는 카드면 null
 int? get box;
/// Create a copy of OxCardItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OxCardItemCopyWith<OxCardItem> get copyWith => _$OxCardItemCopyWithImpl<OxCardItem>(this as OxCardItem, _$identity);

  /// Serializes this OxCardItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OxCardItem&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.conceptTitle, conceptTitle) || other.conceptTitle == conceptTitle)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.statement, statement) || other.statement == statement)&&(identical(other.isTrue, isTrue) || other.isTrue == isTrue)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.box, box) || other.box == box));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,conceptUuid,conceptTitle,topicName,statement,isTrue,reason,box);

@override
String toString() {
  return 'OxCardItem(cardKey: $cardKey, conceptUuid: $conceptUuid, conceptTitle: $conceptTitle, topicName: $topicName, statement: $statement, isTrue: $isTrue, reason: $reason, box: $box)';
}


}

/// @nodoc
abstract mixin class $OxCardItemCopyWith<$Res>  {
  factory $OxCardItemCopyWith(OxCardItem value, $Res Function(OxCardItem) _then) = _$OxCardItemCopyWithImpl;
@useResult
$Res call({
 String cardKey, String conceptUuid, String conceptTitle, String topicName, String statement, bool isTrue, String reason, int? box
});




}
/// @nodoc
class _$OxCardItemCopyWithImpl<$Res>
    implements $OxCardItemCopyWith<$Res> {
  _$OxCardItemCopyWithImpl(this._self, this._then);

  final OxCardItem _self;
  final $Res Function(OxCardItem) _then;

/// Create a copy of OxCardItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardKey = null,Object? conceptUuid = null,Object? conceptTitle = null,Object? topicName = null,Object? statement = null,Object? isTrue = null,Object? reason = null,Object? box = freezed,}) {
  return _then(_self.copyWith(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,conceptTitle: null == conceptTitle ? _self.conceptTitle : conceptTitle // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,statement: null == statement ? _self.statement : statement // ignore: cast_nullable_to_non_nullable
as String,isTrue: null == isTrue ? _self.isTrue : isTrue // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,box: freezed == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OxCardItem].
extension OxCardItemPatterns on OxCardItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OxCardItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OxCardItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OxCardItem value)  $default,){
final _that = this;
switch (_that) {
case _OxCardItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OxCardItem value)?  $default,){
final _that = this;
switch (_that) {
case _OxCardItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cardKey,  String conceptUuid,  String conceptTitle,  String topicName,  String statement,  bool isTrue,  String reason,  int? box)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OxCardItem() when $default != null:
return $default(_that.cardKey,_that.conceptUuid,_that.conceptTitle,_that.topicName,_that.statement,_that.isTrue,_that.reason,_that.box);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cardKey,  String conceptUuid,  String conceptTitle,  String topicName,  String statement,  bool isTrue,  String reason,  int? box)  $default,) {final _that = this;
switch (_that) {
case _OxCardItem():
return $default(_that.cardKey,_that.conceptUuid,_that.conceptTitle,_that.topicName,_that.statement,_that.isTrue,_that.reason,_that.box);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cardKey,  String conceptUuid,  String conceptTitle,  String topicName,  String statement,  bool isTrue,  String reason,  int? box)?  $default,) {final _that = this;
switch (_that) {
case _OxCardItem() when $default != null:
return $default(_that.cardKey,_that.conceptUuid,_that.conceptTitle,_that.topicName,_that.statement,_that.isTrue,_that.reason,_that.box);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OxCardItem implements OxCardItem {
  const _OxCardItem({required this.cardKey, this.conceptUuid = '', this.conceptTitle = '', this.topicName = '', required this.statement, this.isTrue = false, this.reason = '', this.box});
  factory _OxCardItem.fromJson(Map<String, dynamic> json) => _$OxCardItemFromJson(json);

@override final  String cardKey;
@override@JsonKey() final  String conceptUuid;
@override@JsonKey() final  String conceptTitle;
@override@JsonKey() final  String topicName;
@override final  String statement;
// 정답 (true: O, false: X)
@override@JsonKey() final  bool isTrue;
@override@JsonKey() final  String reason;
// 현재 Leitner 칸 (1~5), 처음 보는 카드면 null
@override final  int? box;

/// Create a copy of OxCardItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OxCardItemCopyWith<_OxCardItem> get copyWith => __$OxCardItemCopyWithImpl<_OxCardItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OxCardItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OxCardItem&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.conceptUuid, conceptUuid) || other.conceptUuid == conceptUuid)&&(identical(other.conceptTitle, conceptTitle) || other.conceptTitle == conceptTitle)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.statement, statement) || other.statement == statement)&&(identical(other.isTrue, isTrue) || other.isTrue == isTrue)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.box, box) || other.box == box));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,conceptUuid,conceptTitle,topicName,statement,isTrue,reason,box);

@override
String toString() {
  return 'OxCardItem(cardKey: $cardKey, conceptUuid: $conceptUuid, conceptTitle: $conceptTitle, topicName: $topicName, statement: $statement, isTrue: $isTrue, reason: $reason, box: $box)';
}


}

/// @nodoc
abstract mixin class _$OxCardItemCopyWith<$Res> implements $OxCardItemCopyWith<$Res> {
  factory _$OxCardItemCopyWith(_OxCardItem value, $Res Function(_OxCardItem) _then) = __$OxCardItemCopyWithImpl;
@override @useResult
$Res call({
 String cardKey, String conceptUuid, String conceptTitle, String topicName, String statement, bool isTrue, String reason, int? box
});




}
/// @nodoc
class __$OxCardItemCopyWithImpl<$Res>
    implements _$OxCardItemCopyWith<$Res> {
  __$OxCardItemCopyWithImpl(this._self, this._then);

  final _OxCardItem _self;
  final $Res Function(_OxCardItem) _then;

/// Create a copy of OxCardItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardKey = null,Object? conceptUuid = null,Object? conceptTitle = null,Object? topicName = null,Object? statement = null,Object? isTrue = null,Object? reason = null,Object? box = freezed,}) {
  return _then(_OxCardItem(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,conceptUuid: null == conceptUuid ? _self.conceptUuid : conceptUuid // ignore: cast_nullable_to_non_nullable
as String,conceptTitle: null == conceptTitle ? _self.conceptTitle : conceptTitle // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,statement: null == statement ? _self.statement : statement // ignore: cast_nullable_to_non_nullable
as String,isTrue: null == isTrue ? _self.isTrue : isTrue // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,box: freezed == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$OxCardSetResponse {

 List<OxCardItem> get cards; int get dueCardCount; int get newCardCount;// 오늘 푼 카드 수 (같은 카드 여러 번은 1장)
 int get todayAnsweredCount; int get dailyGoalCount;// 잠긴 단원(무료)에 카드가 더 있음
 bool get hasLockedTopics;
/// Create a copy of OxCardSetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OxCardSetResponseCopyWith<OxCardSetResponse> get copyWith => _$OxCardSetResponseCopyWithImpl<OxCardSetResponse>(this as OxCardSetResponse, _$identity);

  /// Serializes this OxCardSetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OxCardSetResponse&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.dueCardCount, dueCardCount) || other.dueCardCount == dueCardCount)&&(identical(other.newCardCount, newCardCount) || other.newCardCount == newCardCount)&&(identical(other.todayAnsweredCount, todayAnsweredCount) || other.todayAnsweredCount == todayAnsweredCount)&&(identical(other.dailyGoalCount, dailyGoalCount) || other.dailyGoalCount == dailyGoalCount)&&(identical(other.hasLockedTopics, hasLockedTopics) || other.hasLockedTopics == hasLockedTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cards),dueCardCount,newCardCount,todayAnsweredCount,dailyGoalCount,hasLockedTopics);

@override
String toString() {
  return 'OxCardSetResponse(cards: $cards, dueCardCount: $dueCardCount, newCardCount: $newCardCount, todayAnsweredCount: $todayAnsweredCount, dailyGoalCount: $dailyGoalCount, hasLockedTopics: $hasLockedTopics)';
}


}

/// @nodoc
abstract mixin class $OxCardSetResponseCopyWith<$Res>  {
  factory $OxCardSetResponseCopyWith(OxCardSetResponse value, $Res Function(OxCardSetResponse) _then) = _$OxCardSetResponseCopyWithImpl;
@useResult
$Res call({
 List<OxCardItem> cards, int dueCardCount, int newCardCount, int todayAnsweredCount, int dailyGoalCount, bool hasLockedTopics
});




}
/// @nodoc
class _$OxCardSetResponseCopyWithImpl<$Res>
    implements $OxCardSetResponseCopyWith<$Res> {
  _$OxCardSetResponseCopyWithImpl(this._self, this._then);

  final OxCardSetResponse _self;
  final $Res Function(OxCardSetResponse) _then;

/// Create a copy of OxCardSetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cards = null,Object? dueCardCount = null,Object? newCardCount = null,Object? todayAnsweredCount = null,Object? dailyGoalCount = null,Object? hasLockedTopics = null,}) {
  return _then(_self.copyWith(
cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<OxCardItem>,dueCardCount: null == dueCardCount ? _self.dueCardCount : dueCardCount // ignore: cast_nullable_to_non_nullable
as int,newCardCount: null == newCardCount ? _self.newCardCount : newCardCount // ignore: cast_nullable_to_non_nullable
as int,todayAnsweredCount: null == todayAnsweredCount ? _self.todayAnsweredCount : todayAnsweredCount // ignore: cast_nullable_to_non_nullable
as int,dailyGoalCount: null == dailyGoalCount ? _self.dailyGoalCount : dailyGoalCount // ignore: cast_nullable_to_non_nullable
as int,hasLockedTopics: null == hasLockedTopics ? _self.hasLockedTopics : hasLockedTopics // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OxCardSetResponse].
extension OxCardSetResponsePatterns on OxCardSetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OxCardSetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OxCardSetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OxCardSetResponse value)  $default,){
final _that = this;
switch (_that) {
case _OxCardSetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OxCardSetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OxCardSetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OxCardItem> cards,  int dueCardCount,  int newCardCount,  int todayAnsweredCount,  int dailyGoalCount,  bool hasLockedTopics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OxCardSetResponse() when $default != null:
return $default(_that.cards,_that.dueCardCount,_that.newCardCount,_that.todayAnsweredCount,_that.dailyGoalCount,_that.hasLockedTopics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OxCardItem> cards,  int dueCardCount,  int newCardCount,  int todayAnsweredCount,  int dailyGoalCount,  bool hasLockedTopics)  $default,) {final _that = this;
switch (_that) {
case _OxCardSetResponse():
return $default(_that.cards,_that.dueCardCount,_that.newCardCount,_that.todayAnsweredCount,_that.dailyGoalCount,_that.hasLockedTopics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OxCardItem> cards,  int dueCardCount,  int newCardCount,  int todayAnsweredCount,  int dailyGoalCount,  bool hasLockedTopics)?  $default,) {final _that = this;
switch (_that) {
case _OxCardSetResponse() when $default != null:
return $default(_that.cards,_that.dueCardCount,_that.newCardCount,_that.todayAnsweredCount,_that.dailyGoalCount,_that.hasLockedTopics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OxCardSetResponse implements OxCardSetResponse {
  const _OxCardSetResponse({final  List<OxCardItem> cards = const [], this.dueCardCount = 0, this.newCardCount = 0, this.todayAnsweredCount = 0, this.dailyGoalCount = 0, this.hasLockedTopics = false}): _cards = cards;
  factory _OxCardSetResponse.fromJson(Map<String, dynamic> json) => _$OxCardSetResponseFromJson(json);

 final  List<OxCardItem> _cards;
@override@JsonKey() List<OxCardItem> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override@JsonKey() final  int dueCardCount;
@override@JsonKey() final  int newCardCount;
// 오늘 푼 카드 수 (같은 카드 여러 번은 1장)
@override@JsonKey() final  int todayAnsweredCount;
@override@JsonKey() final  int dailyGoalCount;
// 잠긴 단원(무료)에 카드가 더 있음
@override@JsonKey() final  bool hasLockedTopics;

/// Create a copy of OxCardSetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OxCardSetResponseCopyWith<_OxCardSetResponse> get copyWith => __$OxCardSetResponseCopyWithImpl<_OxCardSetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OxCardSetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OxCardSetResponse&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.dueCardCount, dueCardCount) || other.dueCardCount == dueCardCount)&&(identical(other.newCardCount, newCardCount) || other.newCardCount == newCardCount)&&(identical(other.todayAnsweredCount, todayAnsweredCount) || other.todayAnsweredCount == todayAnsweredCount)&&(identical(other.dailyGoalCount, dailyGoalCount) || other.dailyGoalCount == dailyGoalCount)&&(identical(other.hasLockedTopics, hasLockedTopics) || other.hasLockedTopics == hasLockedTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cards),dueCardCount,newCardCount,todayAnsweredCount,dailyGoalCount,hasLockedTopics);

@override
String toString() {
  return 'OxCardSetResponse(cards: $cards, dueCardCount: $dueCardCount, newCardCount: $newCardCount, todayAnsweredCount: $todayAnsweredCount, dailyGoalCount: $dailyGoalCount, hasLockedTopics: $hasLockedTopics)';
}


}

/// @nodoc
abstract mixin class _$OxCardSetResponseCopyWith<$Res> implements $OxCardSetResponseCopyWith<$Res> {
  factory _$OxCardSetResponseCopyWith(_OxCardSetResponse value, $Res Function(_OxCardSetResponse) _then) = __$OxCardSetResponseCopyWithImpl;
@override @useResult
$Res call({
 List<OxCardItem> cards, int dueCardCount, int newCardCount, int todayAnsweredCount, int dailyGoalCount, bool hasLockedTopics
});




}
/// @nodoc
class __$OxCardSetResponseCopyWithImpl<$Res>
    implements _$OxCardSetResponseCopyWith<$Res> {
  __$OxCardSetResponseCopyWithImpl(this._self, this._then);

  final _OxCardSetResponse _self;
  final $Res Function(_OxCardSetResponse) _then;

/// Create a copy of OxCardSetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cards = null,Object? dueCardCount = null,Object? newCardCount = null,Object? todayAnsweredCount = null,Object? dailyGoalCount = null,Object? hasLockedTopics = null,}) {
  return _then(_OxCardSetResponse(
cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<OxCardItem>,dueCardCount: null == dueCardCount ? _self.dueCardCount : dueCardCount // ignore: cast_nullable_to_non_nullable
as int,newCardCount: null == newCardCount ? _self.newCardCount : newCardCount // ignore: cast_nullable_to_non_nullable
as int,todayAnsweredCount: null == todayAnsweredCount ? _self.todayAnsweredCount : todayAnsweredCount // ignore: cast_nullable_to_non_nullable
as int,dailyGoalCount: null == dailyGoalCount ? _self.dailyGoalCount : dailyGoalCount // ignore: cast_nullable_to_non_nullable
as int,hasLockedTopics: null == hasLockedTopics ? _self.hasLockedTopics : hasLockedTopics // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OxAnswerRequest {

 String get cardKey; bool get isCorrect;
/// Create a copy of OxAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OxAnswerRequestCopyWith<OxAnswerRequest> get copyWith => _$OxAnswerRequestCopyWithImpl<OxAnswerRequest>(this as OxAnswerRequest, _$identity);

  /// Serializes this OxAnswerRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OxAnswerRequest&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,isCorrect);

@override
String toString() {
  return 'OxAnswerRequest(cardKey: $cardKey, isCorrect: $isCorrect)';
}


}

/// @nodoc
abstract mixin class $OxAnswerRequestCopyWith<$Res>  {
  factory $OxAnswerRequestCopyWith(OxAnswerRequest value, $Res Function(OxAnswerRequest) _then) = _$OxAnswerRequestCopyWithImpl;
@useResult
$Res call({
 String cardKey, bool isCorrect
});




}
/// @nodoc
class _$OxAnswerRequestCopyWithImpl<$Res>
    implements $OxAnswerRequestCopyWith<$Res> {
  _$OxAnswerRequestCopyWithImpl(this._self, this._then);

  final OxAnswerRequest _self;
  final $Res Function(OxAnswerRequest) _then;

/// Create a copy of OxAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardKey = null,Object? isCorrect = null,}) {
  return _then(_self.copyWith(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OxAnswerRequest].
extension OxAnswerRequestPatterns on OxAnswerRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OxAnswerRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OxAnswerRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OxAnswerRequest value)  $default,){
final _that = this;
switch (_that) {
case _OxAnswerRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OxAnswerRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OxAnswerRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cardKey,  bool isCorrect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OxAnswerRequest() when $default != null:
return $default(_that.cardKey,_that.isCorrect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cardKey,  bool isCorrect)  $default,) {final _that = this;
switch (_that) {
case _OxAnswerRequest():
return $default(_that.cardKey,_that.isCorrect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cardKey,  bool isCorrect)?  $default,) {final _that = this;
switch (_that) {
case _OxAnswerRequest() when $default != null:
return $default(_that.cardKey,_that.isCorrect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OxAnswerRequest implements OxAnswerRequest {
  const _OxAnswerRequest({required this.cardKey, required this.isCorrect});
  factory _OxAnswerRequest.fromJson(Map<String, dynamic> json) => _$OxAnswerRequestFromJson(json);

@override final  String cardKey;
@override final  bool isCorrect;

/// Create a copy of OxAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OxAnswerRequestCopyWith<_OxAnswerRequest> get copyWith => __$OxAnswerRequestCopyWithImpl<_OxAnswerRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OxAnswerRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OxAnswerRequest&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,isCorrect);

@override
String toString() {
  return 'OxAnswerRequest(cardKey: $cardKey, isCorrect: $isCorrect)';
}


}

/// @nodoc
abstract mixin class _$OxAnswerRequestCopyWith<$Res> implements $OxAnswerRequestCopyWith<$Res> {
  factory _$OxAnswerRequestCopyWith(_OxAnswerRequest value, $Res Function(_OxAnswerRequest) _then) = __$OxAnswerRequestCopyWithImpl;
@override @useResult
$Res call({
 String cardKey, bool isCorrect
});




}
/// @nodoc
class __$OxAnswerRequestCopyWithImpl<$Res>
    implements _$OxAnswerRequestCopyWith<$Res> {
  __$OxAnswerRequestCopyWithImpl(this._self, this._then);

  final _OxAnswerRequest _self;
  final $Res Function(_OxAnswerRequest) _then;

/// Create a copy of OxAnswerRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardKey = null,Object? isCorrect = null,}) {
  return _then(_OxAnswerRequest(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OxAnswerResponse {

 String get cardKey; int get box; DateTime? get nextReviewDate; int get correctStreak; int get todayAnsweredCount;
/// Create a copy of OxAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OxAnswerResponseCopyWith<OxAnswerResponse> get copyWith => _$OxAnswerResponseCopyWithImpl<OxAnswerResponse>(this as OxAnswerResponse, _$identity);

  /// Serializes this OxAnswerResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OxAnswerResponse&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.box, box) || other.box == box)&&(identical(other.nextReviewDate, nextReviewDate) || other.nextReviewDate == nextReviewDate)&&(identical(other.correctStreak, correctStreak) || other.correctStreak == correctStreak)&&(identical(other.todayAnsweredCount, todayAnsweredCount) || other.todayAnsweredCount == todayAnsweredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,box,nextReviewDate,correctStreak,todayAnsweredCount);

@override
String toString() {
  return 'OxAnswerResponse(cardKey: $cardKey, box: $box, nextReviewDate: $nextReviewDate, correctStreak: $correctStreak, todayAnsweredCount: $todayAnsweredCount)';
}


}

/// @nodoc
abstract mixin class $OxAnswerResponseCopyWith<$Res>  {
  factory $OxAnswerResponseCopyWith(OxAnswerResponse value, $Res Function(OxAnswerResponse) _then) = _$OxAnswerResponseCopyWithImpl;
@useResult
$Res call({
 String cardKey, int box, DateTime? nextReviewDate, int correctStreak, int todayAnsweredCount
});




}
/// @nodoc
class _$OxAnswerResponseCopyWithImpl<$Res>
    implements $OxAnswerResponseCopyWith<$Res> {
  _$OxAnswerResponseCopyWithImpl(this._self, this._then);

  final OxAnswerResponse _self;
  final $Res Function(OxAnswerResponse) _then;

/// Create a copy of OxAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardKey = null,Object? box = null,Object? nextReviewDate = freezed,Object? correctStreak = null,Object? todayAnsweredCount = null,}) {
  return _then(_self.copyWith(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as int,nextReviewDate: freezed == nextReviewDate ? _self.nextReviewDate : nextReviewDate // ignore: cast_nullable_to_non_nullable
as DateTime?,correctStreak: null == correctStreak ? _self.correctStreak : correctStreak // ignore: cast_nullable_to_non_nullable
as int,todayAnsweredCount: null == todayAnsweredCount ? _self.todayAnsweredCount : todayAnsweredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OxAnswerResponse].
extension OxAnswerResponsePatterns on OxAnswerResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OxAnswerResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OxAnswerResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OxAnswerResponse value)  $default,){
final _that = this;
switch (_that) {
case _OxAnswerResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OxAnswerResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OxAnswerResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cardKey,  int box,  DateTime? nextReviewDate,  int correctStreak,  int todayAnsweredCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OxAnswerResponse() when $default != null:
return $default(_that.cardKey,_that.box,_that.nextReviewDate,_that.correctStreak,_that.todayAnsweredCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cardKey,  int box,  DateTime? nextReviewDate,  int correctStreak,  int todayAnsweredCount)  $default,) {final _that = this;
switch (_that) {
case _OxAnswerResponse():
return $default(_that.cardKey,_that.box,_that.nextReviewDate,_that.correctStreak,_that.todayAnsweredCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cardKey,  int box,  DateTime? nextReviewDate,  int correctStreak,  int todayAnsweredCount)?  $default,) {final _that = this;
switch (_that) {
case _OxAnswerResponse() when $default != null:
return $default(_that.cardKey,_that.box,_that.nextReviewDate,_that.correctStreak,_that.todayAnsweredCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OxAnswerResponse implements OxAnswerResponse {
  const _OxAnswerResponse({required this.cardKey, this.box = 1, this.nextReviewDate, this.correctStreak = 0, this.todayAnsweredCount = 0});
  factory _OxAnswerResponse.fromJson(Map<String, dynamic> json) => _$OxAnswerResponseFromJson(json);

@override final  String cardKey;
@override@JsonKey() final  int box;
@override final  DateTime? nextReviewDate;
@override@JsonKey() final  int correctStreak;
@override@JsonKey() final  int todayAnsweredCount;

/// Create a copy of OxAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OxAnswerResponseCopyWith<_OxAnswerResponse> get copyWith => __$OxAnswerResponseCopyWithImpl<_OxAnswerResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OxAnswerResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OxAnswerResponse&&(identical(other.cardKey, cardKey) || other.cardKey == cardKey)&&(identical(other.box, box) || other.box == box)&&(identical(other.nextReviewDate, nextReviewDate) || other.nextReviewDate == nextReviewDate)&&(identical(other.correctStreak, correctStreak) || other.correctStreak == correctStreak)&&(identical(other.todayAnsweredCount, todayAnsweredCount) || other.todayAnsweredCount == todayAnsweredCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cardKey,box,nextReviewDate,correctStreak,todayAnsweredCount);

@override
String toString() {
  return 'OxAnswerResponse(cardKey: $cardKey, box: $box, nextReviewDate: $nextReviewDate, correctStreak: $correctStreak, todayAnsweredCount: $todayAnsweredCount)';
}


}

/// @nodoc
abstract mixin class _$OxAnswerResponseCopyWith<$Res> implements $OxAnswerResponseCopyWith<$Res> {
  factory _$OxAnswerResponseCopyWith(_OxAnswerResponse value, $Res Function(_OxAnswerResponse) _then) = __$OxAnswerResponseCopyWithImpl;
@override @useResult
$Res call({
 String cardKey, int box, DateTime? nextReviewDate, int correctStreak, int todayAnsweredCount
});




}
/// @nodoc
class __$OxAnswerResponseCopyWithImpl<$Res>
    implements _$OxAnswerResponseCopyWith<$Res> {
  __$OxAnswerResponseCopyWithImpl(this._self, this._then);

  final _OxAnswerResponse _self;
  final $Res Function(_OxAnswerResponse) _then;

/// Create a copy of OxAnswerResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardKey = null,Object? box = null,Object? nextReviewDate = freezed,Object? correctStreak = null,Object? todayAnsweredCount = null,}) {
  return _then(_OxAnswerResponse(
cardKey: null == cardKey ? _self.cardKey : cardKey // ignore: cast_nullable_to_non_nullable
as String,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as int,nextReviewDate: freezed == nextReviewDate ? _self.nextReviewDate : nextReviewDate // ignore: cast_nullable_to_non_nullable
as DateTime?,correctStreak: null == correctStreak ? _self.correctStreak : correctStreak // ignore: cast_nullable_to_non_nullable
as int,todayAnsweredCount: null == todayAnsweredCount ? _self.todayAnsweredCount : todayAnsweredCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_exam_sheet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MockExamSheetResponse {

 String get attemptUuid; String get roundUuid; int get roundNumber; String get title;@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus get status; int get remainingSeconds; List<MockExamSheetQuestion> get questions;
/// Create a copy of MockExamSheetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamSheetResponseCopyWith<MockExamSheetResponse> get copyWith => _$MockExamSheetResponseCopyWithImpl<MockExamSheetResponse>(this as MockExamSheetResponse, _$identity);

  /// Serializes this MockExamSheetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamSheetResponse&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&const DeepCollectionEquality().equals(other.questions, questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundUuid,roundNumber,title,status,remainingSeconds,const DeepCollectionEquality().hash(questions));

@override
String toString() {
  return 'MockExamSheetResponse(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, status: $status, remainingSeconds: $remainingSeconds, questions: $questions)';
}


}

/// @nodoc
abstract mixin class $MockExamSheetResponseCopyWith<$Res>  {
  factory $MockExamSheetResponseCopyWith(MockExamSheetResponse value, $Res Function(MockExamSheetResponse) _then) = _$MockExamSheetResponseCopyWithImpl;
@useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus status, int remainingSeconds, List<MockExamSheetQuestion> questions
});




}
/// @nodoc
class _$MockExamSheetResponseCopyWithImpl<$Res>
    implements $MockExamSheetResponseCopyWith<$Res> {
  _$MockExamSheetResponseCopyWithImpl(this._self, this._then);

  final MockExamSheetResponse _self;
  final $Res Function(MockExamSheetResponse) _then;

/// Create a copy of MockExamSheetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? status = null,Object? remainingSeconds = null,Object? questions = null,}) {
  return _then(_self.copyWith(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MockExamAttemptStatus,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<MockExamSheetQuestion>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamSheetResponse].
extension MockExamSheetResponsePatterns on MockExamSheetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamSheetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamSheetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamSheetResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamSheetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamSheetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamSheetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int remainingSeconds,  List<MockExamSheetQuestion> questions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamSheetResponse() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.status,_that.remainingSeconds,_that.questions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int remainingSeconds,  List<MockExamSheetQuestion> questions)  $default,) {final _that = this;
switch (_that) {
case _MockExamSheetResponse():
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.status,_that.remainingSeconds,_that.questions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown)  MockExamAttemptStatus status,  int remainingSeconds,  List<MockExamSheetQuestion> questions)?  $default,) {final _that = this;
switch (_that) {
case _MockExamSheetResponse() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.status,_that.remainingSeconds,_that.questions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamSheetResponse implements MockExamSheetResponse {
  const _MockExamSheetResponse({required this.attemptUuid, required this.roundUuid, required this.roundNumber, required this.title, @JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) required this.status, required this.remainingSeconds, final  List<MockExamSheetQuestion> questions = const []}): _questions = questions;
  factory _MockExamSheetResponse.fromJson(Map<String, dynamic> json) => _$MockExamSheetResponseFromJson(json);

@override final  String attemptUuid;
@override final  String roundUuid;
@override final  int roundNumber;
@override final  String title;
@override@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) final  MockExamAttemptStatus status;
@override final  int remainingSeconds;
 final  List<MockExamSheetQuestion> _questions;
@override@JsonKey() List<MockExamSheetQuestion> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}


/// Create a copy of MockExamSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamSheetResponseCopyWith<_MockExamSheetResponse> get copyWith => __$MockExamSheetResponseCopyWithImpl<_MockExamSheetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamSheetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamSheetResponse&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&const DeepCollectionEquality().equals(other._questions, _questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundUuid,roundNumber,title,status,remainingSeconds,const DeepCollectionEquality().hash(_questions));

@override
String toString() {
  return 'MockExamSheetResponse(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, status: $status, remainingSeconds: $remainingSeconds, questions: $questions)';
}


}

/// @nodoc
abstract mixin class _$MockExamSheetResponseCopyWith<$Res> implements $MockExamSheetResponseCopyWith<$Res> {
  factory _$MockExamSheetResponseCopyWith(_MockExamSheetResponse value, $Res Function(_MockExamSheetResponse) _then) = __$MockExamSheetResponseCopyWithImpl;
@override @useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamAttemptStatus.unknown) MockExamAttemptStatus status, int remainingSeconds, List<MockExamSheetQuestion> questions
});




}
/// @nodoc
class __$MockExamSheetResponseCopyWithImpl<$Res>
    implements _$MockExamSheetResponseCopyWith<$Res> {
  __$MockExamSheetResponseCopyWithImpl(this._self, this._then);

  final _MockExamSheetResponse _self;
  final $Res Function(_MockExamSheetResponse) _then;

/// Create a copy of MockExamSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? status = null,Object? remainingSeconds = null,Object? questions = null,}) {
  return _then(_MockExamSheetResponse(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MockExamAttemptStatus,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<MockExamSheetQuestion>,
  ));
}


}


/// @nodoc
mixin _$MockExamSheetQuestion {

 int get questionNumber;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; String? get topicName; String get stem;// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
 String? get figureSvg; String? get schemaDisplay; List<QuestionSchemaTable> get schemaTables; List<MockExamChoice> get choices; String? get selectedChoiceKey; bool get isFlagged;
/// Create a copy of MockExamSheetQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamSheetQuestionCopyWith<MockExamSheetQuestion> get copyWith => _$MockExamSheetQuestionCopyWithImpl<MockExamSheetQuestion>(this as MockExamSheetQuestion, _$identity);

  /// Serializes this MockExamSheetQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamSheetQuestion&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&const DeepCollectionEquality().equals(other.schemaTables, schemaTables)&&const DeepCollectionEquality().equals(other.choices, choices)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,topicName,stem,figureSvg,schemaDisplay,const DeepCollectionEquality().hash(schemaTables),const DeepCollectionEquality().hash(choices),selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamSheetQuestion(questionNumber: $questionNumber, subject: $subject, topicName: $topicName, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaTables: $schemaTables, choices: $choices, selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class $MockExamSheetQuestionCopyWith<$Res>  {
  factory $MockExamSheetQuestionCopyWith(MockExamSheetQuestion value, $Res Function(MockExamSheetQuestion) _then) = _$MockExamSheetQuestionCopyWithImpl;
@useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String? topicName, String stem, String? figureSvg, String? schemaDisplay, List<QuestionSchemaTable> schemaTables, List<MockExamChoice> choices, String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class _$MockExamSheetQuestionCopyWithImpl<$Res>
    implements $MockExamSheetQuestionCopyWith<$Res> {
  _$MockExamSheetQuestionCopyWithImpl(this._self, this._then);

  final MockExamSheetQuestion _self;
  final $Res Function(MockExamSheetQuestion) _then;

/// Create a copy of MockExamSheetQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNumber = null,Object? subject = null,Object? topicName = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaTables = null,Object? choices = null,Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_self.copyWith(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self.schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<MockExamChoice>,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamSheetQuestion].
extension MockExamSheetQuestionPatterns on MockExamSheetQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamSheetQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamSheetQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamSheetQuestion value)  $default,){
final _that = this;
switch (_that) {
case _MockExamSheetQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamSheetQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamSheetQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String? topicName,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  bool isFlagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamSheetQuestion() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.topicName,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String? topicName,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  bool isFlagged)  $default,) {final _that = this;
switch (_that) {
case _MockExamSheetQuestion():
return $default(_that.questionNumber,_that.subject,_that.topicName,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String? topicName,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  bool isFlagged)?  $default,) {final _that = this;
switch (_that) {
case _MockExamSheetQuestion() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.topicName,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.isFlagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamSheetQuestion implements MockExamSheetQuestion {
  const _MockExamSheetQuestion({required this.questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, this.topicName, required this.stem, this.figureSvg, this.schemaDisplay, final  List<QuestionSchemaTable> schemaTables = const [], final  List<MockExamChoice> choices = const [], this.selectedChoiceKey, this.isFlagged = false}): _schemaTables = schemaTables,_choices = choices;
  factory _MockExamSheetQuestion.fromJson(Map<String, dynamic> json) => _$MockExamSheetQuestionFromJson(json);

@override final  int questionNumber;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  String? topicName;
@override final  String stem;
// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
@override final  String? figureSvg;
@override final  String? schemaDisplay;
 final  List<QuestionSchemaTable> _schemaTables;
@override@JsonKey() List<QuestionSchemaTable> get schemaTables {
  if (_schemaTables is EqualUnmodifiableListView) return _schemaTables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schemaTables);
}

 final  List<MockExamChoice> _choices;
@override@JsonKey() List<MockExamChoice> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override final  String? selectedChoiceKey;
@override@JsonKey() final  bool isFlagged;

/// Create a copy of MockExamSheetQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamSheetQuestionCopyWith<_MockExamSheetQuestion> get copyWith => __$MockExamSheetQuestionCopyWithImpl<_MockExamSheetQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamSheetQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamSheetQuestion&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&const DeepCollectionEquality().equals(other._schemaTables, _schemaTables)&&const DeepCollectionEquality().equals(other._choices, _choices)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,topicName,stem,figureSvg,schemaDisplay,const DeepCollectionEquality().hash(_schemaTables),const DeepCollectionEquality().hash(_choices),selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamSheetQuestion(questionNumber: $questionNumber, subject: $subject, topicName: $topicName, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaTables: $schemaTables, choices: $choices, selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class _$MockExamSheetQuestionCopyWith<$Res> implements $MockExamSheetQuestionCopyWith<$Res> {
  factory _$MockExamSheetQuestionCopyWith(_MockExamSheetQuestion value, $Res Function(_MockExamSheetQuestion) _then) = __$MockExamSheetQuestionCopyWithImpl;
@override @useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String? topicName, String stem, String? figureSvg, String? schemaDisplay, List<QuestionSchemaTable> schemaTables, List<MockExamChoice> choices, String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class __$MockExamSheetQuestionCopyWithImpl<$Res>
    implements _$MockExamSheetQuestionCopyWith<$Res> {
  __$MockExamSheetQuestionCopyWithImpl(this._self, this._then);

  final _MockExamSheetQuestion _self;
  final $Res Function(_MockExamSheetQuestion) _then;

/// Create a copy of MockExamSheetQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNumber = null,Object? subject = null,Object? topicName = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaTables = null,Object? choices = null,Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_MockExamSheetQuestion(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self._schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<MockExamChoice>,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MockExamChoice {

 String get key; String get kind; String get body; bool? get isCorrect; String? get rationale;
/// Create a copy of MockExamChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamChoiceCopyWith<MockExamChoice> get copyWith => _$MockExamChoiceCopyWithImpl<MockExamChoice>(this as MockExamChoice, _$identity);

  /// Serializes this MockExamChoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamChoice&&(identical(other.key, key) || other.key == key)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.rationale, rationale) || other.rationale == rationale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,kind,body,isCorrect,rationale);

@override
String toString() {
  return 'MockExamChoice(key: $key, kind: $kind, body: $body, isCorrect: $isCorrect, rationale: $rationale)';
}


}

/// @nodoc
abstract mixin class $MockExamChoiceCopyWith<$Res>  {
  factory $MockExamChoiceCopyWith(MockExamChoice value, $Res Function(MockExamChoice) _then) = _$MockExamChoiceCopyWithImpl;
@useResult
$Res call({
 String key, String kind, String body, bool? isCorrect, String? rationale
});




}
/// @nodoc
class _$MockExamChoiceCopyWithImpl<$Res>
    implements $MockExamChoiceCopyWith<$Res> {
  _$MockExamChoiceCopyWithImpl(this._self, this._then);

  final MockExamChoice _self;
  final $Res Function(MockExamChoice) _then;

/// Create a copy of MockExamChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? kind = null,Object? body = null,Object? isCorrect = freezed,Object? rationale = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamChoice].
extension MockExamChoicePatterns on MockExamChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamChoice value)  $default,){
final _that = this;
switch (_that) {
case _MockExamChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamChoice value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamChoice() when $default != null:
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale)  $default,) {final _that = this;
switch (_that) {
case _MockExamChoice():
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String kind,  String body,  bool? isCorrect,  String? rationale)?  $default,) {final _that = this;
switch (_that) {
case _MockExamChoice() when $default != null:
return $default(_that.key,_that.kind,_that.body,_that.isCorrect,_that.rationale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamChoice implements MockExamChoice {
  const _MockExamChoice({required this.key, required this.kind, required this.body, this.isCorrect, this.rationale});
  factory _MockExamChoice.fromJson(Map<String, dynamic> json) => _$MockExamChoiceFromJson(json);

@override final  String key;
@override final  String kind;
@override final  String body;
@override final  bool? isCorrect;
@override final  String? rationale;

/// Create a copy of MockExamChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamChoiceCopyWith<_MockExamChoice> get copyWith => __$MockExamChoiceCopyWithImpl<_MockExamChoice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamChoiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamChoice&&(identical(other.key, key) || other.key == key)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.body, body) || other.body == body)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.rationale, rationale) || other.rationale == rationale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,kind,body,isCorrect,rationale);

@override
String toString() {
  return 'MockExamChoice(key: $key, kind: $kind, body: $body, isCorrect: $isCorrect, rationale: $rationale)';
}


}

/// @nodoc
abstract mixin class _$MockExamChoiceCopyWith<$Res> implements $MockExamChoiceCopyWith<$Res> {
  factory _$MockExamChoiceCopyWith(_MockExamChoice value, $Res Function(_MockExamChoice) _then) = __$MockExamChoiceCopyWithImpl;
@override @useResult
$Res call({
 String key, String kind, String body, bool? isCorrect, String? rationale
});




}
/// @nodoc
class __$MockExamChoiceCopyWithImpl<$Res>
    implements _$MockExamChoiceCopyWith<$Res> {
  __$MockExamChoiceCopyWithImpl(this._self, this._then);

  final _MockExamChoice _self;
  final $Res Function(_MockExamChoice) _then;

/// Create a copy of MockExamChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? kind = null,Object? body = null,Object? isCorrect = freezed,Object? rationale = freezed,}) {
  return _then(_MockExamChoice(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MockExamAnswerSaveRequest {

 String? get selectedChoiceKey; bool get isFlagged;
/// Create a copy of MockExamAnswerSaveRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamAnswerSaveRequestCopyWith<MockExamAnswerSaveRequest> get copyWith => _$MockExamAnswerSaveRequestCopyWithImpl<MockExamAnswerSaveRequest>(this as MockExamAnswerSaveRequest, _$identity);

  /// Serializes this MockExamAnswerSaveRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamAnswerSaveRequest&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamAnswerSaveRequest(selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class $MockExamAnswerSaveRequestCopyWith<$Res>  {
  factory $MockExamAnswerSaveRequestCopyWith(MockExamAnswerSaveRequest value, $Res Function(MockExamAnswerSaveRequest) _then) = _$MockExamAnswerSaveRequestCopyWithImpl;
@useResult
$Res call({
 String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class _$MockExamAnswerSaveRequestCopyWithImpl<$Res>
    implements $MockExamAnswerSaveRequestCopyWith<$Res> {
  _$MockExamAnswerSaveRequestCopyWithImpl(this._self, this._then);

  final MockExamAnswerSaveRequest _self;
  final $Res Function(MockExamAnswerSaveRequest) _then;

/// Create a copy of MockExamAnswerSaveRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_self.copyWith(
selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamAnswerSaveRequest].
extension MockExamAnswerSaveRequestPatterns on MockExamAnswerSaveRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamAnswerSaveRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamAnswerSaveRequest value)  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamAnswerSaveRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedChoiceKey,  bool isFlagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest() when $default != null:
return $default(_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedChoiceKey,  bool isFlagged)  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest():
return $default(_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedChoiceKey,  bool isFlagged)?  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveRequest() when $default != null:
return $default(_that.selectedChoiceKey,_that.isFlagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamAnswerSaveRequest implements MockExamAnswerSaveRequest {
  const _MockExamAnswerSaveRequest({this.selectedChoiceKey, required this.isFlagged});
  factory _MockExamAnswerSaveRequest.fromJson(Map<String, dynamic> json) => _$MockExamAnswerSaveRequestFromJson(json);

@override final  String? selectedChoiceKey;
@override final  bool isFlagged;

/// Create a copy of MockExamAnswerSaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamAnswerSaveRequestCopyWith<_MockExamAnswerSaveRequest> get copyWith => __$MockExamAnswerSaveRequestCopyWithImpl<_MockExamAnswerSaveRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamAnswerSaveRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamAnswerSaveRequest&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamAnswerSaveRequest(selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class _$MockExamAnswerSaveRequestCopyWith<$Res> implements $MockExamAnswerSaveRequestCopyWith<$Res> {
  factory _$MockExamAnswerSaveRequestCopyWith(_MockExamAnswerSaveRequest value, $Res Function(_MockExamAnswerSaveRequest) _then) = __$MockExamAnswerSaveRequestCopyWithImpl;
@override @useResult
$Res call({
 String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class __$MockExamAnswerSaveRequestCopyWithImpl<$Res>
    implements _$MockExamAnswerSaveRequestCopyWith<$Res> {
  __$MockExamAnswerSaveRequestCopyWithImpl(this._self, this._then);

  final _MockExamAnswerSaveRequest _self;
  final $Res Function(_MockExamAnswerSaveRequest) _then;

/// Create a copy of MockExamAnswerSaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_MockExamAnswerSaveRequest(
selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MockExamAnswerSaveResponse {

 int get questionNumber; int get remainingSeconds;
/// Create a copy of MockExamAnswerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamAnswerSaveResponseCopyWith<MockExamAnswerSaveResponse> get copyWith => _$MockExamAnswerSaveResponseCopyWithImpl<MockExamAnswerSaveResponse>(this as MockExamAnswerSaveResponse, _$identity);

  /// Serializes this MockExamAnswerSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamAnswerSaveResponse&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,remainingSeconds);

@override
String toString() {
  return 'MockExamAnswerSaveResponse(questionNumber: $questionNumber, remainingSeconds: $remainingSeconds)';
}


}

/// @nodoc
abstract mixin class $MockExamAnswerSaveResponseCopyWith<$Res>  {
  factory $MockExamAnswerSaveResponseCopyWith(MockExamAnswerSaveResponse value, $Res Function(MockExamAnswerSaveResponse) _then) = _$MockExamAnswerSaveResponseCopyWithImpl;
@useResult
$Res call({
 int questionNumber, int remainingSeconds
});




}
/// @nodoc
class _$MockExamAnswerSaveResponseCopyWithImpl<$Res>
    implements $MockExamAnswerSaveResponseCopyWith<$Res> {
  _$MockExamAnswerSaveResponseCopyWithImpl(this._self, this._then);

  final MockExamAnswerSaveResponse _self;
  final $Res Function(MockExamAnswerSaveResponse) _then;

/// Create a copy of MockExamAnswerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNumber = null,Object? remainingSeconds = null,}) {
  return _then(_self.copyWith(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamAnswerSaveResponse].
extension MockExamAnswerSaveResponsePatterns on MockExamAnswerSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamAnswerSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamAnswerSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamAnswerSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNumber,  int remainingSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse() when $default != null:
return $default(_that.questionNumber,_that.remainingSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNumber,  int remainingSeconds)  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse():
return $default(_that.questionNumber,_that.remainingSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNumber,  int remainingSeconds)?  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerSaveResponse() when $default != null:
return $default(_that.questionNumber,_that.remainingSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamAnswerSaveResponse implements MockExamAnswerSaveResponse {
  const _MockExamAnswerSaveResponse({required this.questionNumber, required this.remainingSeconds});
  factory _MockExamAnswerSaveResponse.fromJson(Map<String, dynamic> json) => _$MockExamAnswerSaveResponseFromJson(json);

@override final  int questionNumber;
@override final  int remainingSeconds;

/// Create a copy of MockExamAnswerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamAnswerSaveResponseCopyWith<_MockExamAnswerSaveResponse> get copyWith => __$MockExamAnswerSaveResponseCopyWithImpl<_MockExamAnswerSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamAnswerSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamAnswerSaveResponse&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,remainingSeconds);

@override
String toString() {
  return 'MockExamAnswerSaveResponse(questionNumber: $questionNumber, remainingSeconds: $remainingSeconds)';
}


}

/// @nodoc
abstract mixin class _$MockExamAnswerSaveResponseCopyWith<$Res> implements $MockExamAnswerSaveResponseCopyWith<$Res> {
  factory _$MockExamAnswerSaveResponseCopyWith(_MockExamAnswerSaveResponse value, $Res Function(_MockExamAnswerSaveResponse) _then) = __$MockExamAnswerSaveResponseCopyWithImpl;
@override @useResult
$Res call({
 int questionNumber, int remainingSeconds
});




}
/// @nodoc
class __$MockExamAnswerSaveResponseCopyWithImpl<$Res>
    implements _$MockExamAnswerSaveResponseCopyWith<$Res> {
  __$MockExamAnswerSaveResponseCopyWithImpl(this._self, this._then);

  final _MockExamAnswerSaveResponse _self;
  final $Res Function(_MockExamAnswerSaveResponse) _then;

/// Create a copy of MockExamAnswerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNumber = null,Object? remainingSeconds = null,}) {
  return _then(_MockExamAnswerSaveResponse(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MockExamSubmitRequest {

 List<MockExamAnswerEntry> get answers;
/// Create a copy of MockExamSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamSubmitRequestCopyWith<MockExamSubmitRequest> get copyWith => _$MockExamSubmitRequestCopyWithImpl<MockExamSubmitRequest>(this as MockExamSubmitRequest, _$identity);

  /// Serializes this MockExamSubmitRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamSubmitRequest&&const DeepCollectionEquality().equals(other.answers, answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(answers));

@override
String toString() {
  return 'MockExamSubmitRequest(answers: $answers)';
}


}

/// @nodoc
abstract mixin class $MockExamSubmitRequestCopyWith<$Res>  {
  factory $MockExamSubmitRequestCopyWith(MockExamSubmitRequest value, $Res Function(MockExamSubmitRequest) _then) = _$MockExamSubmitRequestCopyWithImpl;
@useResult
$Res call({
 List<MockExamAnswerEntry> answers
});




}
/// @nodoc
class _$MockExamSubmitRequestCopyWithImpl<$Res>
    implements $MockExamSubmitRequestCopyWith<$Res> {
  _$MockExamSubmitRequestCopyWithImpl(this._self, this._then);

  final MockExamSubmitRequest _self;
  final $Res Function(MockExamSubmitRequest) _then;

/// Create a copy of MockExamSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answers = null,}) {
  return _then(_self.copyWith(
answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<MockExamAnswerEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamSubmitRequest].
extension MockExamSubmitRequestPatterns on MockExamSubmitRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamSubmitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamSubmitRequest value)  $default,){
final _that = this;
switch (_that) {
case _MockExamSubmitRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamSubmitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MockExamAnswerEntry> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamSubmitRequest() when $default != null:
return $default(_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MockExamAnswerEntry> answers)  $default,) {final _that = this;
switch (_that) {
case _MockExamSubmitRequest():
return $default(_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MockExamAnswerEntry> answers)?  $default,) {final _that = this;
switch (_that) {
case _MockExamSubmitRequest() when $default != null:
return $default(_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamSubmitRequest implements MockExamSubmitRequest {
  const _MockExamSubmitRequest({final  List<MockExamAnswerEntry> answers = const []}): _answers = answers;
  factory _MockExamSubmitRequest.fromJson(Map<String, dynamic> json) => _$MockExamSubmitRequestFromJson(json);

 final  List<MockExamAnswerEntry> _answers;
@override@JsonKey() List<MockExamAnswerEntry> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of MockExamSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamSubmitRequestCopyWith<_MockExamSubmitRequest> get copyWith => __$MockExamSubmitRequestCopyWithImpl<_MockExamSubmitRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamSubmitRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamSubmitRequest&&const DeepCollectionEquality().equals(other._answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_answers));

@override
String toString() {
  return 'MockExamSubmitRequest(answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$MockExamSubmitRequestCopyWith<$Res> implements $MockExamSubmitRequestCopyWith<$Res> {
  factory _$MockExamSubmitRequestCopyWith(_MockExamSubmitRequest value, $Res Function(_MockExamSubmitRequest) _then) = __$MockExamSubmitRequestCopyWithImpl;
@override @useResult
$Res call({
 List<MockExamAnswerEntry> answers
});




}
/// @nodoc
class __$MockExamSubmitRequestCopyWithImpl<$Res>
    implements _$MockExamSubmitRequestCopyWith<$Res> {
  __$MockExamSubmitRequestCopyWithImpl(this._self, this._then);

  final _MockExamSubmitRequest _self;
  final $Res Function(_MockExamSubmitRequest) _then;

/// Create a copy of MockExamSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answers = null,}) {
  return _then(_MockExamSubmitRequest(
answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<MockExamAnswerEntry>,
  ));
}


}


/// @nodoc
mixin _$MockExamAnswerEntry {

 int get questionNumber; String? get selectedChoiceKey; bool get isFlagged;
/// Create a copy of MockExamAnswerEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamAnswerEntryCopyWith<MockExamAnswerEntry> get copyWith => _$MockExamAnswerEntryCopyWithImpl<MockExamAnswerEntry>(this as MockExamAnswerEntry, _$identity);

  /// Serializes this MockExamAnswerEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamAnswerEntry&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamAnswerEntry(questionNumber: $questionNumber, selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class $MockExamAnswerEntryCopyWith<$Res>  {
  factory $MockExamAnswerEntryCopyWith(MockExamAnswerEntry value, $Res Function(MockExamAnswerEntry) _then) = _$MockExamAnswerEntryCopyWithImpl;
@useResult
$Res call({
 int questionNumber, String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class _$MockExamAnswerEntryCopyWithImpl<$Res>
    implements $MockExamAnswerEntryCopyWith<$Res> {
  _$MockExamAnswerEntryCopyWithImpl(this._self, this._then);

  final MockExamAnswerEntry _self;
  final $Res Function(MockExamAnswerEntry) _then;

/// Create a copy of MockExamAnswerEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNumber = null,Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_self.copyWith(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamAnswerEntry].
extension MockExamAnswerEntryPatterns on MockExamAnswerEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamAnswerEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamAnswerEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamAnswerEntry value)  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamAnswerEntry value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamAnswerEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNumber,  String? selectedChoiceKey,  bool isFlagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamAnswerEntry() when $default != null:
return $default(_that.questionNumber,_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNumber,  String? selectedChoiceKey,  bool isFlagged)  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerEntry():
return $default(_that.questionNumber,_that.selectedChoiceKey,_that.isFlagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNumber,  String? selectedChoiceKey,  bool isFlagged)?  $default,) {final _that = this;
switch (_that) {
case _MockExamAnswerEntry() when $default != null:
return $default(_that.questionNumber,_that.selectedChoiceKey,_that.isFlagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamAnswerEntry implements MockExamAnswerEntry {
  const _MockExamAnswerEntry({required this.questionNumber, this.selectedChoiceKey, this.isFlagged = false});
  factory _MockExamAnswerEntry.fromJson(Map<String, dynamic> json) => _$MockExamAnswerEntryFromJson(json);

@override final  int questionNumber;
@override final  String? selectedChoiceKey;
@override@JsonKey() final  bool isFlagged;

/// Create a copy of MockExamAnswerEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamAnswerEntryCopyWith<_MockExamAnswerEntry> get copyWith => __$MockExamAnswerEntryCopyWithImpl<_MockExamAnswerEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamAnswerEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamAnswerEntry&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,selectedChoiceKey,isFlagged);

@override
String toString() {
  return 'MockExamAnswerEntry(questionNumber: $questionNumber, selectedChoiceKey: $selectedChoiceKey, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class _$MockExamAnswerEntryCopyWith<$Res> implements $MockExamAnswerEntryCopyWith<$Res> {
  factory _$MockExamAnswerEntryCopyWith(_MockExamAnswerEntry value, $Res Function(_MockExamAnswerEntry) _then) = __$MockExamAnswerEntryCopyWithImpl;
@override @useResult
$Res call({
 int questionNumber, String? selectedChoiceKey, bool isFlagged
});




}
/// @nodoc
class __$MockExamAnswerEntryCopyWithImpl<$Res>
    implements _$MockExamAnswerEntryCopyWith<$Res> {
  __$MockExamAnswerEntryCopyWithImpl(this._self, this._then);

  final _MockExamAnswerEntry _self;
  final $Res Function(_MockExamAnswerEntry) _then;

/// Create a copy of MockExamAnswerEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNumber = null,Object? selectedChoiceKey = freezed,Object? isFlagged = null,}) {
  return _then(_MockExamAnswerEntry(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

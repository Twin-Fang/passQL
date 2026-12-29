// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice_explanation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChoiceExplanation {

 String get selectedChoiceKey; String get correctChoiceKey; bool get isSelectedCorrect;// 서버가 choiceKey 로 조립한 판정. 화면은 표시 라벨(#512)로 다시 조립해서 씀
 String get verdict; String get correctReason; List<KeyConcept> get keyConcepts; List<String> get confusingPoints; List<ChoiceAnalysis> get choiceAnalyses; String get examTip;
/// Create a copy of ChoiceExplanation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceExplanationCopyWith<ChoiceExplanation> get copyWith => _$ChoiceExplanationCopyWithImpl<ChoiceExplanation>(this as ChoiceExplanation, _$identity);

  /// Serializes this ChoiceExplanation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceExplanation&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.correctChoiceKey, correctChoiceKey) || other.correctChoiceKey == correctChoiceKey)&&(identical(other.isSelectedCorrect, isSelectedCorrect) || other.isSelectedCorrect == isSelectedCorrect)&&(identical(other.verdict, verdict) || other.verdict == verdict)&&(identical(other.correctReason, correctReason) || other.correctReason == correctReason)&&const DeepCollectionEquality().equals(other.keyConcepts, keyConcepts)&&const DeepCollectionEquality().equals(other.confusingPoints, confusingPoints)&&const DeepCollectionEquality().equals(other.choiceAnalyses, choiceAnalyses)&&(identical(other.examTip, examTip) || other.examTip == examTip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,selectedChoiceKey,correctChoiceKey,isSelectedCorrect,verdict,correctReason,const DeepCollectionEquality().hash(keyConcepts),const DeepCollectionEquality().hash(confusingPoints),const DeepCollectionEquality().hash(choiceAnalyses),examTip);

@override
String toString() {
  return 'ChoiceExplanation(selectedChoiceKey: $selectedChoiceKey, correctChoiceKey: $correctChoiceKey, isSelectedCorrect: $isSelectedCorrect, verdict: $verdict, correctReason: $correctReason, keyConcepts: $keyConcepts, confusingPoints: $confusingPoints, choiceAnalyses: $choiceAnalyses, examTip: $examTip)';
}


}

/// @nodoc
abstract mixin class $ChoiceExplanationCopyWith<$Res>  {
  factory $ChoiceExplanationCopyWith(ChoiceExplanation value, $Res Function(ChoiceExplanation) _then) = _$ChoiceExplanationCopyWithImpl;
@useResult
$Res call({
 String selectedChoiceKey, String correctChoiceKey, bool isSelectedCorrect, String verdict, String correctReason, List<KeyConcept> keyConcepts, List<String> confusingPoints, List<ChoiceAnalysis> choiceAnalyses, String examTip
});




}
/// @nodoc
class _$ChoiceExplanationCopyWithImpl<$Res>
    implements $ChoiceExplanationCopyWith<$Res> {
  _$ChoiceExplanationCopyWithImpl(this._self, this._then);

  final ChoiceExplanation _self;
  final $Res Function(ChoiceExplanation) _then;

/// Create a copy of ChoiceExplanation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedChoiceKey = null,Object? correctChoiceKey = null,Object? isSelectedCorrect = null,Object? verdict = null,Object? correctReason = null,Object? keyConcepts = null,Object? confusingPoints = null,Object? choiceAnalyses = null,Object? examTip = null,}) {
  return _then(_self.copyWith(
selectedChoiceKey: null == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String,correctChoiceKey: null == correctChoiceKey ? _self.correctChoiceKey : correctChoiceKey // ignore: cast_nullable_to_non_nullable
as String,isSelectedCorrect: null == isSelectedCorrect ? _self.isSelectedCorrect : isSelectedCorrect // ignore: cast_nullable_to_non_nullable
as bool,verdict: null == verdict ? _self.verdict : verdict // ignore: cast_nullable_to_non_nullable
as String,correctReason: null == correctReason ? _self.correctReason : correctReason // ignore: cast_nullable_to_non_nullable
as String,keyConcepts: null == keyConcepts ? _self.keyConcepts : keyConcepts // ignore: cast_nullable_to_non_nullable
as List<KeyConcept>,confusingPoints: null == confusingPoints ? _self.confusingPoints : confusingPoints // ignore: cast_nullable_to_non_nullable
as List<String>,choiceAnalyses: null == choiceAnalyses ? _self.choiceAnalyses : choiceAnalyses // ignore: cast_nullable_to_non_nullable
as List<ChoiceAnalysis>,examTip: null == examTip ? _self.examTip : examTip // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChoiceExplanation].
extension ChoiceExplanationPatterns on ChoiceExplanation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceExplanation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceExplanation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceExplanation value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceExplanation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceExplanation value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceExplanation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String selectedChoiceKey,  String correctChoiceKey,  bool isSelectedCorrect,  String verdict,  String correctReason,  List<KeyConcept> keyConcepts,  List<String> confusingPoints,  List<ChoiceAnalysis> choiceAnalyses,  String examTip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChoiceExplanation() when $default != null:
return $default(_that.selectedChoiceKey,_that.correctChoiceKey,_that.isSelectedCorrect,_that.verdict,_that.correctReason,_that.keyConcepts,_that.confusingPoints,_that.choiceAnalyses,_that.examTip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String selectedChoiceKey,  String correctChoiceKey,  bool isSelectedCorrect,  String verdict,  String correctReason,  List<KeyConcept> keyConcepts,  List<String> confusingPoints,  List<ChoiceAnalysis> choiceAnalyses,  String examTip)  $default,) {final _that = this;
switch (_that) {
case _ChoiceExplanation():
return $default(_that.selectedChoiceKey,_that.correctChoiceKey,_that.isSelectedCorrect,_that.verdict,_that.correctReason,_that.keyConcepts,_that.confusingPoints,_that.choiceAnalyses,_that.examTip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String selectedChoiceKey,  String correctChoiceKey,  bool isSelectedCorrect,  String verdict,  String correctReason,  List<KeyConcept> keyConcepts,  List<String> confusingPoints,  List<ChoiceAnalysis> choiceAnalyses,  String examTip)?  $default,) {final _that = this;
switch (_that) {
case _ChoiceExplanation() when $default != null:
return $default(_that.selectedChoiceKey,_that.correctChoiceKey,_that.isSelectedCorrect,_that.verdict,_that.correctReason,_that.keyConcepts,_that.confusingPoints,_that.choiceAnalyses,_that.examTip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceExplanation implements ChoiceExplanation {
  const _ChoiceExplanation({this.selectedChoiceKey = '', this.correctChoiceKey = '', this.isSelectedCorrect = false, this.verdict = '', this.correctReason = '', final  List<KeyConcept> keyConcepts = const [], final  List<String> confusingPoints = const [], final  List<ChoiceAnalysis> choiceAnalyses = const [], this.examTip = ''}): _keyConcepts = keyConcepts,_confusingPoints = confusingPoints,_choiceAnalyses = choiceAnalyses;
  factory _ChoiceExplanation.fromJson(Map<String, dynamic> json) => _$ChoiceExplanationFromJson(json);

@override@JsonKey() final  String selectedChoiceKey;
@override@JsonKey() final  String correctChoiceKey;
@override@JsonKey() final  bool isSelectedCorrect;
// 서버가 choiceKey 로 조립한 판정. 화면은 표시 라벨(#512)로 다시 조립해서 씀
@override@JsonKey() final  String verdict;
@override@JsonKey() final  String correctReason;
 final  List<KeyConcept> _keyConcepts;
@override@JsonKey() List<KeyConcept> get keyConcepts {
  if (_keyConcepts is EqualUnmodifiableListView) return _keyConcepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyConcepts);
}

 final  List<String> _confusingPoints;
@override@JsonKey() List<String> get confusingPoints {
  if (_confusingPoints is EqualUnmodifiableListView) return _confusingPoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_confusingPoints);
}

 final  List<ChoiceAnalysis> _choiceAnalyses;
@override@JsonKey() List<ChoiceAnalysis> get choiceAnalyses {
  if (_choiceAnalyses is EqualUnmodifiableListView) return _choiceAnalyses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choiceAnalyses);
}

@override@JsonKey() final  String examTip;

/// Create a copy of ChoiceExplanation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceExplanationCopyWith<_ChoiceExplanation> get copyWith => __$ChoiceExplanationCopyWithImpl<_ChoiceExplanation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceExplanationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceExplanation&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.correctChoiceKey, correctChoiceKey) || other.correctChoiceKey == correctChoiceKey)&&(identical(other.isSelectedCorrect, isSelectedCorrect) || other.isSelectedCorrect == isSelectedCorrect)&&(identical(other.verdict, verdict) || other.verdict == verdict)&&(identical(other.correctReason, correctReason) || other.correctReason == correctReason)&&const DeepCollectionEquality().equals(other._keyConcepts, _keyConcepts)&&const DeepCollectionEquality().equals(other._confusingPoints, _confusingPoints)&&const DeepCollectionEquality().equals(other._choiceAnalyses, _choiceAnalyses)&&(identical(other.examTip, examTip) || other.examTip == examTip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,selectedChoiceKey,correctChoiceKey,isSelectedCorrect,verdict,correctReason,const DeepCollectionEquality().hash(_keyConcepts),const DeepCollectionEquality().hash(_confusingPoints),const DeepCollectionEquality().hash(_choiceAnalyses),examTip);

@override
String toString() {
  return 'ChoiceExplanation(selectedChoiceKey: $selectedChoiceKey, correctChoiceKey: $correctChoiceKey, isSelectedCorrect: $isSelectedCorrect, verdict: $verdict, correctReason: $correctReason, keyConcepts: $keyConcepts, confusingPoints: $confusingPoints, choiceAnalyses: $choiceAnalyses, examTip: $examTip)';
}


}

/// @nodoc
abstract mixin class _$ChoiceExplanationCopyWith<$Res> implements $ChoiceExplanationCopyWith<$Res> {
  factory _$ChoiceExplanationCopyWith(_ChoiceExplanation value, $Res Function(_ChoiceExplanation) _then) = __$ChoiceExplanationCopyWithImpl;
@override @useResult
$Res call({
 String selectedChoiceKey, String correctChoiceKey, bool isSelectedCorrect, String verdict, String correctReason, List<KeyConcept> keyConcepts, List<String> confusingPoints, List<ChoiceAnalysis> choiceAnalyses, String examTip
});




}
/// @nodoc
class __$ChoiceExplanationCopyWithImpl<$Res>
    implements _$ChoiceExplanationCopyWith<$Res> {
  __$ChoiceExplanationCopyWithImpl(this._self, this._then);

  final _ChoiceExplanation _self;
  final $Res Function(_ChoiceExplanation) _then;

/// Create a copy of ChoiceExplanation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedChoiceKey = null,Object? correctChoiceKey = null,Object? isSelectedCorrect = null,Object? verdict = null,Object? correctReason = null,Object? keyConcepts = null,Object? confusingPoints = null,Object? choiceAnalyses = null,Object? examTip = null,}) {
  return _then(_ChoiceExplanation(
selectedChoiceKey: null == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String,correctChoiceKey: null == correctChoiceKey ? _self.correctChoiceKey : correctChoiceKey // ignore: cast_nullable_to_non_nullable
as String,isSelectedCorrect: null == isSelectedCorrect ? _self.isSelectedCorrect : isSelectedCorrect // ignore: cast_nullable_to_non_nullable
as bool,verdict: null == verdict ? _self.verdict : verdict // ignore: cast_nullable_to_non_nullable
as String,correctReason: null == correctReason ? _self.correctReason : correctReason // ignore: cast_nullable_to_non_nullable
as String,keyConcepts: null == keyConcepts ? _self._keyConcepts : keyConcepts // ignore: cast_nullable_to_non_nullable
as List<KeyConcept>,confusingPoints: null == confusingPoints ? _self._confusingPoints : confusingPoints // ignore: cast_nullable_to_non_nullable
as List<String>,choiceAnalyses: null == choiceAnalyses ? _self._choiceAnalyses : choiceAnalyses // ignore: cast_nullable_to_non_nullable
as List<ChoiceAnalysis>,examTip: null == examTip ? _self.examTip : examTip // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$KeyConcept {

 String get name; String get description;
/// Create a copy of KeyConcept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyConceptCopyWith<KeyConcept> get copyWith => _$KeyConceptCopyWithImpl<KeyConcept>(this as KeyConcept, _$identity);

  /// Serializes this KeyConcept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyConcept&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'KeyConcept(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class $KeyConceptCopyWith<$Res>  {
  factory $KeyConceptCopyWith(KeyConcept value, $Res Function(KeyConcept) _then) = _$KeyConceptCopyWithImpl;
@useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class _$KeyConceptCopyWithImpl<$Res>
    implements $KeyConceptCopyWith<$Res> {
  _$KeyConceptCopyWithImpl(this._self, this._then);

  final KeyConcept _self;
  final $Res Function(KeyConcept) _then;

/// Create a copy of KeyConcept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyConcept].
extension KeyConceptPatterns on KeyConcept {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyConcept value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyConcept() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyConcept value)  $default,){
final _that = this;
switch (_that) {
case _KeyConcept():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyConcept value)?  $default,){
final _that = this;
switch (_that) {
case _KeyConcept() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyConcept() when $default != null:
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description)  $default,) {final _that = this;
switch (_that) {
case _KeyConcept():
return $default(_that.name,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description)?  $default,) {final _that = this;
switch (_that) {
case _KeyConcept() when $default != null:
return $default(_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KeyConcept implements KeyConcept {
  const _KeyConcept({this.name = '', this.description = ''});
  factory _KeyConcept.fromJson(Map<String, dynamic> json) => _$KeyConceptFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String description;

/// Create a copy of KeyConcept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyConceptCopyWith<_KeyConcept> get copyWith => __$KeyConceptCopyWithImpl<_KeyConcept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KeyConceptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyConcept&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description);

@override
String toString() {
  return 'KeyConcept(name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$KeyConceptCopyWith<$Res> implements $KeyConceptCopyWith<$Res> {
  factory _$KeyConceptCopyWith(_KeyConcept value, $Res Function(_KeyConcept) _then) = __$KeyConceptCopyWithImpl;
@override @useResult
$Res call({
 String name, String description
});




}
/// @nodoc
class __$KeyConceptCopyWithImpl<$Res>
    implements _$KeyConceptCopyWith<$Res> {
  __$KeyConceptCopyWithImpl(this._self, this._then);

  final _KeyConcept _self;
  final $Res Function(_KeyConcept) _then;

/// Create a copy of KeyConcept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,}) {
  return _then(_KeyConcept(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ChoiceAnalysis {

 String get choiceKey; bool get isCorrect; String get reason;
/// Create a copy of ChoiceAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceAnalysisCopyWith<ChoiceAnalysis> get copyWith => _$ChoiceAnalysisCopyWithImpl<ChoiceAnalysis>(this as ChoiceAnalysis, _$identity);

  /// Serializes this ChoiceAnalysis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceAnalysis&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey,isCorrect,reason);

@override
String toString() {
  return 'ChoiceAnalysis(choiceKey: $choiceKey, isCorrect: $isCorrect, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ChoiceAnalysisCopyWith<$Res>  {
  factory $ChoiceAnalysisCopyWith(ChoiceAnalysis value, $Res Function(ChoiceAnalysis) _then) = _$ChoiceAnalysisCopyWithImpl;
@useResult
$Res call({
 String choiceKey, bool isCorrect, String reason
});




}
/// @nodoc
class _$ChoiceAnalysisCopyWithImpl<$Res>
    implements $ChoiceAnalysisCopyWith<$Res> {
  _$ChoiceAnalysisCopyWithImpl(this._self, this._then);

  final ChoiceAnalysis _self;
  final $Res Function(ChoiceAnalysis) _then;

/// Create a copy of ChoiceAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceKey = null,Object? isCorrect = null,Object? reason = null,}) {
  return _then(_self.copyWith(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChoiceAnalysis].
extension ChoiceAnalysisPatterns on ChoiceAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String choiceKey,  bool isCorrect,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChoiceAnalysis() when $default != null:
return $default(_that.choiceKey,_that.isCorrect,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String choiceKey,  bool isCorrect,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ChoiceAnalysis():
return $default(_that.choiceKey,_that.isCorrect,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String choiceKey,  bool isCorrect,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ChoiceAnalysis() when $default != null:
return $default(_that.choiceKey,_that.isCorrect,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceAnalysis implements ChoiceAnalysis {
  const _ChoiceAnalysis({this.choiceKey = '', this.isCorrect = false, this.reason = ''});
  factory _ChoiceAnalysis.fromJson(Map<String, dynamic> json) => _$ChoiceAnalysisFromJson(json);

@override@JsonKey() final  String choiceKey;
@override@JsonKey() final  bool isCorrect;
@override@JsonKey() final  String reason;

/// Create a copy of ChoiceAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceAnalysisCopyWith<_ChoiceAnalysis> get copyWith => __$ChoiceAnalysisCopyWithImpl<_ChoiceAnalysis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceAnalysisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceAnalysis&&(identical(other.choiceKey, choiceKey) || other.choiceKey == choiceKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceKey,isCorrect,reason);

@override
String toString() {
  return 'ChoiceAnalysis(choiceKey: $choiceKey, isCorrect: $isCorrect, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ChoiceAnalysisCopyWith<$Res> implements $ChoiceAnalysisCopyWith<$Res> {
  factory _$ChoiceAnalysisCopyWith(_ChoiceAnalysis value, $Res Function(_ChoiceAnalysis) _then) = __$ChoiceAnalysisCopyWithImpl;
@override @useResult
$Res call({
 String choiceKey, bool isCorrect, String reason
});




}
/// @nodoc
class __$ChoiceAnalysisCopyWithImpl<$Res>
    implements _$ChoiceAnalysisCopyWith<$Res> {
  __$ChoiceAnalysisCopyWithImpl(this._self, this._then);

  final _ChoiceAnalysis _self;
  final $Res Function(_ChoiceAnalysis) _then;

/// Create a copy of ChoiceAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceKey = null,Object? isCorrect = null,Object? reason = null,}) {
  return _then(_ChoiceAnalysis(
choiceKey: null == choiceKey ? _self.choiceKey : choiceKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on

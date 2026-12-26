// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitResult {

 bool get isCorrect; String? get correctKey; String? get rationale; ExecuteResult? get selectedResult; ExecuteResult? get correctResult; String? get correctSql; String? get selectedSql;// 저장된 제출의 UUID. 문제 신고가 어떤 제출에 대한 것인지 가리킨다.
 String? get submissionUuid;// 고른 선택지의 미리 생성된 AI 해설 (있으면 해설 시트가 요청 없이 바로 보여 줌) (#496)
 String? get explanation;// 구조화 해설 (있으면 미리보기·전체 해설을 요청 없이 바로 표시, #521)
 ChoiceExplanation? get structuredExplanation;// 무료 응답에서 뺀 묶음 이름 (EXECUTION_RESULT, FULL_EXPLANATION), 없으면 빈 목록
 List<String> get lockedSections;// 무료 기본 해설: 정답 보기 저장 근거 (FULL_EXPLANATION 잠긴 응답만, #999)
 String? get basicExplanation;// 잠긴 상세 해설 구성: 섹션 종류·대략 글자 수 (FULL_EXPLANATION 잠긴 응답만, #999)
 ExplanationOutline? get lockedExplanationOutline;// 서버 응답이 아니라 앱이 제출 시점에 붙이는 값(신고 시 어떤 선택지 세트였는지 전달).
@JsonKey(includeFromJson: false, includeToJson: false) String? get choiceSetUuid;
/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitResultCopyWith<SubmitResult> get copyWith => _$SubmitResultCopyWithImpl<SubmitResult>(this as SubmitResult, _$identity);

  /// Serializes this SubmitResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitResult&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.correctKey, correctKey) || other.correctKey == correctKey)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.selectedResult, selectedResult) || other.selectedResult == selectedResult)&&(identical(other.correctResult, correctResult) || other.correctResult == correctResult)&&(identical(other.correctSql, correctSql) || other.correctSql == correctSql)&&(identical(other.selectedSql, selectedSql) || other.selectedSql == selectedSql)&&(identical(other.submissionUuid, submissionUuid) || other.submissionUuid == submissionUuid)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.structuredExplanation, structuredExplanation) || other.structuredExplanation == structuredExplanation)&&const DeepCollectionEquality().equals(other.lockedSections, lockedSections)&&(identical(other.basicExplanation, basicExplanation) || other.basicExplanation == basicExplanation)&&(identical(other.lockedExplanationOutline, lockedExplanationOutline) || other.lockedExplanationOutline == lockedExplanationOutline)&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isCorrect,correctKey,rationale,selectedResult,correctResult,correctSql,selectedSql,submissionUuid,explanation,structuredExplanation,const DeepCollectionEquality().hash(lockedSections),basicExplanation,lockedExplanationOutline,choiceSetUuid);

@override
String toString() {
  return 'SubmitResult(isCorrect: $isCorrect, correctKey: $correctKey, rationale: $rationale, selectedResult: $selectedResult, correctResult: $correctResult, correctSql: $correctSql, selectedSql: $selectedSql, submissionUuid: $submissionUuid, explanation: $explanation, structuredExplanation: $structuredExplanation, lockedSections: $lockedSections, basicExplanation: $basicExplanation, lockedExplanationOutline: $lockedExplanationOutline, choiceSetUuid: $choiceSetUuid)';
}


}

/// @nodoc
abstract mixin class $SubmitResultCopyWith<$Res>  {
  factory $SubmitResultCopyWith(SubmitResult value, $Res Function(SubmitResult) _then) = _$SubmitResultCopyWithImpl;
@useResult
$Res call({
 bool isCorrect, String? correctKey, String? rationale, ExecuteResult? selectedResult, ExecuteResult? correctResult, String? correctSql, String? selectedSql, String? submissionUuid, String? explanation, ChoiceExplanation? structuredExplanation, List<String> lockedSections, String? basicExplanation, ExplanationOutline? lockedExplanationOutline,@JsonKey(includeFromJson: false, includeToJson: false) String? choiceSetUuid
});


$ExecuteResultCopyWith<$Res>? get selectedResult;$ExecuteResultCopyWith<$Res>? get correctResult;$ChoiceExplanationCopyWith<$Res>? get structuredExplanation;$ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline;

}
/// @nodoc
class _$SubmitResultCopyWithImpl<$Res>
    implements $SubmitResultCopyWith<$Res> {
  _$SubmitResultCopyWithImpl(this._self, this._then);

  final SubmitResult _self;
  final $Res Function(SubmitResult) _then;

/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isCorrect = null,Object? correctKey = freezed,Object? rationale = freezed,Object? selectedResult = freezed,Object? correctResult = freezed,Object? correctSql = freezed,Object? selectedSql = freezed,Object? submissionUuid = freezed,Object? explanation = freezed,Object? structuredExplanation = freezed,Object? lockedSections = null,Object? basicExplanation = freezed,Object? lockedExplanationOutline = freezed,Object? choiceSetUuid = freezed,}) {
  return _then(_self.copyWith(
isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,correctKey: freezed == correctKey ? _self.correctKey : correctKey // ignore: cast_nullable_to_non_nullable
as String?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,selectedResult: freezed == selectedResult ? _self.selectedResult : selectedResult // ignore: cast_nullable_to_non_nullable
as ExecuteResult?,correctResult: freezed == correctResult ? _self.correctResult : correctResult // ignore: cast_nullable_to_non_nullable
as ExecuteResult?,correctSql: freezed == correctSql ? _self.correctSql : correctSql // ignore: cast_nullable_to_non_nullable
as String?,selectedSql: freezed == selectedSql ? _self.selectedSql : selectedSql // ignore: cast_nullable_to_non_nullable
as String?,submissionUuid: freezed == submissionUuid ? _self.submissionUuid : submissionUuid // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,structuredExplanation: freezed == structuredExplanation ? _self.structuredExplanation : structuredExplanation // ignore: cast_nullable_to_non_nullable
as ChoiceExplanation?,lockedSections: null == lockedSections ? _self.lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,basicExplanation: freezed == basicExplanation ? _self.basicExplanation : basicExplanation // ignore: cast_nullable_to_non_nullable
as String?,lockedExplanationOutline: freezed == lockedExplanationOutline ? _self.lockedExplanationOutline : lockedExplanationOutline // ignore: cast_nullable_to_non_nullable
as ExplanationOutline?,choiceSetUuid: freezed == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteResultCopyWith<$Res>? get selectedResult {
    if (_self.selectedResult == null) {
    return null;
  }

  return $ExecuteResultCopyWith<$Res>(_self.selectedResult!, (value) {
    return _then(_self.copyWith(selectedResult: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteResultCopyWith<$Res>? get correctResult {
    if (_self.correctResult == null) {
    return null;
  }

  return $ExecuteResultCopyWith<$Res>(_self.correctResult!, (value) {
    return _then(_self.copyWith(correctResult: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChoiceExplanationCopyWith<$Res>? get structuredExplanation {
    if (_self.structuredExplanation == null) {
    return null;
  }

  return $ChoiceExplanationCopyWith<$Res>(_self.structuredExplanation!, (value) {
    return _then(_self.copyWith(structuredExplanation: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline {
    if (_self.lockedExplanationOutline == null) {
    return null;
  }

  return $ExplanationOutlineCopyWith<$Res>(_self.lockedExplanationOutline!, (value) {
    return _then(_self.copyWith(lockedExplanationOutline: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubmitResult].
extension SubmitResultPatterns on SubmitResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitResult value)  $default,){
final _that = this;
switch (_that) {
case _SubmitResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitResult value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isCorrect,  String? correctKey,  String? rationale,  ExecuteResult? selectedResult,  ExecuteResult? correctResult,  String? correctSql,  String? selectedSql,  String? submissionUuid,  String? explanation,  ChoiceExplanation? structuredExplanation,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline, @JsonKey(includeFromJson: false, includeToJson: false)  String? choiceSetUuid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitResult() when $default != null:
return $default(_that.isCorrect,_that.correctKey,_that.rationale,_that.selectedResult,_that.correctResult,_that.correctSql,_that.selectedSql,_that.submissionUuid,_that.explanation,_that.structuredExplanation,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline,_that.choiceSetUuid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isCorrect,  String? correctKey,  String? rationale,  ExecuteResult? selectedResult,  ExecuteResult? correctResult,  String? correctSql,  String? selectedSql,  String? submissionUuid,  String? explanation,  ChoiceExplanation? structuredExplanation,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline, @JsonKey(includeFromJson: false, includeToJson: false)  String? choiceSetUuid)  $default,) {final _that = this;
switch (_that) {
case _SubmitResult():
return $default(_that.isCorrect,_that.correctKey,_that.rationale,_that.selectedResult,_that.correctResult,_that.correctSql,_that.selectedSql,_that.submissionUuid,_that.explanation,_that.structuredExplanation,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline,_that.choiceSetUuid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isCorrect,  String? correctKey,  String? rationale,  ExecuteResult? selectedResult,  ExecuteResult? correctResult,  String? correctSql,  String? selectedSql,  String? submissionUuid,  String? explanation,  ChoiceExplanation? structuredExplanation,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline, @JsonKey(includeFromJson: false, includeToJson: false)  String? choiceSetUuid)?  $default,) {final _that = this;
switch (_that) {
case _SubmitResult() when $default != null:
return $default(_that.isCorrect,_that.correctKey,_that.rationale,_that.selectedResult,_that.correctResult,_that.correctSql,_that.selectedSql,_that.submissionUuid,_that.explanation,_that.structuredExplanation,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline,_that.choiceSetUuid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubmitResult implements SubmitResult {
  const _SubmitResult({required this.isCorrect, this.correctKey, this.rationale, this.selectedResult, this.correctResult, this.correctSql, this.selectedSql, this.submissionUuid, this.explanation, this.structuredExplanation, final  List<String> lockedSections = const [], this.basicExplanation, this.lockedExplanationOutline, @JsonKey(includeFromJson: false, includeToJson: false) this.choiceSetUuid}): _lockedSections = lockedSections;
  factory _SubmitResult.fromJson(Map<String, dynamic> json) => _$SubmitResultFromJson(json);

@override final  bool isCorrect;
@override final  String? correctKey;
@override final  String? rationale;
@override final  ExecuteResult? selectedResult;
@override final  ExecuteResult? correctResult;
@override final  String? correctSql;
@override final  String? selectedSql;
// 저장된 제출의 UUID. 문제 신고가 어떤 제출에 대한 것인지 가리킨다.
@override final  String? submissionUuid;
// 고른 선택지의 미리 생성된 AI 해설 (있으면 해설 시트가 요청 없이 바로 보여 줌) (#496)
@override final  String? explanation;
// 구조화 해설 (있으면 미리보기·전체 해설을 요청 없이 바로 표시, #521)
@override final  ChoiceExplanation? structuredExplanation;
// 무료 응답에서 뺀 묶음 이름 (EXECUTION_RESULT, FULL_EXPLANATION), 없으면 빈 목록
 final  List<String> _lockedSections;
// 무료 응답에서 뺀 묶음 이름 (EXECUTION_RESULT, FULL_EXPLANATION), 없으면 빈 목록
@override@JsonKey() List<String> get lockedSections {
  if (_lockedSections is EqualUnmodifiableListView) return _lockedSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lockedSections);
}

// 무료 기본 해설: 정답 보기 저장 근거 (FULL_EXPLANATION 잠긴 응답만, #999)
@override final  String? basicExplanation;
// 잠긴 상세 해설 구성: 섹션 종류·대략 글자 수 (FULL_EXPLANATION 잠긴 응답만, #999)
@override final  ExplanationOutline? lockedExplanationOutline;
// 서버 응답이 아니라 앱이 제출 시점에 붙이는 값(신고 시 어떤 선택지 세트였는지 전달).
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? choiceSetUuid;

/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitResultCopyWith<_SubmitResult> get copyWith => __$SubmitResultCopyWithImpl<_SubmitResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitResult&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.correctKey, correctKey) || other.correctKey == correctKey)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.selectedResult, selectedResult) || other.selectedResult == selectedResult)&&(identical(other.correctResult, correctResult) || other.correctResult == correctResult)&&(identical(other.correctSql, correctSql) || other.correctSql == correctSql)&&(identical(other.selectedSql, selectedSql) || other.selectedSql == selectedSql)&&(identical(other.submissionUuid, submissionUuid) || other.submissionUuid == submissionUuid)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.structuredExplanation, structuredExplanation) || other.structuredExplanation == structuredExplanation)&&const DeepCollectionEquality().equals(other._lockedSections, _lockedSections)&&(identical(other.basicExplanation, basicExplanation) || other.basicExplanation == basicExplanation)&&(identical(other.lockedExplanationOutline, lockedExplanationOutline) || other.lockedExplanationOutline == lockedExplanationOutline)&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isCorrect,correctKey,rationale,selectedResult,correctResult,correctSql,selectedSql,submissionUuid,explanation,structuredExplanation,const DeepCollectionEquality().hash(_lockedSections),basicExplanation,lockedExplanationOutline,choiceSetUuid);

@override
String toString() {
  return 'SubmitResult(isCorrect: $isCorrect, correctKey: $correctKey, rationale: $rationale, selectedResult: $selectedResult, correctResult: $correctResult, correctSql: $correctSql, selectedSql: $selectedSql, submissionUuid: $submissionUuid, explanation: $explanation, structuredExplanation: $structuredExplanation, lockedSections: $lockedSections, basicExplanation: $basicExplanation, lockedExplanationOutline: $lockedExplanationOutline, choiceSetUuid: $choiceSetUuid)';
}


}

/// @nodoc
abstract mixin class _$SubmitResultCopyWith<$Res> implements $SubmitResultCopyWith<$Res> {
  factory _$SubmitResultCopyWith(_SubmitResult value, $Res Function(_SubmitResult) _then) = __$SubmitResultCopyWithImpl;
@override @useResult
$Res call({
 bool isCorrect, String? correctKey, String? rationale, ExecuteResult? selectedResult, ExecuteResult? correctResult, String? correctSql, String? selectedSql, String? submissionUuid, String? explanation, ChoiceExplanation? structuredExplanation, List<String> lockedSections, String? basicExplanation, ExplanationOutline? lockedExplanationOutline,@JsonKey(includeFromJson: false, includeToJson: false) String? choiceSetUuid
});


@override $ExecuteResultCopyWith<$Res>? get selectedResult;@override $ExecuteResultCopyWith<$Res>? get correctResult;@override $ChoiceExplanationCopyWith<$Res>? get structuredExplanation;@override $ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline;

}
/// @nodoc
class __$SubmitResultCopyWithImpl<$Res>
    implements _$SubmitResultCopyWith<$Res> {
  __$SubmitResultCopyWithImpl(this._self, this._then);

  final _SubmitResult _self;
  final $Res Function(_SubmitResult) _then;

/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isCorrect = null,Object? correctKey = freezed,Object? rationale = freezed,Object? selectedResult = freezed,Object? correctResult = freezed,Object? correctSql = freezed,Object? selectedSql = freezed,Object? submissionUuid = freezed,Object? explanation = freezed,Object? structuredExplanation = freezed,Object? lockedSections = null,Object? basicExplanation = freezed,Object? lockedExplanationOutline = freezed,Object? choiceSetUuid = freezed,}) {
  return _then(_SubmitResult(
isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,correctKey: freezed == correctKey ? _self.correctKey : correctKey // ignore: cast_nullable_to_non_nullable
as String?,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,selectedResult: freezed == selectedResult ? _self.selectedResult : selectedResult // ignore: cast_nullable_to_non_nullable
as ExecuteResult?,correctResult: freezed == correctResult ? _self.correctResult : correctResult // ignore: cast_nullable_to_non_nullable
as ExecuteResult?,correctSql: freezed == correctSql ? _self.correctSql : correctSql // ignore: cast_nullable_to_non_nullable
as String?,selectedSql: freezed == selectedSql ? _self.selectedSql : selectedSql // ignore: cast_nullable_to_non_nullable
as String?,submissionUuid: freezed == submissionUuid ? _self.submissionUuid : submissionUuid // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,structuredExplanation: freezed == structuredExplanation ? _self.structuredExplanation : structuredExplanation // ignore: cast_nullable_to_non_nullable
as ChoiceExplanation?,lockedSections: null == lockedSections ? _self._lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,basicExplanation: freezed == basicExplanation ? _self.basicExplanation : basicExplanation // ignore: cast_nullable_to_non_nullable
as String?,lockedExplanationOutline: freezed == lockedExplanationOutline ? _self.lockedExplanationOutline : lockedExplanationOutline // ignore: cast_nullable_to_non_nullable
as ExplanationOutline?,choiceSetUuid: freezed == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteResultCopyWith<$Res>? get selectedResult {
    if (_self.selectedResult == null) {
    return null;
  }

  return $ExecuteResultCopyWith<$Res>(_self.selectedResult!, (value) {
    return _then(_self.copyWith(selectedResult: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExecuteResultCopyWith<$Res>? get correctResult {
    if (_self.correctResult == null) {
    return null;
  }

  return $ExecuteResultCopyWith<$Res>(_self.correctResult!, (value) {
    return _then(_self.copyWith(correctResult: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChoiceExplanationCopyWith<$Res>? get structuredExplanation {
    if (_self.structuredExplanation == null) {
    return null;
  }

  return $ChoiceExplanationCopyWith<$Res>(_self.structuredExplanation!, (value) {
    return _then(_self.copyWith(structuredExplanation: value));
  });
}/// Create a copy of SubmitResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline {
    if (_self.lockedExplanationOutline == null) {
    return null;
  }

  return $ExplanationOutlineCopyWith<$Res>(_self.lockedExplanationOutline!, (value) {
    return _then(_self.copyWith(lockedExplanationOutline: value));
  });
}
}

// dart format on

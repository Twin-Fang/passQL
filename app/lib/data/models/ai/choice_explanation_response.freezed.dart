// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice_explanation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChoiceExplanationResponse {

 String get choiceSetUuid; String get selectedChoiceKey;// 서버에 상태가 추가돼도 깨지지 않게 모르는 값은 실패로 봄
@JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed) ChoiceExplanationStatus get status;// READY 의 구조화 해설 (고정 세트·옛 해설이면 null)
 ChoiceExplanation? get explanation;// 마크다운 해설: READY 는 항상, GENERATING·FAILED 는 옛 해설 있으면 임시 표시용
 String? get text;// GENERATING 일 때 다시 조회할 간격
 int? get retryAfterMilliseconds; int? get promptVersion;// 무료 응답에서 뺀 묶음 이름 (FULL_EXPLANATION), 없으면 빈 목록
 List<String> get lockedSections;// 무료 기본 해설·잠긴 상세 해설 구성 (FULL_EXPLANATION 잠긴 응답만, #999)
 String? get basicExplanation; ExplanationOutline? get lockedExplanationOutline;
/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoiceExplanationResponseCopyWith<ChoiceExplanationResponse> get copyWith => _$ChoiceExplanationResponseCopyWithImpl<ChoiceExplanationResponse>(this as ChoiceExplanationResponse, _$identity);

  /// Serializes this ChoiceExplanationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoiceExplanationResponse&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.status, status) || other.status == status)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.text, text) || other.text == text)&&(identical(other.retryAfterMilliseconds, retryAfterMilliseconds) || other.retryAfterMilliseconds == retryAfterMilliseconds)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion)&&const DeepCollectionEquality().equals(other.lockedSections, lockedSections)&&(identical(other.basicExplanation, basicExplanation) || other.basicExplanation == basicExplanation)&&(identical(other.lockedExplanationOutline, lockedExplanationOutline) || other.lockedExplanationOutline == lockedExplanationOutline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceSetUuid,selectedChoiceKey,status,explanation,text,retryAfterMilliseconds,promptVersion,const DeepCollectionEquality().hash(lockedSections),basicExplanation,lockedExplanationOutline);

@override
String toString() {
  return 'ChoiceExplanationResponse(choiceSetUuid: $choiceSetUuid, selectedChoiceKey: $selectedChoiceKey, status: $status, explanation: $explanation, text: $text, retryAfterMilliseconds: $retryAfterMilliseconds, promptVersion: $promptVersion, lockedSections: $lockedSections, basicExplanation: $basicExplanation, lockedExplanationOutline: $lockedExplanationOutline)';
}


}

/// @nodoc
abstract mixin class $ChoiceExplanationResponseCopyWith<$Res>  {
  factory $ChoiceExplanationResponseCopyWith(ChoiceExplanationResponse value, $Res Function(ChoiceExplanationResponse) _then) = _$ChoiceExplanationResponseCopyWithImpl;
@useResult
$Res call({
 String choiceSetUuid, String selectedChoiceKey,@JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed) ChoiceExplanationStatus status, ChoiceExplanation? explanation, String? text, int? retryAfterMilliseconds, int? promptVersion, List<String> lockedSections, String? basicExplanation, ExplanationOutline? lockedExplanationOutline
});


$ChoiceExplanationCopyWith<$Res>? get explanation;$ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline;

}
/// @nodoc
class _$ChoiceExplanationResponseCopyWithImpl<$Res>
    implements $ChoiceExplanationResponseCopyWith<$Res> {
  _$ChoiceExplanationResponseCopyWithImpl(this._self, this._then);

  final ChoiceExplanationResponse _self;
  final $Res Function(ChoiceExplanationResponse) _then;

/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? choiceSetUuid = null,Object? selectedChoiceKey = null,Object? status = null,Object? explanation = freezed,Object? text = freezed,Object? retryAfterMilliseconds = freezed,Object? promptVersion = freezed,Object? lockedSections = null,Object? basicExplanation = freezed,Object? lockedExplanationOutline = freezed,}) {
  return _then(_self.copyWith(
choiceSetUuid: null == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String,selectedChoiceKey: null == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChoiceExplanationStatus,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as ChoiceExplanation?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,retryAfterMilliseconds: freezed == retryAfterMilliseconds ? _self.retryAfterMilliseconds : retryAfterMilliseconds // ignore: cast_nullable_to_non_nullable
as int?,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as int?,lockedSections: null == lockedSections ? _self.lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,basicExplanation: freezed == basicExplanation ? _self.basicExplanation : basicExplanation // ignore: cast_nullable_to_non_nullable
as String?,lockedExplanationOutline: freezed == lockedExplanationOutline ? _self.lockedExplanationOutline : lockedExplanationOutline // ignore: cast_nullable_to_non_nullable
as ExplanationOutline?,
  ));
}
/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChoiceExplanationCopyWith<$Res>? get explanation {
    if (_self.explanation == null) {
    return null;
  }

  return $ChoiceExplanationCopyWith<$Res>(_self.explanation!, (value) {
    return _then(_self.copyWith(explanation: value));
  });
}/// Create a copy of ChoiceExplanationResponse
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


/// Adds pattern-matching-related methods to [ChoiceExplanationResponse].
extension ChoiceExplanationResponsePatterns on ChoiceExplanationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChoiceExplanationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChoiceExplanationResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChoiceExplanationResponse value)  $default,){
final _that = this;
switch (_that) {
case _ChoiceExplanationResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChoiceExplanationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ChoiceExplanationResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String choiceSetUuid,  String selectedChoiceKey, @JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed)  ChoiceExplanationStatus status,  ChoiceExplanation? explanation,  String? text,  int? retryAfterMilliseconds,  int? promptVersion,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChoiceExplanationResponse() when $default != null:
return $default(_that.choiceSetUuid,_that.selectedChoiceKey,_that.status,_that.explanation,_that.text,_that.retryAfterMilliseconds,_that.promptVersion,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String choiceSetUuid,  String selectedChoiceKey, @JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed)  ChoiceExplanationStatus status,  ChoiceExplanation? explanation,  String? text,  int? retryAfterMilliseconds,  int? promptVersion,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline)  $default,) {final _that = this;
switch (_that) {
case _ChoiceExplanationResponse():
return $default(_that.choiceSetUuid,_that.selectedChoiceKey,_that.status,_that.explanation,_that.text,_that.retryAfterMilliseconds,_that.promptVersion,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String choiceSetUuid,  String selectedChoiceKey, @JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed)  ChoiceExplanationStatus status,  ChoiceExplanation? explanation,  String? text,  int? retryAfterMilliseconds,  int? promptVersion,  List<String> lockedSections,  String? basicExplanation,  ExplanationOutline? lockedExplanationOutline)?  $default,) {final _that = this;
switch (_that) {
case _ChoiceExplanationResponse() when $default != null:
return $default(_that.choiceSetUuid,_that.selectedChoiceKey,_that.status,_that.explanation,_that.text,_that.retryAfterMilliseconds,_that.promptVersion,_that.lockedSections,_that.basicExplanation,_that.lockedExplanationOutline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChoiceExplanationResponse implements ChoiceExplanationResponse {
  const _ChoiceExplanationResponse({this.choiceSetUuid = '', this.selectedChoiceKey = '', @JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed) this.status = ChoiceExplanationStatus.failed, this.explanation, this.text, this.retryAfterMilliseconds, this.promptVersion, final  List<String> lockedSections = const [], this.basicExplanation, this.lockedExplanationOutline}): _lockedSections = lockedSections;
  factory _ChoiceExplanationResponse.fromJson(Map<String, dynamic> json) => _$ChoiceExplanationResponseFromJson(json);

@override@JsonKey() final  String choiceSetUuid;
@override@JsonKey() final  String selectedChoiceKey;
// 서버에 상태가 추가돼도 깨지지 않게 모르는 값은 실패로 봄
@override@JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed) final  ChoiceExplanationStatus status;
// READY 의 구조화 해설 (고정 세트·옛 해설이면 null)
@override final  ChoiceExplanation? explanation;
// 마크다운 해설: READY 는 항상, GENERATING·FAILED 는 옛 해설 있으면 임시 표시용
@override final  String? text;
// GENERATING 일 때 다시 조회할 간격
@override final  int? retryAfterMilliseconds;
@override final  int? promptVersion;
// 무료 응답에서 뺀 묶음 이름 (FULL_EXPLANATION), 없으면 빈 목록
 final  List<String> _lockedSections;
// 무료 응답에서 뺀 묶음 이름 (FULL_EXPLANATION), 없으면 빈 목록
@override@JsonKey() List<String> get lockedSections {
  if (_lockedSections is EqualUnmodifiableListView) return _lockedSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lockedSections);
}

// 무료 기본 해설·잠긴 상세 해설 구성 (FULL_EXPLANATION 잠긴 응답만, #999)
@override final  String? basicExplanation;
@override final  ExplanationOutline? lockedExplanationOutline;

/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChoiceExplanationResponseCopyWith<_ChoiceExplanationResponse> get copyWith => __$ChoiceExplanationResponseCopyWithImpl<_ChoiceExplanationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChoiceExplanationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChoiceExplanationResponse&&(identical(other.choiceSetUuid, choiceSetUuid) || other.choiceSetUuid == choiceSetUuid)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.status, status) || other.status == status)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.text, text) || other.text == text)&&(identical(other.retryAfterMilliseconds, retryAfterMilliseconds) || other.retryAfterMilliseconds == retryAfterMilliseconds)&&(identical(other.promptVersion, promptVersion) || other.promptVersion == promptVersion)&&const DeepCollectionEquality().equals(other._lockedSections, _lockedSections)&&(identical(other.basicExplanation, basicExplanation) || other.basicExplanation == basicExplanation)&&(identical(other.lockedExplanationOutline, lockedExplanationOutline) || other.lockedExplanationOutline == lockedExplanationOutline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,choiceSetUuid,selectedChoiceKey,status,explanation,text,retryAfterMilliseconds,promptVersion,const DeepCollectionEquality().hash(_lockedSections),basicExplanation,lockedExplanationOutline);

@override
String toString() {
  return 'ChoiceExplanationResponse(choiceSetUuid: $choiceSetUuid, selectedChoiceKey: $selectedChoiceKey, status: $status, explanation: $explanation, text: $text, retryAfterMilliseconds: $retryAfterMilliseconds, promptVersion: $promptVersion, lockedSections: $lockedSections, basicExplanation: $basicExplanation, lockedExplanationOutline: $lockedExplanationOutline)';
}


}

/// @nodoc
abstract mixin class _$ChoiceExplanationResponseCopyWith<$Res> implements $ChoiceExplanationResponseCopyWith<$Res> {
  factory _$ChoiceExplanationResponseCopyWith(_ChoiceExplanationResponse value, $Res Function(_ChoiceExplanationResponse) _then) = __$ChoiceExplanationResponseCopyWithImpl;
@override @useResult
$Res call({
 String choiceSetUuid, String selectedChoiceKey,@JsonKey(unknownEnumValue: ChoiceExplanationStatus.failed) ChoiceExplanationStatus status, ChoiceExplanation? explanation, String? text, int? retryAfterMilliseconds, int? promptVersion, List<String> lockedSections, String? basicExplanation, ExplanationOutline? lockedExplanationOutline
});


@override $ChoiceExplanationCopyWith<$Res>? get explanation;@override $ExplanationOutlineCopyWith<$Res>? get lockedExplanationOutline;

}
/// @nodoc
class __$ChoiceExplanationResponseCopyWithImpl<$Res>
    implements _$ChoiceExplanationResponseCopyWith<$Res> {
  __$ChoiceExplanationResponseCopyWithImpl(this._self, this._then);

  final _ChoiceExplanationResponse _self;
  final $Res Function(_ChoiceExplanationResponse) _then;

/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? choiceSetUuid = null,Object? selectedChoiceKey = null,Object? status = null,Object? explanation = freezed,Object? text = freezed,Object? retryAfterMilliseconds = freezed,Object? promptVersion = freezed,Object? lockedSections = null,Object? basicExplanation = freezed,Object? lockedExplanationOutline = freezed,}) {
  return _then(_ChoiceExplanationResponse(
choiceSetUuid: null == choiceSetUuid ? _self.choiceSetUuid : choiceSetUuid // ignore: cast_nullable_to_non_nullable
as String,selectedChoiceKey: null == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChoiceExplanationStatus,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as ChoiceExplanation?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,retryAfterMilliseconds: freezed == retryAfterMilliseconds ? _self.retryAfterMilliseconds : retryAfterMilliseconds // ignore: cast_nullable_to_non_nullable
as int?,promptVersion: freezed == promptVersion ? _self.promptVersion : promptVersion // ignore: cast_nullable_to_non_nullable
as int?,lockedSections: null == lockedSections ? _self._lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,basicExplanation: freezed == basicExplanation ? _self.basicExplanation : basicExplanation // ignore: cast_nullable_to_non_nullable
as String?,lockedExplanationOutline: freezed == lockedExplanationOutline ? _self.lockedExplanationOutline : lockedExplanationOutline // ignore: cast_nullable_to_non_nullable
as ExplanationOutline?,
  ));
}

/// Create a copy of ChoiceExplanationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChoiceExplanationCopyWith<$Res>? get explanation {
    if (_self.explanation == null) {
    return null;
  }

  return $ChoiceExplanationCopyWith<$Res>(_self.explanation!, (value) {
    return _then(_self.copyWith(explanation: value));
  });
}/// Create a copy of ChoiceExplanationResponse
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

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_stats_analysis.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AiStatsAnalysis {

 String get headline; List<AiAnalysisFinding> get findings;// 이번 주 정답률 변화 한 줄 (비교할 기록 없으면 null)
 String? get trend; AiAnalysisStrength? get strength; List<AiAnalysisAction> get actions;// 판정 기간 표기 (예: 최근 90일 기준, 옛 서버면 빈 값)
 String get periodLabel; AiExamForecast? get forecast;// 예상 점수 근거 부족 안내 (예: 1과목 2문제 더 풀면 예상 점수를 알려 드려요)
 String? get forecastHint; AiRepeatedWrong? get repeatedWrong; AiAnalysisReadiness? get readiness;// 모두 안정권일 때 다음 목표 한 줄
 String? get nextGoal;// 점수 올리기 좋은 영역 최대 3개, 기대 상승 점수 큰 순 (#1111)
 List<AiScoreGainTopic> get scoreGainTopics;
/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiStatsAnalysisCopyWith<AiStatsAnalysis> get copyWith => _$AiStatsAnalysisCopyWithImpl<AiStatsAnalysis>(this as AiStatsAnalysis, _$identity);

  /// Serializes this AiStatsAnalysis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiStatsAnalysis&&(identical(other.headline, headline) || other.headline == headline)&&const DeepCollectionEquality().equals(other.findings, findings)&&(identical(other.trend, trend) || other.trend == trend)&&(identical(other.strength, strength) || other.strength == strength)&&const DeepCollectionEquality().equals(other.actions, actions)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.forecastHint, forecastHint) || other.forecastHint == forecastHint)&&(identical(other.repeatedWrong, repeatedWrong) || other.repeatedWrong == repeatedWrong)&&(identical(other.readiness, readiness) || other.readiness == readiness)&&(identical(other.nextGoal, nextGoal) || other.nextGoal == nextGoal)&&const DeepCollectionEquality().equals(other.scoreGainTopics, scoreGainTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,const DeepCollectionEquality().hash(findings),trend,strength,const DeepCollectionEquality().hash(actions),periodLabel,forecast,forecastHint,repeatedWrong,readiness,nextGoal,const DeepCollectionEquality().hash(scoreGainTopics));

@override
String toString() {
  return 'AiStatsAnalysis(headline: $headline, findings: $findings, trend: $trend, strength: $strength, actions: $actions, periodLabel: $periodLabel, forecast: $forecast, forecastHint: $forecastHint, repeatedWrong: $repeatedWrong, readiness: $readiness, nextGoal: $nextGoal, scoreGainTopics: $scoreGainTopics)';
}


}

/// @nodoc
abstract mixin class $AiStatsAnalysisCopyWith<$Res>  {
  factory $AiStatsAnalysisCopyWith(AiStatsAnalysis value, $Res Function(AiStatsAnalysis) _then) = _$AiStatsAnalysisCopyWithImpl;
@useResult
$Res call({
 String headline, List<AiAnalysisFinding> findings, String? trend, AiAnalysisStrength? strength, List<AiAnalysisAction> actions, String periodLabel, AiExamForecast? forecast, String? forecastHint, AiRepeatedWrong? repeatedWrong, AiAnalysisReadiness? readiness, String? nextGoal, List<AiScoreGainTopic> scoreGainTopics
});


$AiAnalysisStrengthCopyWith<$Res>? get strength;$AiExamForecastCopyWith<$Res>? get forecast;$AiRepeatedWrongCopyWith<$Res>? get repeatedWrong;$AiAnalysisReadinessCopyWith<$Res>? get readiness;

}
/// @nodoc
class _$AiStatsAnalysisCopyWithImpl<$Res>
    implements $AiStatsAnalysisCopyWith<$Res> {
  _$AiStatsAnalysisCopyWithImpl(this._self, this._then);

  final AiStatsAnalysis _self;
  final $Res Function(AiStatsAnalysis) _then;

/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? headline = null,Object? findings = null,Object? trend = freezed,Object? strength = freezed,Object? actions = null,Object? periodLabel = null,Object? forecast = freezed,Object? forecastHint = freezed,Object? repeatedWrong = freezed,Object? readiness = freezed,Object? nextGoal = freezed,Object? scoreGainTopics = null,}) {
  return _then(_self.copyWith(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,findings: null == findings ? _self.findings : findings // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisFinding>,trend: freezed == trend ? _self.trend : trend // ignore: cast_nullable_to_non_nullable
as String?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as AiAnalysisStrength?,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisAction>,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as AiExamForecast?,forecastHint: freezed == forecastHint ? _self.forecastHint : forecastHint // ignore: cast_nullable_to_non_nullable
as String?,repeatedWrong: freezed == repeatedWrong ? _self.repeatedWrong : repeatedWrong // ignore: cast_nullable_to_non_nullable
as AiRepeatedWrong?,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as AiAnalysisReadiness?,nextGoal: freezed == nextGoal ? _self.nextGoal : nextGoal // ignore: cast_nullable_to_non_nullable
as String?,scoreGainTopics: null == scoreGainTopics ? _self.scoreGainTopics : scoreGainTopics // ignore: cast_nullable_to_non_nullable
as List<AiScoreGainTopic>,
  ));
}
/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnalysisStrengthCopyWith<$Res>? get strength {
    if (_self.strength == null) {
    return null;
  }

  return $AiAnalysisStrengthCopyWith<$Res>(_self.strength!, (value) {
    return _then(_self.copyWith(strength: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiExamForecastCopyWith<$Res>? get forecast {
    if (_self.forecast == null) {
    return null;
  }

  return $AiExamForecastCopyWith<$Res>(_self.forecast!, (value) {
    return _then(_self.copyWith(forecast: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiRepeatedWrongCopyWith<$Res>? get repeatedWrong {
    if (_self.repeatedWrong == null) {
    return null;
  }

  return $AiRepeatedWrongCopyWith<$Res>(_self.repeatedWrong!, (value) {
    return _then(_self.copyWith(repeatedWrong: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnalysisReadinessCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $AiAnalysisReadinessCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// Adds pattern-matching-related methods to [AiStatsAnalysis].
extension AiStatsAnalysisPatterns on AiStatsAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiStatsAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiStatsAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiStatsAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _AiStatsAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiStatsAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _AiStatsAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String headline,  List<AiAnalysisFinding> findings,  String? trend,  AiAnalysisStrength? strength,  List<AiAnalysisAction> actions,  String periodLabel,  AiExamForecast? forecast,  String? forecastHint,  AiRepeatedWrong? repeatedWrong,  AiAnalysisReadiness? readiness,  String? nextGoal,  List<AiScoreGainTopic> scoreGainTopics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiStatsAnalysis() when $default != null:
return $default(_that.headline,_that.findings,_that.trend,_that.strength,_that.actions,_that.periodLabel,_that.forecast,_that.forecastHint,_that.repeatedWrong,_that.readiness,_that.nextGoal,_that.scoreGainTopics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String headline,  List<AiAnalysisFinding> findings,  String? trend,  AiAnalysisStrength? strength,  List<AiAnalysisAction> actions,  String periodLabel,  AiExamForecast? forecast,  String? forecastHint,  AiRepeatedWrong? repeatedWrong,  AiAnalysisReadiness? readiness,  String? nextGoal,  List<AiScoreGainTopic> scoreGainTopics)  $default,) {final _that = this;
switch (_that) {
case _AiStatsAnalysis():
return $default(_that.headline,_that.findings,_that.trend,_that.strength,_that.actions,_that.periodLabel,_that.forecast,_that.forecastHint,_that.repeatedWrong,_that.readiness,_that.nextGoal,_that.scoreGainTopics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String headline,  List<AiAnalysisFinding> findings,  String? trend,  AiAnalysisStrength? strength,  List<AiAnalysisAction> actions,  String periodLabel,  AiExamForecast? forecast,  String? forecastHint,  AiRepeatedWrong? repeatedWrong,  AiAnalysisReadiness? readiness,  String? nextGoal,  List<AiScoreGainTopic> scoreGainTopics)?  $default,) {final _that = this;
switch (_that) {
case _AiStatsAnalysis() when $default != null:
return $default(_that.headline,_that.findings,_that.trend,_that.strength,_that.actions,_that.periodLabel,_that.forecast,_that.forecastHint,_that.repeatedWrong,_that.readiness,_that.nextGoal,_that.scoreGainTopics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiStatsAnalysis implements AiStatsAnalysis {
  const _AiStatsAnalysis({this.headline = '', final  List<AiAnalysisFinding> findings = const [], this.trend, this.strength, final  List<AiAnalysisAction> actions = const [], this.periodLabel = '', this.forecast, this.forecastHint, this.repeatedWrong, this.readiness, this.nextGoal, final  List<AiScoreGainTopic> scoreGainTopics = const []}): _findings = findings,_actions = actions,_scoreGainTopics = scoreGainTopics;
  factory _AiStatsAnalysis.fromJson(Map<String, dynamic> json) => _$AiStatsAnalysisFromJson(json);

@override@JsonKey() final  String headline;
 final  List<AiAnalysisFinding> _findings;
@override@JsonKey() List<AiAnalysisFinding> get findings {
  if (_findings is EqualUnmodifiableListView) return _findings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_findings);
}

// 이번 주 정답률 변화 한 줄 (비교할 기록 없으면 null)
@override final  String? trend;
@override final  AiAnalysisStrength? strength;
 final  List<AiAnalysisAction> _actions;
@override@JsonKey() List<AiAnalysisAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}

// 판정 기간 표기 (예: 최근 90일 기준, 옛 서버면 빈 값)
@override@JsonKey() final  String periodLabel;
@override final  AiExamForecast? forecast;
// 예상 점수 근거 부족 안내 (예: 1과목 2문제 더 풀면 예상 점수를 알려 드려요)
@override final  String? forecastHint;
@override final  AiRepeatedWrong? repeatedWrong;
@override final  AiAnalysisReadiness? readiness;
// 모두 안정권일 때 다음 목표 한 줄
@override final  String? nextGoal;
// 점수 올리기 좋은 영역 최대 3개, 기대 상승 점수 큰 순 (#1111)
 final  List<AiScoreGainTopic> _scoreGainTopics;
// 점수 올리기 좋은 영역 최대 3개, 기대 상승 점수 큰 순 (#1111)
@override@JsonKey() List<AiScoreGainTopic> get scoreGainTopics {
  if (_scoreGainTopics is EqualUnmodifiableListView) return _scoreGainTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scoreGainTopics);
}


/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiStatsAnalysisCopyWith<_AiStatsAnalysis> get copyWith => __$AiStatsAnalysisCopyWithImpl<_AiStatsAnalysis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiStatsAnalysisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiStatsAnalysis&&(identical(other.headline, headline) || other.headline == headline)&&const DeepCollectionEquality().equals(other._findings, _findings)&&(identical(other.trend, trend) || other.trend == trend)&&(identical(other.strength, strength) || other.strength == strength)&&const DeepCollectionEquality().equals(other._actions, _actions)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.forecastHint, forecastHint) || other.forecastHint == forecastHint)&&(identical(other.repeatedWrong, repeatedWrong) || other.repeatedWrong == repeatedWrong)&&(identical(other.readiness, readiness) || other.readiness == readiness)&&(identical(other.nextGoal, nextGoal) || other.nextGoal == nextGoal)&&const DeepCollectionEquality().equals(other._scoreGainTopics, _scoreGainTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,const DeepCollectionEquality().hash(_findings),trend,strength,const DeepCollectionEquality().hash(_actions),periodLabel,forecast,forecastHint,repeatedWrong,readiness,nextGoal,const DeepCollectionEquality().hash(_scoreGainTopics));

@override
String toString() {
  return 'AiStatsAnalysis(headline: $headline, findings: $findings, trend: $trend, strength: $strength, actions: $actions, periodLabel: $periodLabel, forecast: $forecast, forecastHint: $forecastHint, repeatedWrong: $repeatedWrong, readiness: $readiness, nextGoal: $nextGoal, scoreGainTopics: $scoreGainTopics)';
}


}

/// @nodoc
abstract mixin class _$AiStatsAnalysisCopyWith<$Res> implements $AiStatsAnalysisCopyWith<$Res> {
  factory _$AiStatsAnalysisCopyWith(_AiStatsAnalysis value, $Res Function(_AiStatsAnalysis) _then) = __$AiStatsAnalysisCopyWithImpl;
@override @useResult
$Res call({
 String headline, List<AiAnalysisFinding> findings, String? trend, AiAnalysisStrength? strength, List<AiAnalysisAction> actions, String periodLabel, AiExamForecast? forecast, String? forecastHint, AiRepeatedWrong? repeatedWrong, AiAnalysisReadiness? readiness, String? nextGoal, List<AiScoreGainTopic> scoreGainTopics
});


@override $AiAnalysisStrengthCopyWith<$Res>? get strength;@override $AiExamForecastCopyWith<$Res>? get forecast;@override $AiRepeatedWrongCopyWith<$Res>? get repeatedWrong;@override $AiAnalysisReadinessCopyWith<$Res>? get readiness;

}
/// @nodoc
class __$AiStatsAnalysisCopyWithImpl<$Res>
    implements _$AiStatsAnalysisCopyWith<$Res> {
  __$AiStatsAnalysisCopyWithImpl(this._self, this._then);

  final _AiStatsAnalysis _self;
  final $Res Function(_AiStatsAnalysis) _then;

/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? findings = null,Object? trend = freezed,Object? strength = freezed,Object? actions = null,Object? periodLabel = null,Object? forecast = freezed,Object? forecastHint = freezed,Object? repeatedWrong = freezed,Object? readiness = freezed,Object? nextGoal = freezed,Object? scoreGainTopics = null,}) {
  return _then(_AiStatsAnalysis(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,findings: null == findings ? _self._findings : findings // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisFinding>,trend: freezed == trend ? _self.trend : trend // ignore: cast_nullable_to_non_nullable
as String?,strength: freezed == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as AiAnalysisStrength?,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisAction>,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as AiExamForecast?,forecastHint: freezed == forecastHint ? _self.forecastHint : forecastHint // ignore: cast_nullable_to_non_nullable
as String?,repeatedWrong: freezed == repeatedWrong ? _self.repeatedWrong : repeatedWrong // ignore: cast_nullable_to_non_nullable
as AiRepeatedWrong?,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as AiAnalysisReadiness?,nextGoal: freezed == nextGoal ? _self.nextGoal : nextGoal // ignore: cast_nullable_to_non_nullable
as String?,scoreGainTopics: null == scoreGainTopics ? _self._scoreGainTopics : scoreGainTopics // ignore: cast_nullable_to_non_nullable
as List<AiScoreGainTopic>,
  ));
}

/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnalysisStrengthCopyWith<$Res>? get strength {
    if (_self.strength == null) {
    return null;
  }

  return $AiAnalysisStrengthCopyWith<$Res>(_self.strength!, (value) {
    return _then(_self.copyWith(strength: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiExamForecastCopyWith<$Res>? get forecast {
    if (_self.forecast == null) {
    return null;
  }

  return $AiExamForecastCopyWith<$Res>(_self.forecast!, (value) {
    return _then(_self.copyWith(forecast: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiRepeatedWrongCopyWith<$Res>? get repeatedWrong {
    if (_self.repeatedWrong == null) {
    return null;
  }

  return $AiRepeatedWrongCopyWith<$Res>(_self.repeatedWrong!, (value) {
    return _then(_self.copyWith(repeatedWrong: value));
  });
}/// Create a copy of AiStatsAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnalysisReadinessCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $AiAnalysisReadinessCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// @nodoc
mixin _$AiAnalysisFinding {

 String get topicUuid;// 서버가 줄인 표시 이름
 String get topicName;@JsonKey(unknownEnumValue: AiFindingKind.unknown) AiFindingKind get kind; int get solvedCount; int get correctRatePercent;// 숫자 근거 한 줄 (예: 6문제 중 3문제 정답 (50%))
 String get evidence;// AI 오답 패턴 한 줄 (LLM 실패·근거 부족이면 null)
 String? get insight;// 열 수 있는 개념 학습 단원 (없으면 null, #862)
 String? get conceptTopicUuid;
/// Create a copy of AiAnalysisFinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAnalysisFindingCopyWith<AiAnalysisFinding> get copyWith => _$AiAnalysisFindingCopyWithImpl<AiAnalysisFinding>(this as AiAnalysisFinding, _$identity);

  /// Serializes this AiAnalysisFinding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAnalysisFinding&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent)&&(identical(other.evidence, evidence) || other.evidence == evidence)&&(identical(other.insight, insight) || other.insight == insight)&&(identical(other.conceptTopicUuid, conceptTopicUuid) || other.conceptTopicUuid == conceptTopicUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,kind,solvedCount,correctRatePercent,evidence,insight,conceptTopicUuid);

@override
String toString() {
  return 'AiAnalysisFinding(topicUuid: $topicUuid, topicName: $topicName, kind: $kind, solvedCount: $solvedCount, correctRatePercent: $correctRatePercent, evidence: $evidence, insight: $insight, conceptTopicUuid: $conceptTopicUuid)';
}


}

/// @nodoc
abstract mixin class $AiAnalysisFindingCopyWith<$Res>  {
  factory $AiAnalysisFindingCopyWith(AiAnalysisFinding value, $Res Function(AiAnalysisFinding) _then) = _$AiAnalysisFindingCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String topicName,@JsonKey(unknownEnumValue: AiFindingKind.unknown) AiFindingKind kind, int solvedCount, int correctRatePercent, String evidence, String? insight, String? conceptTopicUuid
});




}
/// @nodoc
class _$AiAnalysisFindingCopyWithImpl<$Res>
    implements $AiAnalysisFindingCopyWith<$Res> {
  _$AiAnalysisFindingCopyWithImpl(this._self, this._then);

  final AiAnalysisFinding _self;
  final $Res Function(AiAnalysisFinding) _then;

/// Create a copy of AiAnalysisFinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? topicName = null,Object? kind = null,Object? solvedCount = null,Object? correctRatePercent = null,Object? evidence = null,Object? insight = freezed,Object? conceptTopicUuid = freezed,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AiFindingKind,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String,insight: freezed == insight ? _self.insight : insight // ignore: cast_nullable_to_non_nullable
as String?,conceptTopicUuid: freezed == conceptTopicUuid ? _self.conceptTopicUuid : conceptTopicUuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAnalysisFinding].
extension AiAnalysisFindingPatterns on AiAnalysisFinding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAnalysisFinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAnalysisFinding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAnalysisFinding value)  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisFinding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAnalysisFinding value)?  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisFinding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String topicName, @JsonKey(unknownEnumValue: AiFindingKind.unknown)  AiFindingKind kind,  int solvedCount,  int correctRatePercent,  String evidence,  String? insight,  String? conceptTopicUuid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAnalysisFinding() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.kind,_that.solvedCount,_that.correctRatePercent,_that.evidence,_that.insight,_that.conceptTopicUuid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String topicName, @JsonKey(unknownEnumValue: AiFindingKind.unknown)  AiFindingKind kind,  int solvedCount,  int correctRatePercent,  String evidence,  String? insight,  String? conceptTopicUuid)  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisFinding():
return $default(_that.topicUuid,_that.topicName,_that.kind,_that.solvedCount,_that.correctRatePercent,_that.evidence,_that.insight,_that.conceptTopicUuid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String topicName, @JsonKey(unknownEnumValue: AiFindingKind.unknown)  AiFindingKind kind,  int solvedCount,  int correctRatePercent,  String evidence,  String? insight,  String? conceptTopicUuid)?  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisFinding() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.kind,_that.solvedCount,_that.correctRatePercent,_that.evidence,_that.insight,_that.conceptTopicUuid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiAnalysisFinding implements AiAnalysisFinding {
  const _AiAnalysisFinding({this.topicUuid = '', this.topicName = '', @JsonKey(unknownEnumValue: AiFindingKind.unknown) this.kind = AiFindingKind.unknown, this.solvedCount = 0, this.correctRatePercent = 0, this.evidence = '', this.insight, this.conceptTopicUuid});
  factory _AiAnalysisFinding.fromJson(Map<String, dynamic> json) => _$AiAnalysisFindingFromJson(json);

@override@JsonKey() final  String topicUuid;
// 서버가 줄인 표시 이름
@override@JsonKey() final  String topicName;
@override@JsonKey(unknownEnumValue: AiFindingKind.unknown) final  AiFindingKind kind;
@override@JsonKey() final  int solvedCount;
@override@JsonKey() final  int correctRatePercent;
// 숫자 근거 한 줄 (예: 6문제 중 3문제 정답 (50%))
@override@JsonKey() final  String evidence;
// AI 오답 패턴 한 줄 (LLM 실패·근거 부족이면 null)
@override final  String? insight;
// 열 수 있는 개념 학습 단원 (없으면 null, #862)
@override final  String? conceptTopicUuid;

/// Create a copy of AiAnalysisFinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAnalysisFindingCopyWith<_AiAnalysisFinding> get copyWith => __$AiAnalysisFindingCopyWithImpl<_AiAnalysisFinding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiAnalysisFindingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAnalysisFinding&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent)&&(identical(other.evidence, evidence) || other.evidence == evidence)&&(identical(other.insight, insight) || other.insight == insight)&&(identical(other.conceptTopicUuid, conceptTopicUuid) || other.conceptTopicUuid == conceptTopicUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,kind,solvedCount,correctRatePercent,evidence,insight,conceptTopicUuid);

@override
String toString() {
  return 'AiAnalysisFinding(topicUuid: $topicUuid, topicName: $topicName, kind: $kind, solvedCount: $solvedCount, correctRatePercent: $correctRatePercent, evidence: $evidence, insight: $insight, conceptTopicUuid: $conceptTopicUuid)';
}


}

/// @nodoc
abstract mixin class _$AiAnalysisFindingCopyWith<$Res> implements $AiAnalysisFindingCopyWith<$Res> {
  factory _$AiAnalysisFindingCopyWith(_AiAnalysisFinding value, $Res Function(_AiAnalysisFinding) _then) = __$AiAnalysisFindingCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String topicName,@JsonKey(unknownEnumValue: AiFindingKind.unknown) AiFindingKind kind, int solvedCount, int correctRatePercent, String evidence, String? insight, String? conceptTopicUuid
});




}
/// @nodoc
class __$AiAnalysisFindingCopyWithImpl<$Res>
    implements _$AiAnalysisFindingCopyWith<$Res> {
  __$AiAnalysisFindingCopyWithImpl(this._self, this._then);

  final _AiAnalysisFinding _self;
  final $Res Function(_AiAnalysisFinding) _then;

/// Create a copy of AiAnalysisFinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? topicName = null,Object? kind = null,Object? solvedCount = null,Object? correctRatePercent = null,Object? evidence = null,Object? insight = freezed,Object? conceptTopicUuid = freezed,}) {
  return _then(_AiAnalysisFinding(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AiFindingKind,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String,insight: freezed == insight ? _self.insight : insight // ignore: cast_nullable_to_non_nullable
as String?,conceptTopicUuid: freezed == conceptTopicUuid ? _self.conceptTopicUuid : conceptTopicUuid // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AiScoreGainTopic {

 String get topicUuid;// 서버가 줄인 표시 이름
 String get topicName; int get correctRatePercent;// 목표 정답률 (안정권 시작)
 int get targetCorrectRatePercent;// 시험 50문항 중 이 영역 문항 수
 int get examQuestionCount;// 기대 상승 점수 (소수 첫째 자리)
 double get expectedGainScore;
/// Create a copy of AiScoreGainTopic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiScoreGainTopicCopyWith<AiScoreGainTopic> get copyWith => _$AiScoreGainTopicCopyWithImpl<AiScoreGainTopic>(this as AiScoreGainTopic, _$identity);

  /// Serializes this AiScoreGainTopic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiScoreGainTopic&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent)&&(identical(other.targetCorrectRatePercent, targetCorrectRatePercent) || other.targetCorrectRatePercent == targetCorrectRatePercent)&&(identical(other.examQuestionCount, examQuestionCount) || other.examQuestionCount == examQuestionCount)&&(identical(other.expectedGainScore, expectedGainScore) || other.expectedGainScore == expectedGainScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,correctRatePercent,targetCorrectRatePercent,examQuestionCount,expectedGainScore);

@override
String toString() {
  return 'AiScoreGainTopic(topicUuid: $topicUuid, topicName: $topicName, correctRatePercent: $correctRatePercent, targetCorrectRatePercent: $targetCorrectRatePercent, examQuestionCount: $examQuestionCount, expectedGainScore: $expectedGainScore)';
}


}

/// @nodoc
abstract mixin class $AiScoreGainTopicCopyWith<$Res>  {
  factory $AiScoreGainTopicCopyWith(AiScoreGainTopic value, $Res Function(AiScoreGainTopic) _then) = _$AiScoreGainTopicCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String topicName, int correctRatePercent, int targetCorrectRatePercent, int examQuestionCount, double expectedGainScore
});




}
/// @nodoc
class _$AiScoreGainTopicCopyWithImpl<$Res>
    implements $AiScoreGainTopicCopyWith<$Res> {
  _$AiScoreGainTopicCopyWithImpl(this._self, this._then);

  final AiScoreGainTopic _self;
  final $Res Function(AiScoreGainTopic) _then;

/// Create a copy of AiScoreGainTopic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? topicName = null,Object? correctRatePercent = null,Object? targetCorrectRatePercent = null,Object? examQuestionCount = null,Object? expectedGainScore = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,targetCorrectRatePercent: null == targetCorrectRatePercent ? _self.targetCorrectRatePercent : targetCorrectRatePercent // ignore: cast_nullable_to_non_nullable
as int,examQuestionCount: null == examQuestionCount ? _self.examQuestionCount : examQuestionCount // ignore: cast_nullable_to_non_nullable
as int,expectedGainScore: null == expectedGainScore ? _self.expectedGainScore : expectedGainScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AiScoreGainTopic].
extension AiScoreGainTopicPatterns on AiScoreGainTopic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiScoreGainTopic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiScoreGainTopic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiScoreGainTopic value)  $default,){
final _that = this;
switch (_that) {
case _AiScoreGainTopic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiScoreGainTopic value)?  $default,){
final _that = this;
switch (_that) {
case _AiScoreGainTopic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String topicName,  int correctRatePercent,  int targetCorrectRatePercent,  int examQuestionCount,  double expectedGainScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiScoreGainTopic() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent,_that.targetCorrectRatePercent,_that.examQuestionCount,_that.expectedGainScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String topicName,  int correctRatePercent,  int targetCorrectRatePercent,  int examQuestionCount,  double expectedGainScore)  $default,) {final _that = this;
switch (_that) {
case _AiScoreGainTopic():
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent,_that.targetCorrectRatePercent,_that.examQuestionCount,_that.expectedGainScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String topicName,  int correctRatePercent,  int targetCorrectRatePercent,  int examQuestionCount,  double expectedGainScore)?  $default,) {final _that = this;
switch (_that) {
case _AiScoreGainTopic() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent,_that.targetCorrectRatePercent,_that.examQuestionCount,_that.expectedGainScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiScoreGainTopic implements AiScoreGainTopic {
  const _AiScoreGainTopic({this.topicUuid = '', this.topicName = '', this.correctRatePercent = 0, this.targetCorrectRatePercent = 0, this.examQuestionCount = 0, this.expectedGainScore = 0});
  factory _AiScoreGainTopic.fromJson(Map<String, dynamic> json) => _$AiScoreGainTopicFromJson(json);

@override@JsonKey() final  String topicUuid;
// 서버가 줄인 표시 이름
@override@JsonKey() final  String topicName;
@override@JsonKey() final  int correctRatePercent;
// 목표 정답률 (안정권 시작)
@override@JsonKey() final  int targetCorrectRatePercent;
// 시험 50문항 중 이 영역 문항 수
@override@JsonKey() final  int examQuestionCount;
// 기대 상승 점수 (소수 첫째 자리)
@override@JsonKey() final  double expectedGainScore;

/// Create a copy of AiScoreGainTopic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiScoreGainTopicCopyWith<_AiScoreGainTopic> get copyWith => __$AiScoreGainTopicCopyWithImpl<_AiScoreGainTopic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiScoreGainTopicToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiScoreGainTopic&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent)&&(identical(other.targetCorrectRatePercent, targetCorrectRatePercent) || other.targetCorrectRatePercent == targetCorrectRatePercent)&&(identical(other.examQuestionCount, examQuestionCount) || other.examQuestionCount == examQuestionCount)&&(identical(other.expectedGainScore, expectedGainScore) || other.expectedGainScore == expectedGainScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,correctRatePercent,targetCorrectRatePercent,examQuestionCount,expectedGainScore);

@override
String toString() {
  return 'AiScoreGainTopic(topicUuid: $topicUuid, topicName: $topicName, correctRatePercent: $correctRatePercent, targetCorrectRatePercent: $targetCorrectRatePercent, examQuestionCount: $examQuestionCount, expectedGainScore: $expectedGainScore)';
}


}

/// @nodoc
abstract mixin class _$AiScoreGainTopicCopyWith<$Res> implements $AiScoreGainTopicCopyWith<$Res> {
  factory _$AiScoreGainTopicCopyWith(_AiScoreGainTopic value, $Res Function(_AiScoreGainTopic) _then) = __$AiScoreGainTopicCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String topicName, int correctRatePercent, int targetCorrectRatePercent, int examQuestionCount, double expectedGainScore
});




}
/// @nodoc
class __$AiScoreGainTopicCopyWithImpl<$Res>
    implements _$AiScoreGainTopicCopyWith<$Res> {
  __$AiScoreGainTopicCopyWithImpl(this._self, this._then);

  final _AiScoreGainTopic _self;
  final $Res Function(_AiScoreGainTopic) _then;

/// Create a copy of AiScoreGainTopic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? topicName = null,Object? correctRatePercent = null,Object? targetCorrectRatePercent = null,Object? examQuestionCount = null,Object? expectedGainScore = null,}) {
  return _then(_AiScoreGainTopic(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,targetCorrectRatePercent: null == targetCorrectRatePercent ? _self.targetCorrectRatePercent : targetCorrectRatePercent // ignore: cast_nullable_to_non_nullable
as int,examQuestionCount: null == examQuestionCount ? _self.examQuestionCount : examQuestionCount // ignore: cast_nullable_to_non_nullable
as int,expectedGainScore: null == expectedGainScore ? _self.expectedGainScore : expectedGainScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AiAnalysisStrength {

 String get topicUuid; String get topicName; int get correctRatePercent;
/// Create a copy of AiAnalysisStrength
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAnalysisStrengthCopyWith<AiAnalysisStrength> get copyWith => _$AiAnalysisStrengthCopyWithImpl<AiAnalysisStrength>(this as AiAnalysisStrength, _$identity);

  /// Serializes this AiAnalysisStrength to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAnalysisStrength&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,correctRatePercent);

@override
String toString() {
  return 'AiAnalysisStrength(topicUuid: $topicUuid, topicName: $topicName, correctRatePercent: $correctRatePercent)';
}


}

/// @nodoc
abstract mixin class $AiAnalysisStrengthCopyWith<$Res>  {
  factory $AiAnalysisStrengthCopyWith(AiAnalysisStrength value, $Res Function(AiAnalysisStrength) _then) = _$AiAnalysisStrengthCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String topicName, int correctRatePercent
});




}
/// @nodoc
class _$AiAnalysisStrengthCopyWithImpl<$Res>
    implements $AiAnalysisStrengthCopyWith<$Res> {
  _$AiAnalysisStrengthCopyWithImpl(this._self, this._then);

  final AiAnalysisStrength _self;
  final $Res Function(AiAnalysisStrength) _then;

/// Create a copy of AiAnalysisStrength
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? topicName = null,Object? correctRatePercent = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAnalysisStrength].
extension AiAnalysisStrengthPatterns on AiAnalysisStrength {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAnalysisStrength value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAnalysisStrength() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAnalysisStrength value)  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisStrength():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAnalysisStrength value)?  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisStrength() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String topicName,  int correctRatePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAnalysisStrength() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String topicName,  int correctRatePercent)  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisStrength():
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String topicName,  int correctRatePercent)?  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisStrength() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.correctRatePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiAnalysisStrength implements AiAnalysisStrength {
  const _AiAnalysisStrength({this.topicUuid = '', this.topicName = '', this.correctRatePercent = 0});
  factory _AiAnalysisStrength.fromJson(Map<String, dynamic> json) => _$AiAnalysisStrengthFromJson(json);

@override@JsonKey() final  String topicUuid;
@override@JsonKey() final  String topicName;
@override@JsonKey() final  int correctRatePercent;

/// Create a copy of AiAnalysisStrength
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAnalysisStrengthCopyWith<_AiAnalysisStrength> get copyWith => __$AiAnalysisStrengthCopyWithImpl<_AiAnalysisStrength>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiAnalysisStrengthToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAnalysisStrength&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.correctRatePercent, correctRatePercent) || other.correctRatePercent == correctRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,correctRatePercent);

@override
String toString() {
  return 'AiAnalysisStrength(topicUuid: $topicUuid, topicName: $topicName, correctRatePercent: $correctRatePercent)';
}


}

/// @nodoc
abstract mixin class _$AiAnalysisStrengthCopyWith<$Res> implements $AiAnalysisStrengthCopyWith<$Res> {
  factory _$AiAnalysisStrengthCopyWith(_AiAnalysisStrength value, $Res Function(_AiAnalysisStrength) _then) = __$AiAnalysisStrengthCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String topicName, int correctRatePercent
});




}
/// @nodoc
class __$AiAnalysisStrengthCopyWithImpl<$Res>
    implements _$AiAnalysisStrengthCopyWith<$Res> {
  __$AiAnalysisStrengthCopyWithImpl(this._self, this._then);

  final _AiAnalysisStrength _self;
  final $Res Function(_AiAnalysisStrength) _then;

/// Create a copy of AiAnalysisStrength
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? topicName = null,Object? correctRatePercent = null,}) {
  return _then(_AiAnalysisStrength(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,correctRatePercent: null == correctRatePercent ? _self.correctRatePercent : correctRatePercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AiAnalysisAction {

@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown) AiAnalysisActionType get type; String? get topicUuid; String? get topicName;// 문구용 문제 수 (화면 이동에는 안 씀)
 int get count; String get label;
/// Create a copy of AiAnalysisAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAnalysisActionCopyWith<AiAnalysisAction> get copyWith => _$AiAnalysisActionCopyWithImpl<AiAnalysisAction>(this as AiAnalysisAction, _$identity);

  /// Serializes this AiAnalysisAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAnalysisAction&&(identical(other.type, type) || other.type == type)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.count, count) || other.count == count)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,topicUuid,topicName,count,label);

@override
String toString() {
  return 'AiAnalysisAction(type: $type, topicUuid: $topicUuid, topicName: $topicName, count: $count, label: $label)';
}


}

/// @nodoc
abstract mixin class $AiAnalysisActionCopyWith<$Res>  {
  factory $AiAnalysisActionCopyWith(AiAnalysisAction value, $Res Function(AiAnalysisAction) _then) = _$AiAnalysisActionCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown) AiAnalysisActionType type, String? topicUuid, String? topicName, int count, String label
});




}
/// @nodoc
class _$AiAnalysisActionCopyWithImpl<$Res>
    implements $AiAnalysisActionCopyWith<$Res> {
  _$AiAnalysisActionCopyWithImpl(this._self, this._then);

  final AiAnalysisAction _self;
  final $Res Function(AiAnalysisAction) _then;

/// Create a copy of AiAnalysisAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? topicUuid = freezed,Object? topicName = freezed,Object? count = null,Object? label = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AiAnalysisActionType,topicUuid: freezed == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAnalysisAction].
extension AiAnalysisActionPatterns on AiAnalysisAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAnalysisAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAnalysisAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAnalysisAction value)  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAnalysisAction value)?  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown)  AiAnalysisActionType type,  String? topicUuid,  String? topicName,  int count,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAnalysisAction() when $default != null:
return $default(_that.type,_that.topicUuid,_that.topicName,_that.count,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown)  AiAnalysisActionType type,  String? topicUuid,  String? topicName,  int count,  String label)  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisAction():
return $default(_that.type,_that.topicUuid,_that.topicName,_that.count,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown)  AiAnalysisActionType type,  String? topicUuid,  String? topicName,  int count,  String label)?  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisAction() when $default != null:
return $default(_that.type,_that.topicUuid,_that.topicName,_that.count,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiAnalysisAction implements AiAnalysisAction {
  const _AiAnalysisAction({@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown) this.type = AiAnalysisActionType.unknown, this.topicUuid, this.topicName, this.count = 0, this.label = ''});
  factory _AiAnalysisAction.fromJson(Map<String, dynamic> json) => _$AiAnalysisActionFromJson(json);

@override@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown) final  AiAnalysisActionType type;
@override final  String? topicUuid;
@override final  String? topicName;
// 문구용 문제 수 (화면 이동에는 안 씀)
@override@JsonKey() final  int count;
@override@JsonKey() final  String label;

/// Create a copy of AiAnalysisAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAnalysisActionCopyWith<_AiAnalysisAction> get copyWith => __$AiAnalysisActionCopyWithImpl<_AiAnalysisAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiAnalysisActionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAnalysisAction&&(identical(other.type, type) || other.type == type)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.count, count) || other.count == count)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,topicUuid,topicName,count,label);

@override
String toString() {
  return 'AiAnalysisAction(type: $type, topicUuid: $topicUuid, topicName: $topicName, count: $count, label: $label)';
}


}

/// @nodoc
abstract mixin class _$AiAnalysisActionCopyWith<$Res> implements $AiAnalysisActionCopyWith<$Res> {
  factory _$AiAnalysisActionCopyWith(_AiAnalysisAction value, $Res Function(_AiAnalysisAction) _then) = __$AiAnalysisActionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: AiAnalysisActionType.unknown) AiAnalysisActionType type, String? topicUuid, String? topicName, int count, String label
});




}
/// @nodoc
class __$AiAnalysisActionCopyWithImpl<$Res>
    implements _$AiAnalysisActionCopyWith<$Res> {
  __$AiAnalysisActionCopyWithImpl(this._self, this._then);

  final _AiAnalysisAction _self;
  final $Res Function(_AiAnalysisAction) _then;

/// Create a copy of AiAnalysisAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? topicUuid = freezed,Object? topicName = freezed,Object? count = null,Object? label = null,}) {
  return _then(_AiAnalysisAction(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AiAnalysisActionType,topicUuid: freezed == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String?,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AiExamForecast {

// 100점 환산 (문항당 2점)
 int get expectedScore; int get subjectOneExpectedCount; int get subjectOneQuestionCount;// 40% 미만 (과락)
 bool get isSubjectOneFailRisk; int get subjectTwoExpectedCount; int get subjectTwoQuestionCount; bool get isSubjectTwoFailRisk;@JsonKey(unknownEnumValue: AiForecastVerdict.unknown) AiForecastVerdict get verdict; String get verdictLabel;// 예: 1과목 예상 6/10 · 2과목 예상 26/40
 String get summary;// 예: 합격선까지 2문제 더 맞히면 돼요 / 과락 경고
 String get detail;
/// Create a copy of AiExamForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiExamForecastCopyWith<AiExamForecast> get copyWith => _$AiExamForecastCopyWithImpl<AiExamForecast>(this as AiExamForecast, _$identity);

  /// Serializes this AiExamForecast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiExamForecast&&(identical(other.expectedScore, expectedScore) || other.expectedScore == expectedScore)&&(identical(other.subjectOneExpectedCount, subjectOneExpectedCount) || other.subjectOneExpectedCount == subjectOneExpectedCount)&&(identical(other.subjectOneQuestionCount, subjectOneQuestionCount) || other.subjectOneQuestionCount == subjectOneQuestionCount)&&(identical(other.isSubjectOneFailRisk, isSubjectOneFailRisk) || other.isSubjectOneFailRisk == isSubjectOneFailRisk)&&(identical(other.subjectTwoExpectedCount, subjectTwoExpectedCount) || other.subjectTwoExpectedCount == subjectTwoExpectedCount)&&(identical(other.subjectTwoQuestionCount, subjectTwoQuestionCount) || other.subjectTwoQuestionCount == subjectTwoQuestionCount)&&(identical(other.isSubjectTwoFailRisk, isSubjectTwoFailRisk) || other.isSubjectTwoFailRisk == isSubjectTwoFailRisk)&&(identical(other.verdict, verdict) || other.verdict == verdict)&&(identical(other.verdictLabel, verdictLabel) || other.verdictLabel == verdictLabel)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expectedScore,subjectOneExpectedCount,subjectOneQuestionCount,isSubjectOneFailRisk,subjectTwoExpectedCount,subjectTwoQuestionCount,isSubjectTwoFailRisk,verdict,verdictLabel,summary,detail);

@override
String toString() {
  return 'AiExamForecast(expectedScore: $expectedScore, subjectOneExpectedCount: $subjectOneExpectedCount, subjectOneQuestionCount: $subjectOneQuestionCount, isSubjectOneFailRisk: $isSubjectOneFailRisk, subjectTwoExpectedCount: $subjectTwoExpectedCount, subjectTwoQuestionCount: $subjectTwoQuestionCount, isSubjectTwoFailRisk: $isSubjectTwoFailRisk, verdict: $verdict, verdictLabel: $verdictLabel, summary: $summary, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $AiExamForecastCopyWith<$Res>  {
  factory $AiExamForecastCopyWith(AiExamForecast value, $Res Function(AiExamForecast) _then) = _$AiExamForecastCopyWithImpl;
@useResult
$Res call({
 int expectedScore, int subjectOneExpectedCount, int subjectOneQuestionCount, bool isSubjectOneFailRisk, int subjectTwoExpectedCount, int subjectTwoQuestionCount, bool isSubjectTwoFailRisk,@JsonKey(unknownEnumValue: AiForecastVerdict.unknown) AiForecastVerdict verdict, String verdictLabel, String summary, String detail
});




}
/// @nodoc
class _$AiExamForecastCopyWithImpl<$Res>
    implements $AiExamForecastCopyWith<$Res> {
  _$AiExamForecastCopyWithImpl(this._self, this._then);

  final AiExamForecast _self;
  final $Res Function(AiExamForecast) _then;

/// Create a copy of AiExamForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedScore = null,Object? subjectOneExpectedCount = null,Object? subjectOneQuestionCount = null,Object? isSubjectOneFailRisk = null,Object? subjectTwoExpectedCount = null,Object? subjectTwoQuestionCount = null,Object? isSubjectTwoFailRisk = null,Object? verdict = null,Object? verdictLabel = null,Object? summary = null,Object? detail = null,}) {
  return _then(_self.copyWith(
expectedScore: null == expectedScore ? _self.expectedScore : expectedScore // ignore: cast_nullable_to_non_nullable
as int,subjectOneExpectedCount: null == subjectOneExpectedCount ? _self.subjectOneExpectedCount : subjectOneExpectedCount // ignore: cast_nullable_to_non_nullable
as int,subjectOneQuestionCount: null == subjectOneQuestionCount ? _self.subjectOneQuestionCount : subjectOneQuestionCount // ignore: cast_nullable_to_non_nullable
as int,isSubjectOneFailRisk: null == isSubjectOneFailRisk ? _self.isSubjectOneFailRisk : isSubjectOneFailRisk // ignore: cast_nullable_to_non_nullable
as bool,subjectTwoExpectedCount: null == subjectTwoExpectedCount ? _self.subjectTwoExpectedCount : subjectTwoExpectedCount // ignore: cast_nullable_to_non_nullable
as int,subjectTwoQuestionCount: null == subjectTwoQuestionCount ? _self.subjectTwoQuestionCount : subjectTwoQuestionCount // ignore: cast_nullable_to_non_nullable
as int,isSubjectTwoFailRisk: null == isSubjectTwoFailRisk ? _self.isSubjectTwoFailRisk : isSubjectTwoFailRisk // ignore: cast_nullable_to_non_nullable
as bool,verdict: null == verdict ? _self.verdict : verdict // ignore: cast_nullable_to_non_nullable
as AiForecastVerdict,verdictLabel: null == verdictLabel ? _self.verdictLabel : verdictLabel // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiExamForecast].
extension AiExamForecastPatterns on AiExamForecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiExamForecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiExamForecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiExamForecast value)  $default,){
final _that = this;
switch (_that) {
case _AiExamForecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiExamForecast value)?  $default,){
final _that = this;
switch (_that) {
case _AiExamForecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int expectedScore,  int subjectOneExpectedCount,  int subjectOneQuestionCount,  bool isSubjectOneFailRisk,  int subjectTwoExpectedCount,  int subjectTwoQuestionCount,  bool isSubjectTwoFailRisk, @JsonKey(unknownEnumValue: AiForecastVerdict.unknown)  AiForecastVerdict verdict,  String verdictLabel,  String summary,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiExamForecast() when $default != null:
return $default(_that.expectedScore,_that.subjectOneExpectedCount,_that.subjectOneQuestionCount,_that.isSubjectOneFailRisk,_that.subjectTwoExpectedCount,_that.subjectTwoQuestionCount,_that.isSubjectTwoFailRisk,_that.verdict,_that.verdictLabel,_that.summary,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int expectedScore,  int subjectOneExpectedCount,  int subjectOneQuestionCount,  bool isSubjectOneFailRisk,  int subjectTwoExpectedCount,  int subjectTwoQuestionCount,  bool isSubjectTwoFailRisk, @JsonKey(unknownEnumValue: AiForecastVerdict.unknown)  AiForecastVerdict verdict,  String verdictLabel,  String summary,  String detail)  $default,) {final _that = this;
switch (_that) {
case _AiExamForecast():
return $default(_that.expectedScore,_that.subjectOneExpectedCount,_that.subjectOneQuestionCount,_that.isSubjectOneFailRisk,_that.subjectTwoExpectedCount,_that.subjectTwoQuestionCount,_that.isSubjectTwoFailRisk,_that.verdict,_that.verdictLabel,_that.summary,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int expectedScore,  int subjectOneExpectedCount,  int subjectOneQuestionCount,  bool isSubjectOneFailRisk,  int subjectTwoExpectedCount,  int subjectTwoQuestionCount,  bool isSubjectTwoFailRisk, @JsonKey(unknownEnumValue: AiForecastVerdict.unknown)  AiForecastVerdict verdict,  String verdictLabel,  String summary,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _AiExamForecast() when $default != null:
return $default(_that.expectedScore,_that.subjectOneExpectedCount,_that.subjectOneQuestionCount,_that.isSubjectOneFailRisk,_that.subjectTwoExpectedCount,_that.subjectTwoQuestionCount,_that.isSubjectTwoFailRisk,_that.verdict,_that.verdictLabel,_that.summary,_that.detail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiExamForecast implements AiExamForecast {
  const _AiExamForecast({this.expectedScore = 0, this.subjectOneExpectedCount = 0, this.subjectOneQuestionCount = 0, this.isSubjectOneFailRisk = false, this.subjectTwoExpectedCount = 0, this.subjectTwoQuestionCount = 0, this.isSubjectTwoFailRisk = false, @JsonKey(unknownEnumValue: AiForecastVerdict.unknown) this.verdict = AiForecastVerdict.unknown, this.verdictLabel = '', this.summary = '', this.detail = ''});
  factory _AiExamForecast.fromJson(Map<String, dynamic> json) => _$AiExamForecastFromJson(json);

// 100점 환산 (문항당 2점)
@override@JsonKey() final  int expectedScore;
@override@JsonKey() final  int subjectOneExpectedCount;
@override@JsonKey() final  int subjectOneQuestionCount;
// 40% 미만 (과락)
@override@JsonKey() final  bool isSubjectOneFailRisk;
@override@JsonKey() final  int subjectTwoExpectedCount;
@override@JsonKey() final  int subjectTwoQuestionCount;
@override@JsonKey() final  bool isSubjectTwoFailRisk;
@override@JsonKey(unknownEnumValue: AiForecastVerdict.unknown) final  AiForecastVerdict verdict;
@override@JsonKey() final  String verdictLabel;
// 예: 1과목 예상 6/10 · 2과목 예상 26/40
@override@JsonKey() final  String summary;
// 예: 합격선까지 2문제 더 맞히면 돼요 / 과락 경고
@override@JsonKey() final  String detail;

/// Create a copy of AiExamForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiExamForecastCopyWith<_AiExamForecast> get copyWith => __$AiExamForecastCopyWithImpl<_AiExamForecast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiExamForecastToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiExamForecast&&(identical(other.expectedScore, expectedScore) || other.expectedScore == expectedScore)&&(identical(other.subjectOneExpectedCount, subjectOneExpectedCount) || other.subjectOneExpectedCount == subjectOneExpectedCount)&&(identical(other.subjectOneQuestionCount, subjectOneQuestionCount) || other.subjectOneQuestionCount == subjectOneQuestionCount)&&(identical(other.isSubjectOneFailRisk, isSubjectOneFailRisk) || other.isSubjectOneFailRisk == isSubjectOneFailRisk)&&(identical(other.subjectTwoExpectedCount, subjectTwoExpectedCount) || other.subjectTwoExpectedCount == subjectTwoExpectedCount)&&(identical(other.subjectTwoQuestionCount, subjectTwoQuestionCount) || other.subjectTwoQuestionCount == subjectTwoQuestionCount)&&(identical(other.isSubjectTwoFailRisk, isSubjectTwoFailRisk) || other.isSubjectTwoFailRisk == isSubjectTwoFailRisk)&&(identical(other.verdict, verdict) || other.verdict == verdict)&&(identical(other.verdictLabel, verdictLabel) || other.verdictLabel == verdictLabel)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expectedScore,subjectOneExpectedCount,subjectOneQuestionCount,isSubjectOneFailRisk,subjectTwoExpectedCount,subjectTwoQuestionCount,isSubjectTwoFailRisk,verdict,verdictLabel,summary,detail);

@override
String toString() {
  return 'AiExamForecast(expectedScore: $expectedScore, subjectOneExpectedCount: $subjectOneExpectedCount, subjectOneQuestionCount: $subjectOneQuestionCount, isSubjectOneFailRisk: $isSubjectOneFailRisk, subjectTwoExpectedCount: $subjectTwoExpectedCount, subjectTwoQuestionCount: $subjectTwoQuestionCount, isSubjectTwoFailRisk: $isSubjectTwoFailRisk, verdict: $verdict, verdictLabel: $verdictLabel, summary: $summary, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$AiExamForecastCopyWith<$Res> implements $AiExamForecastCopyWith<$Res> {
  factory _$AiExamForecastCopyWith(_AiExamForecast value, $Res Function(_AiExamForecast) _then) = __$AiExamForecastCopyWithImpl;
@override @useResult
$Res call({
 int expectedScore, int subjectOneExpectedCount, int subjectOneQuestionCount, bool isSubjectOneFailRisk, int subjectTwoExpectedCount, int subjectTwoQuestionCount, bool isSubjectTwoFailRisk,@JsonKey(unknownEnumValue: AiForecastVerdict.unknown) AiForecastVerdict verdict, String verdictLabel, String summary, String detail
});




}
/// @nodoc
class __$AiExamForecastCopyWithImpl<$Res>
    implements _$AiExamForecastCopyWith<$Res> {
  __$AiExamForecastCopyWithImpl(this._self, this._then);

  final _AiExamForecast _self;
  final $Res Function(_AiExamForecast) _then;

/// Create a copy of AiExamForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedScore = null,Object? subjectOneExpectedCount = null,Object? subjectOneQuestionCount = null,Object? isSubjectOneFailRisk = null,Object? subjectTwoExpectedCount = null,Object? subjectTwoQuestionCount = null,Object? isSubjectTwoFailRisk = null,Object? verdict = null,Object? verdictLabel = null,Object? summary = null,Object? detail = null,}) {
  return _then(_AiExamForecast(
expectedScore: null == expectedScore ? _self.expectedScore : expectedScore // ignore: cast_nullable_to_non_nullable
as int,subjectOneExpectedCount: null == subjectOneExpectedCount ? _self.subjectOneExpectedCount : subjectOneExpectedCount // ignore: cast_nullable_to_non_nullable
as int,subjectOneQuestionCount: null == subjectOneQuestionCount ? _self.subjectOneQuestionCount : subjectOneQuestionCount // ignore: cast_nullable_to_non_nullable
as int,isSubjectOneFailRisk: null == isSubjectOneFailRisk ? _self.isSubjectOneFailRisk : isSubjectOneFailRisk // ignore: cast_nullable_to_non_nullable
as bool,subjectTwoExpectedCount: null == subjectTwoExpectedCount ? _self.subjectTwoExpectedCount : subjectTwoExpectedCount // ignore: cast_nullable_to_non_nullable
as int,subjectTwoQuestionCount: null == subjectTwoQuestionCount ? _self.subjectTwoQuestionCount : subjectTwoQuestionCount // ignore: cast_nullable_to_non_nullable
as int,isSubjectTwoFailRisk: null == isSubjectTwoFailRisk ? _self.isSubjectTwoFailRisk : isSubjectTwoFailRisk // ignore: cast_nullable_to_non_nullable
as bool,verdict: null == verdict ? _self.verdict : verdict // ignore: cast_nullable_to_non_nullable
as AiForecastVerdict,verdictLabel: null == verdictLabel ? _self.verdictLabel : verdictLabel // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AiRepeatedWrong {

 int get questionCount;// 그중 마지막 시도도 오답인 문제 수
 int get unresolvedCount; String get text;
/// Create a copy of AiRepeatedWrong
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiRepeatedWrongCopyWith<AiRepeatedWrong> get copyWith => _$AiRepeatedWrongCopyWithImpl<AiRepeatedWrong>(this as AiRepeatedWrong, _$identity);

  /// Serializes this AiRepeatedWrong to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiRepeatedWrong&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.unresolvedCount, unresolvedCount) || other.unresolvedCount == unresolvedCount)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionCount,unresolvedCount,text);

@override
String toString() {
  return 'AiRepeatedWrong(questionCount: $questionCount, unresolvedCount: $unresolvedCount, text: $text)';
}


}

/// @nodoc
abstract mixin class $AiRepeatedWrongCopyWith<$Res>  {
  factory $AiRepeatedWrongCopyWith(AiRepeatedWrong value, $Res Function(AiRepeatedWrong) _then) = _$AiRepeatedWrongCopyWithImpl;
@useResult
$Res call({
 int questionCount, int unresolvedCount, String text
});




}
/// @nodoc
class _$AiRepeatedWrongCopyWithImpl<$Res>
    implements $AiRepeatedWrongCopyWith<$Res> {
  _$AiRepeatedWrongCopyWithImpl(this._self, this._then);

  final AiRepeatedWrong _self;
  final $Res Function(AiRepeatedWrong) _then;

/// Create a copy of AiRepeatedWrong
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionCount = null,Object? unresolvedCount = null,Object? text = null,}) {
  return _then(_self.copyWith(
questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,unresolvedCount: null == unresolvedCount ? _self.unresolvedCount : unresolvedCount // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiRepeatedWrong].
extension AiRepeatedWrongPatterns on AiRepeatedWrong {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiRepeatedWrong value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiRepeatedWrong() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiRepeatedWrong value)  $default,){
final _that = this;
switch (_that) {
case _AiRepeatedWrong():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiRepeatedWrong value)?  $default,){
final _that = this;
switch (_that) {
case _AiRepeatedWrong() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionCount,  int unresolvedCount,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiRepeatedWrong() when $default != null:
return $default(_that.questionCount,_that.unresolvedCount,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionCount,  int unresolvedCount,  String text)  $default,) {final _that = this;
switch (_that) {
case _AiRepeatedWrong():
return $default(_that.questionCount,_that.unresolvedCount,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionCount,  int unresolvedCount,  String text)?  $default,) {final _that = this;
switch (_that) {
case _AiRepeatedWrong() when $default != null:
return $default(_that.questionCount,_that.unresolvedCount,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiRepeatedWrong implements AiRepeatedWrong {
  const _AiRepeatedWrong({this.questionCount = 0, this.unresolvedCount = 0, this.text = ''});
  factory _AiRepeatedWrong.fromJson(Map<String, dynamic> json) => _$AiRepeatedWrongFromJson(json);

@override@JsonKey() final  int questionCount;
// 그중 마지막 시도도 오답인 문제 수
@override@JsonKey() final  int unresolvedCount;
@override@JsonKey() final  String text;

/// Create a copy of AiRepeatedWrong
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiRepeatedWrongCopyWith<_AiRepeatedWrong> get copyWith => __$AiRepeatedWrongCopyWithImpl<_AiRepeatedWrong>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiRepeatedWrongToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiRepeatedWrong&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.unresolvedCount, unresolvedCount) || other.unresolvedCount == unresolvedCount)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionCount,unresolvedCount,text);

@override
String toString() {
  return 'AiRepeatedWrong(questionCount: $questionCount, unresolvedCount: $unresolvedCount, text: $text)';
}


}

/// @nodoc
abstract mixin class _$AiRepeatedWrongCopyWith<$Res> implements $AiRepeatedWrongCopyWith<$Res> {
  factory _$AiRepeatedWrongCopyWith(_AiRepeatedWrong value, $Res Function(_AiRepeatedWrong) _then) = __$AiRepeatedWrongCopyWithImpl;
@override @useResult
$Res call({
 int questionCount, int unresolvedCount, String text
});




}
/// @nodoc
class __$AiRepeatedWrongCopyWithImpl<$Res>
    implements _$AiRepeatedWrongCopyWith<$Res> {
  __$AiRepeatedWrongCopyWithImpl(this._self, this._then);

  final _AiRepeatedWrong _self;
  final $Res Function(_AiRepeatedWrong) _then;

/// Create a copy of AiRepeatedWrong
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionCount = null,Object? unresolvedCount = null,Object? text = null,}) {
  return _then(_AiRepeatedWrong(
questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,unresolvedCount: null == unresolvedCount ? _self.unresolvedCount : unresolvedCount // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AiAnalysisReadiness {

 String get message;// 진행 대상 토픽 짧은 이름 (토픽 없으면 null)
 String? get topicName; int get solvedCount; int get targetCount;
/// Create a copy of AiAnalysisReadiness
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAnalysisReadinessCopyWith<AiAnalysisReadiness> get copyWith => _$AiAnalysisReadinessCopyWithImpl<AiAnalysisReadiness>(this as AiAnalysisReadiness, _$identity);

  /// Serializes this AiAnalysisReadiness to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAnalysisReadiness&&(identical(other.message, message) || other.message == message)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,topicName,solvedCount,targetCount);

@override
String toString() {
  return 'AiAnalysisReadiness(message: $message, topicName: $topicName, solvedCount: $solvedCount, targetCount: $targetCount)';
}


}

/// @nodoc
abstract mixin class $AiAnalysisReadinessCopyWith<$Res>  {
  factory $AiAnalysisReadinessCopyWith(AiAnalysisReadiness value, $Res Function(AiAnalysisReadiness) _then) = _$AiAnalysisReadinessCopyWithImpl;
@useResult
$Res call({
 String message, String? topicName, int solvedCount, int targetCount
});




}
/// @nodoc
class _$AiAnalysisReadinessCopyWithImpl<$Res>
    implements $AiAnalysisReadinessCopyWith<$Res> {
  _$AiAnalysisReadinessCopyWithImpl(this._self, this._then);

  final AiAnalysisReadiness _self;
  final $Res Function(AiAnalysisReadiness) _then;

/// Create a copy of AiAnalysisReadiness
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? topicName = freezed,Object? solvedCount = null,Object? targetCount = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAnalysisReadiness].
extension AiAnalysisReadinessPatterns on AiAnalysisReadiness {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAnalysisReadiness value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAnalysisReadiness() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAnalysisReadiness value)  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisReadiness():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAnalysisReadiness value)?  $default,){
final _that = this;
switch (_that) {
case _AiAnalysisReadiness() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String? topicName,  int solvedCount,  int targetCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAnalysisReadiness() when $default != null:
return $default(_that.message,_that.topicName,_that.solvedCount,_that.targetCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String? topicName,  int solvedCount,  int targetCount)  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisReadiness():
return $default(_that.message,_that.topicName,_that.solvedCount,_that.targetCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String? topicName,  int solvedCount,  int targetCount)?  $default,) {final _that = this;
switch (_that) {
case _AiAnalysisReadiness() when $default != null:
return $default(_that.message,_that.topicName,_that.solvedCount,_that.targetCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiAnalysisReadiness implements AiAnalysisReadiness {
  const _AiAnalysisReadiness({this.message = '', this.topicName, this.solvedCount = 0, this.targetCount = 0});
  factory _AiAnalysisReadiness.fromJson(Map<String, dynamic> json) => _$AiAnalysisReadinessFromJson(json);

@override@JsonKey() final  String message;
// 진행 대상 토픽 짧은 이름 (토픽 없으면 null)
@override final  String? topicName;
@override@JsonKey() final  int solvedCount;
@override@JsonKey() final  int targetCount;

/// Create a copy of AiAnalysisReadiness
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAnalysisReadinessCopyWith<_AiAnalysisReadiness> get copyWith => __$AiAnalysisReadinessCopyWithImpl<_AiAnalysisReadiness>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiAnalysisReadinessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAnalysisReadiness&&(identical(other.message, message) || other.message == message)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.targetCount, targetCount) || other.targetCount == targetCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,topicName,solvedCount,targetCount);

@override
String toString() {
  return 'AiAnalysisReadiness(message: $message, topicName: $topicName, solvedCount: $solvedCount, targetCount: $targetCount)';
}


}

/// @nodoc
abstract mixin class _$AiAnalysisReadinessCopyWith<$Res> implements $AiAnalysisReadinessCopyWith<$Res> {
  factory _$AiAnalysisReadinessCopyWith(_AiAnalysisReadiness value, $Res Function(_AiAnalysisReadiness) _then) = __$AiAnalysisReadinessCopyWithImpl;
@override @useResult
$Res call({
 String message, String? topicName, int solvedCount, int targetCount
});




}
/// @nodoc
class __$AiAnalysisReadinessCopyWithImpl<$Res>
    implements _$AiAnalysisReadinessCopyWith<$Res> {
  __$AiAnalysisReadinessCopyWithImpl(this._self, this._then);

  final _AiAnalysisReadiness _self;
  final $Res Function(_AiAnalysisReadiness) _then;

/// Create a copy of AiAnalysisReadiness
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? topicName = freezed,Object? solvedCount = null,Object? targetCount = null,}) {
  return _then(_AiAnalysisReadiness(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,targetCount: null == targetCount ? _self.targetCount : targetCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on

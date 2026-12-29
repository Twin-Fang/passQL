// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionDetail {

 String get questionUuid; String? get topicName; String? get subtopicName; int? get difficulty; String? get executionMode; String get stem;// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
 String? get figureSvg; String? get schemaDisplay; String? get schemaDdl; String? get schemaSampleData; String? get schemaIntent;// 테이블 미리보기 (구버전 서버면 빈 목록 > 화면이 DDL 원문으로 대체, #520)
 List<QuestionSchemaTable> get schemaTables; String? get answerSql; String? get hint; List<ChoiceSetSummary> get choiceSets;// 최신 출제 경향 반영 문제 ('최신 경향' 배지, 구버전 서버면 false, #523)
 bool get isLatestTrend;// 오늘의 세트 무료 체험: 무료 회원도 이 문제에서 SQL 실행·AI 해설 사용 (구버전 서버면 false, #992)
 bool get isDailySetFreeTrial;// 로그인 회원의 즐겨찾기 여부 (구버전 서버면 false, #1082)
 bool get isBookmarked;
/// Create a copy of QuestionDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionDetailCopyWith<QuestionDetail> get copyWith => _$QuestionDetailCopyWithImpl<QuestionDetail>(this as QuestionDetail, _$identity);

  /// Serializes this QuestionDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionDetail&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subtopicName, subtopicName) || other.subtopicName == subtopicName)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.executionMode, executionMode) || other.executionMode == executionMode)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&(identical(other.schemaDdl, schemaDdl) || other.schemaDdl == schemaDdl)&&(identical(other.schemaSampleData, schemaSampleData) || other.schemaSampleData == schemaSampleData)&&(identical(other.schemaIntent, schemaIntent) || other.schemaIntent == schemaIntent)&&const DeepCollectionEquality().equals(other.schemaTables, schemaTables)&&(identical(other.answerSql, answerSql) || other.answerSql == answerSql)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other.choiceSets, choiceSets)&&(identical(other.isLatestTrend, isLatestTrend) || other.isLatestTrend == isLatestTrend)&&(identical(other.isDailySetFreeTrial, isDailySetFreeTrial) || other.isDailySetFreeTrial == isDailySetFreeTrial)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,topicName,subtopicName,difficulty,executionMode,stem,figureSvg,schemaDisplay,schemaDdl,schemaSampleData,schemaIntent,const DeepCollectionEquality().hash(schemaTables),answerSql,hint,const DeepCollectionEquality().hash(choiceSets),isLatestTrend,isDailySetFreeTrial,isBookmarked);

@override
String toString() {
  return 'QuestionDetail(questionUuid: $questionUuid, topicName: $topicName, subtopicName: $subtopicName, difficulty: $difficulty, executionMode: $executionMode, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaDdl: $schemaDdl, schemaSampleData: $schemaSampleData, schemaIntent: $schemaIntent, schemaTables: $schemaTables, answerSql: $answerSql, hint: $hint, choiceSets: $choiceSets, isLatestTrend: $isLatestTrend, isDailySetFreeTrial: $isDailySetFreeTrial, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class $QuestionDetailCopyWith<$Res>  {
  factory $QuestionDetailCopyWith(QuestionDetail value, $Res Function(QuestionDetail) _then) = _$QuestionDetailCopyWithImpl;
@useResult
$Res call({
 String questionUuid, String? topicName, String? subtopicName, int? difficulty, String? executionMode, String stem, String? figureSvg, String? schemaDisplay, String? schemaDdl, String? schemaSampleData, String? schemaIntent, List<QuestionSchemaTable> schemaTables, String? answerSql, String? hint, List<ChoiceSetSummary> choiceSets, bool isLatestTrend, bool isDailySetFreeTrial, bool isBookmarked
});




}
/// @nodoc
class _$QuestionDetailCopyWithImpl<$Res>
    implements $QuestionDetailCopyWith<$Res> {
  _$QuestionDetailCopyWithImpl(this._self, this._then);

  final QuestionDetail _self;
  final $Res Function(QuestionDetail) _then;

/// Create a copy of QuestionDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,Object? topicName = freezed,Object? subtopicName = freezed,Object? difficulty = freezed,Object? executionMode = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaDdl = freezed,Object? schemaSampleData = freezed,Object? schemaIntent = freezed,Object? schemaTables = null,Object? answerSql = freezed,Object? hint = freezed,Object? choiceSets = null,Object? isLatestTrend = null,Object? isDailySetFreeTrial = null,Object? isBookmarked = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subtopicName: freezed == subtopicName ? _self.subtopicName : subtopicName // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,executionMode: freezed == executionMode ? _self.executionMode : executionMode // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaDdl: freezed == schemaDdl ? _self.schemaDdl : schemaDdl // ignore: cast_nullable_to_non_nullable
as String?,schemaSampleData: freezed == schemaSampleData ? _self.schemaSampleData : schemaSampleData // ignore: cast_nullable_to_non_nullable
as String?,schemaIntent: freezed == schemaIntent ? _self.schemaIntent : schemaIntent // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self.schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,answerSql: freezed == answerSql ? _self.answerSql : answerSql // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,choiceSets: null == choiceSets ? _self.choiceSets : choiceSets // ignore: cast_nullable_to_non_nullable
as List<ChoiceSetSummary>,isLatestTrend: null == isLatestTrend ? _self.isLatestTrend : isLatestTrend // ignore: cast_nullable_to_non_nullable
as bool,isDailySetFreeTrial: null == isDailySetFreeTrial ? _self.isDailySetFreeTrial : isDailySetFreeTrial // ignore: cast_nullable_to_non_nullable
as bool,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionDetail].
extension QuestionDetailPatterns on QuestionDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionDetail value)  $default,){
final _that = this;
switch (_that) {
case _QuestionDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionDetail value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid,  String? topicName,  String? subtopicName,  int? difficulty,  String? executionMode,  String stem,  String? figureSvg,  String? schemaDisplay,  String? schemaDdl,  String? schemaSampleData,  String? schemaIntent,  List<QuestionSchemaTable> schemaTables,  String? answerSql,  String? hint,  List<ChoiceSetSummary> choiceSets,  bool isLatestTrend,  bool isDailySetFreeTrial,  bool isBookmarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionDetail() when $default != null:
return $default(_that.questionUuid,_that.topicName,_that.subtopicName,_that.difficulty,_that.executionMode,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaDdl,_that.schemaSampleData,_that.schemaIntent,_that.schemaTables,_that.answerSql,_that.hint,_that.choiceSets,_that.isLatestTrend,_that.isDailySetFreeTrial,_that.isBookmarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid,  String? topicName,  String? subtopicName,  int? difficulty,  String? executionMode,  String stem,  String? figureSvg,  String? schemaDisplay,  String? schemaDdl,  String? schemaSampleData,  String? schemaIntent,  List<QuestionSchemaTable> schemaTables,  String? answerSql,  String? hint,  List<ChoiceSetSummary> choiceSets,  bool isLatestTrend,  bool isDailySetFreeTrial,  bool isBookmarked)  $default,) {final _that = this;
switch (_that) {
case _QuestionDetail():
return $default(_that.questionUuid,_that.topicName,_that.subtopicName,_that.difficulty,_that.executionMode,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaDdl,_that.schemaSampleData,_that.schemaIntent,_that.schemaTables,_that.answerSql,_that.hint,_that.choiceSets,_that.isLatestTrend,_that.isDailySetFreeTrial,_that.isBookmarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid,  String? topicName,  String? subtopicName,  int? difficulty,  String? executionMode,  String stem,  String? figureSvg,  String? schemaDisplay,  String? schemaDdl,  String? schemaSampleData,  String? schemaIntent,  List<QuestionSchemaTable> schemaTables,  String? answerSql,  String? hint,  List<ChoiceSetSummary> choiceSets,  bool isLatestTrend,  bool isDailySetFreeTrial,  bool isBookmarked)?  $default,) {final _that = this;
switch (_that) {
case _QuestionDetail() when $default != null:
return $default(_that.questionUuid,_that.topicName,_that.subtopicName,_that.difficulty,_that.executionMode,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaDdl,_that.schemaSampleData,_that.schemaIntent,_that.schemaTables,_that.answerSql,_that.hint,_that.choiceSets,_that.isLatestTrend,_that.isDailySetFreeTrial,_that.isBookmarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionDetail implements QuestionDetail {
  const _QuestionDetail({required this.questionUuid, this.topicName, this.subtopicName, this.difficulty, this.executionMode, required this.stem, this.figureSvg, this.schemaDisplay, this.schemaDdl, this.schemaSampleData, this.schemaIntent, final  List<QuestionSchemaTable> schemaTables = const [], this.answerSql, this.hint, final  List<ChoiceSetSummary> choiceSets = const [], this.isLatestTrend = false, this.isDailySetFreeTrial = false, this.isBookmarked = false}): _schemaTables = schemaTables,_choiceSets = choiceSets;
  factory _QuestionDetail.fromJson(Map<String, dynamic> json) => _$QuestionDetailFromJson(json);

@override final  String questionUuid;
@override final  String? topicName;
@override final  String? subtopicName;
@override final  int? difficulty;
@override final  String? executionMode;
@override final  String stem;
// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
@override final  String? figureSvg;
@override final  String? schemaDisplay;
@override final  String? schemaDdl;
@override final  String? schemaSampleData;
@override final  String? schemaIntent;
// 테이블 미리보기 (구버전 서버면 빈 목록 > 화면이 DDL 원문으로 대체, #520)
 final  List<QuestionSchemaTable> _schemaTables;
// 테이블 미리보기 (구버전 서버면 빈 목록 > 화면이 DDL 원문으로 대체, #520)
@override@JsonKey() List<QuestionSchemaTable> get schemaTables {
  if (_schemaTables is EqualUnmodifiableListView) return _schemaTables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schemaTables);
}

@override final  String? answerSql;
@override final  String? hint;
 final  List<ChoiceSetSummary> _choiceSets;
@override@JsonKey() List<ChoiceSetSummary> get choiceSets {
  if (_choiceSets is EqualUnmodifiableListView) return _choiceSets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choiceSets);
}

// 최신 출제 경향 반영 문제 ('최신 경향' 배지, 구버전 서버면 false, #523)
@override@JsonKey() final  bool isLatestTrend;
// 오늘의 세트 무료 체험: 무료 회원도 이 문제에서 SQL 실행·AI 해설 사용 (구버전 서버면 false, #992)
@override@JsonKey() final  bool isDailySetFreeTrial;
// 로그인 회원의 즐겨찾기 여부 (구버전 서버면 false, #1082)
@override@JsonKey() final  bool isBookmarked;

/// Create a copy of QuestionDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionDetailCopyWith<_QuestionDetail> get copyWith => __$QuestionDetailCopyWithImpl<_QuestionDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionDetail&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subtopicName, subtopicName) || other.subtopicName == subtopicName)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.executionMode, executionMode) || other.executionMode == executionMode)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&(identical(other.schemaDdl, schemaDdl) || other.schemaDdl == schemaDdl)&&(identical(other.schemaSampleData, schemaSampleData) || other.schemaSampleData == schemaSampleData)&&(identical(other.schemaIntent, schemaIntent) || other.schemaIntent == schemaIntent)&&const DeepCollectionEquality().equals(other._schemaTables, _schemaTables)&&(identical(other.answerSql, answerSql) || other.answerSql == answerSql)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other._choiceSets, _choiceSets)&&(identical(other.isLatestTrend, isLatestTrend) || other.isLatestTrend == isLatestTrend)&&(identical(other.isDailySetFreeTrial, isDailySetFreeTrial) || other.isDailySetFreeTrial == isDailySetFreeTrial)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid,topicName,subtopicName,difficulty,executionMode,stem,figureSvg,schemaDisplay,schemaDdl,schemaSampleData,schemaIntent,const DeepCollectionEquality().hash(_schemaTables),answerSql,hint,const DeepCollectionEquality().hash(_choiceSets),isLatestTrend,isDailySetFreeTrial,isBookmarked);

@override
String toString() {
  return 'QuestionDetail(questionUuid: $questionUuid, topicName: $topicName, subtopicName: $subtopicName, difficulty: $difficulty, executionMode: $executionMode, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaDdl: $schemaDdl, schemaSampleData: $schemaSampleData, schemaIntent: $schemaIntent, schemaTables: $schemaTables, answerSql: $answerSql, hint: $hint, choiceSets: $choiceSets, isLatestTrend: $isLatestTrend, isDailySetFreeTrial: $isDailySetFreeTrial, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class _$QuestionDetailCopyWith<$Res> implements $QuestionDetailCopyWith<$Res> {
  factory _$QuestionDetailCopyWith(_QuestionDetail value, $Res Function(_QuestionDetail) _then) = __$QuestionDetailCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid, String? topicName, String? subtopicName, int? difficulty, String? executionMode, String stem, String? figureSvg, String? schemaDisplay, String? schemaDdl, String? schemaSampleData, String? schemaIntent, List<QuestionSchemaTable> schemaTables, String? answerSql, String? hint, List<ChoiceSetSummary> choiceSets, bool isLatestTrend, bool isDailySetFreeTrial, bool isBookmarked
});




}
/// @nodoc
class __$QuestionDetailCopyWithImpl<$Res>
    implements _$QuestionDetailCopyWith<$Res> {
  __$QuestionDetailCopyWithImpl(this._self, this._then);

  final _QuestionDetail _self;
  final $Res Function(_QuestionDetail) _then;

/// Create a copy of QuestionDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,Object? topicName = freezed,Object? subtopicName = freezed,Object? difficulty = freezed,Object? executionMode = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaDdl = freezed,Object? schemaSampleData = freezed,Object? schemaIntent = freezed,Object? schemaTables = null,Object? answerSql = freezed,Object? hint = freezed,Object? choiceSets = null,Object? isLatestTrend = null,Object? isDailySetFreeTrial = null,Object? isBookmarked = null,}) {
  return _then(_QuestionDetail(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subtopicName: freezed == subtopicName ? _self.subtopicName : subtopicName // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int?,executionMode: freezed == executionMode ? _self.executionMode : executionMode // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaDdl: freezed == schemaDdl ? _self.schemaDdl : schemaDdl // ignore: cast_nullable_to_non_nullable
as String?,schemaSampleData: freezed == schemaSampleData ? _self.schemaSampleData : schemaSampleData // ignore: cast_nullable_to_non_nullable
as String?,schemaIntent: freezed == schemaIntent ? _self.schemaIntent : schemaIntent // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self._schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,answerSql: freezed == answerSql ? _self.answerSql : answerSql // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,choiceSets: null == choiceSets ? _self._choiceSets : choiceSets // ignore: cast_nullable_to_non_nullable
as List<ChoiceSetSummary>,isLatestTrend: null == isLatestTrend ? _self.isLatestTrend : isLatestTrend // ignore: cast_nullable_to_non_nullable
as bool,isDailySetFreeTrial: null == isDailySetFreeTrial ? _self.isDailySetFreeTrial : isDailySetFreeTrial // ignore: cast_nullable_to_non_nullable
as bool,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

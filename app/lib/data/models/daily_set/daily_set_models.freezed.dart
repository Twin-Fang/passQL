// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_set_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailySetTodayResponse {

 List<QuestionSummary> get questions; bool get alreadyCompleted;// 이미 완료했을 때의 정답 수. 아직이면 null.
 int? get correctCount;// 이미 완료했을 때 문제별 정답 여부(questions 순서). 기록을 못 찾은 문제는 null.
 List<bool?>? get results;// 풀다 만 세트의 문제별 오늘 첫 제출 정답 여부(questions 순서, 미제출 null). 이어 풀기용 (#566)
 List<bool?>? get answeredResults;// 이 세트의 날짜(yyyy-MM-dd): 완료 등록 때 그대로 보냄 (#1347, 구버전 서버는 null)
 String? get challengeDate;
/// Create a copy of DailySetTodayResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailySetTodayResponseCopyWith<DailySetTodayResponse> get copyWith => _$DailySetTodayResponseCopyWithImpl<DailySetTodayResponse>(this as DailySetTodayResponse, _$identity);

  /// Serializes this DailySetTodayResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailySetTodayResponse&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.alreadyCompleted, alreadyCompleted) || other.alreadyCompleted == alreadyCompleted)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&const DeepCollectionEquality().equals(other.results, results)&&const DeepCollectionEquality().equals(other.answeredResults, answeredResults)&&(identical(other.challengeDate, challengeDate) || other.challengeDate == challengeDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(questions),alreadyCompleted,correctCount,const DeepCollectionEquality().hash(results),const DeepCollectionEquality().hash(answeredResults),challengeDate);

@override
String toString() {
  return 'DailySetTodayResponse(questions: $questions, alreadyCompleted: $alreadyCompleted, correctCount: $correctCount, results: $results, answeredResults: $answeredResults, challengeDate: $challengeDate)';
}


}

/// @nodoc
abstract mixin class $DailySetTodayResponseCopyWith<$Res>  {
  factory $DailySetTodayResponseCopyWith(DailySetTodayResponse value, $Res Function(DailySetTodayResponse) _then) = _$DailySetTodayResponseCopyWithImpl;
@useResult
$Res call({
 List<QuestionSummary> questions, bool alreadyCompleted, int? correctCount, List<bool?>? results, List<bool?>? answeredResults, String? challengeDate
});




}
/// @nodoc
class _$DailySetTodayResponseCopyWithImpl<$Res>
    implements $DailySetTodayResponseCopyWith<$Res> {
  _$DailySetTodayResponseCopyWithImpl(this._self, this._then);

  final DailySetTodayResponse _self;
  final $Res Function(DailySetTodayResponse) _then;

/// Create a copy of DailySetTodayResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questions = null,Object? alreadyCompleted = null,Object? correctCount = freezed,Object? results = freezed,Object? answeredResults = freezed,Object? challengeDate = freezed,}) {
  return _then(_self.copyWith(
questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,alreadyCompleted: null == alreadyCompleted ? _self.alreadyCompleted : alreadyCompleted // ignore: cast_nullable_to_non_nullable
as bool,correctCount: freezed == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int?,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<bool?>?,answeredResults: freezed == answeredResults ? _self.answeredResults : answeredResults // ignore: cast_nullable_to_non_nullable
as List<bool?>?,challengeDate: freezed == challengeDate ? _self.challengeDate : challengeDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DailySetTodayResponse].
extension DailySetTodayResponsePatterns on DailySetTodayResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailySetTodayResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailySetTodayResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailySetTodayResponse value)  $default,){
final _that = this;
switch (_that) {
case _DailySetTodayResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailySetTodayResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DailySetTodayResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuestionSummary> questions,  bool alreadyCompleted,  int? correctCount,  List<bool?>? results,  List<bool?>? answeredResults,  String? challengeDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailySetTodayResponse() when $default != null:
return $default(_that.questions,_that.alreadyCompleted,_that.correctCount,_that.results,_that.answeredResults,_that.challengeDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuestionSummary> questions,  bool alreadyCompleted,  int? correctCount,  List<bool?>? results,  List<bool?>? answeredResults,  String? challengeDate)  $default,) {final _that = this;
switch (_that) {
case _DailySetTodayResponse():
return $default(_that.questions,_that.alreadyCompleted,_that.correctCount,_that.results,_that.answeredResults,_that.challengeDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuestionSummary> questions,  bool alreadyCompleted,  int? correctCount,  List<bool?>? results,  List<bool?>? answeredResults,  String? challengeDate)?  $default,) {final _that = this;
switch (_that) {
case _DailySetTodayResponse() when $default != null:
return $default(_that.questions,_that.alreadyCompleted,_that.correctCount,_that.results,_that.answeredResults,_that.challengeDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailySetTodayResponse implements DailySetTodayResponse {
  const _DailySetTodayResponse({final  List<QuestionSummary> questions = const [], this.alreadyCompleted = false, this.correctCount, final  List<bool?>? results, final  List<bool?>? answeredResults, this.challengeDate}): _questions = questions,_results = results,_answeredResults = answeredResults;
  factory _DailySetTodayResponse.fromJson(Map<String, dynamic> json) => _$DailySetTodayResponseFromJson(json);

 final  List<QuestionSummary> _questions;
@override@JsonKey() List<QuestionSummary> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override@JsonKey() final  bool alreadyCompleted;
// 이미 완료했을 때의 정답 수. 아직이면 null.
@override final  int? correctCount;
// 이미 완료했을 때 문제별 정답 여부(questions 순서). 기록을 못 찾은 문제는 null.
 final  List<bool?>? _results;
// 이미 완료했을 때 문제별 정답 여부(questions 순서). 기록을 못 찾은 문제는 null.
@override List<bool?>? get results {
  final value = _results;
  if (value == null) return null;
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// 풀다 만 세트의 문제별 오늘 첫 제출 정답 여부(questions 순서, 미제출 null). 이어 풀기용 (#566)
 final  List<bool?>? _answeredResults;
// 풀다 만 세트의 문제별 오늘 첫 제출 정답 여부(questions 순서, 미제출 null). 이어 풀기용 (#566)
@override List<bool?>? get answeredResults {
  final value = _answeredResults;
  if (value == null) return null;
  if (_answeredResults is EqualUnmodifiableListView) return _answeredResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// 이 세트의 날짜(yyyy-MM-dd): 완료 등록 때 그대로 보냄 (#1347, 구버전 서버는 null)
@override final  String? challengeDate;

/// Create a copy of DailySetTodayResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailySetTodayResponseCopyWith<_DailySetTodayResponse> get copyWith => __$DailySetTodayResponseCopyWithImpl<_DailySetTodayResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailySetTodayResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailySetTodayResponse&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.alreadyCompleted, alreadyCompleted) || other.alreadyCompleted == alreadyCompleted)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&const DeepCollectionEquality().equals(other._results, _results)&&const DeepCollectionEquality().equals(other._answeredResults, _answeredResults)&&(identical(other.challengeDate, challengeDate) || other.challengeDate == challengeDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questions),alreadyCompleted,correctCount,const DeepCollectionEquality().hash(_results),const DeepCollectionEquality().hash(_answeredResults),challengeDate);

@override
String toString() {
  return 'DailySetTodayResponse(questions: $questions, alreadyCompleted: $alreadyCompleted, correctCount: $correctCount, results: $results, answeredResults: $answeredResults, challengeDate: $challengeDate)';
}


}

/// @nodoc
abstract mixin class _$DailySetTodayResponseCopyWith<$Res> implements $DailySetTodayResponseCopyWith<$Res> {
  factory _$DailySetTodayResponseCopyWith(_DailySetTodayResponse value, $Res Function(_DailySetTodayResponse) _then) = __$DailySetTodayResponseCopyWithImpl;
@override @useResult
$Res call({
 List<QuestionSummary> questions, bool alreadyCompleted, int? correctCount, List<bool?>? results, List<bool?>? answeredResults, String? challengeDate
});




}
/// @nodoc
class __$DailySetTodayResponseCopyWithImpl<$Res>
    implements _$DailySetTodayResponseCopyWith<$Res> {
  __$DailySetTodayResponseCopyWithImpl(this._self, this._then);

  final _DailySetTodayResponse _self;
  final $Res Function(_DailySetTodayResponse) _then;

/// Create a copy of DailySetTodayResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questions = null,Object? alreadyCompleted = null,Object? correctCount = freezed,Object? results = freezed,Object? answeredResults = freezed,Object? challengeDate = freezed,}) {
  return _then(_DailySetTodayResponse(
questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,alreadyCompleted: null == alreadyCompleted ? _self.alreadyCompleted : alreadyCompleted // ignore: cast_nullable_to_non_nullable
as bool,correctCount: freezed == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int?,results: freezed == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<bool?>?,answeredResults: freezed == answeredResults ? _self._answeredResults : answeredResults // ignore: cast_nullable_to_non_nullable
as List<bool?>?,challengeDate: freezed == challengeDate ? _self.challengeDate : challengeDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DailySetCompleteResponse {

 int get correctCount; int get rank; int get totalParticipants;
/// Create a copy of DailySetCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailySetCompleteResponseCopyWith<DailySetCompleteResponse> get copyWith => _$DailySetCompleteResponseCopyWithImpl<DailySetCompleteResponse>(this as DailySetCompleteResponse, _$identity);

  /// Serializes this DailySetCompleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailySetCompleteResponse&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalParticipants, totalParticipants) || other.totalParticipants == totalParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,correctCount,rank,totalParticipants);

@override
String toString() {
  return 'DailySetCompleteResponse(correctCount: $correctCount, rank: $rank, totalParticipants: $totalParticipants)';
}


}

/// @nodoc
abstract mixin class $DailySetCompleteResponseCopyWith<$Res>  {
  factory $DailySetCompleteResponseCopyWith(DailySetCompleteResponse value, $Res Function(DailySetCompleteResponse) _then) = _$DailySetCompleteResponseCopyWithImpl;
@useResult
$Res call({
 int correctCount, int rank, int totalParticipants
});




}
/// @nodoc
class _$DailySetCompleteResponseCopyWithImpl<$Res>
    implements $DailySetCompleteResponseCopyWith<$Res> {
  _$DailySetCompleteResponseCopyWithImpl(this._self, this._then);

  final DailySetCompleteResponse _self;
  final $Res Function(DailySetCompleteResponse) _then;

/// Create a copy of DailySetCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? correctCount = null,Object? rank = null,Object? totalParticipants = null,}) {
  return _then(_self.copyWith(
correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,totalParticipants: null == totalParticipants ? _self.totalParticipants : totalParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailySetCompleteResponse].
extension DailySetCompleteResponsePatterns on DailySetCompleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailySetCompleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailySetCompleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailySetCompleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _DailySetCompleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailySetCompleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DailySetCompleteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int correctCount,  int rank,  int totalParticipants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailySetCompleteResponse() when $default != null:
return $default(_that.correctCount,_that.rank,_that.totalParticipants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int correctCount,  int rank,  int totalParticipants)  $default,) {final _that = this;
switch (_that) {
case _DailySetCompleteResponse():
return $default(_that.correctCount,_that.rank,_that.totalParticipants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int correctCount,  int rank,  int totalParticipants)?  $default,) {final _that = this;
switch (_that) {
case _DailySetCompleteResponse() when $default != null:
return $default(_that.correctCount,_that.rank,_that.totalParticipants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailySetCompleteResponse implements DailySetCompleteResponse {
  const _DailySetCompleteResponse({required this.correctCount, required this.rank, required this.totalParticipants});
  factory _DailySetCompleteResponse.fromJson(Map<String, dynamic> json) => _$DailySetCompleteResponseFromJson(json);

@override final  int correctCount;
@override final  int rank;
@override final  int totalParticipants;

/// Create a copy of DailySetCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailySetCompleteResponseCopyWith<_DailySetCompleteResponse> get copyWith => __$DailySetCompleteResponseCopyWithImpl<_DailySetCompleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailySetCompleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailySetCompleteResponse&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.totalParticipants, totalParticipants) || other.totalParticipants == totalParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,correctCount,rank,totalParticipants);

@override
String toString() {
  return 'DailySetCompleteResponse(correctCount: $correctCount, rank: $rank, totalParticipants: $totalParticipants)';
}


}

/// @nodoc
abstract mixin class _$DailySetCompleteResponseCopyWith<$Res> implements $DailySetCompleteResponseCopyWith<$Res> {
  factory _$DailySetCompleteResponseCopyWith(_DailySetCompleteResponse value, $Res Function(_DailySetCompleteResponse) _then) = __$DailySetCompleteResponseCopyWithImpl;
@override @useResult
$Res call({
 int correctCount, int rank, int totalParticipants
});




}
/// @nodoc
class __$DailySetCompleteResponseCopyWithImpl<$Res>
    implements _$DailySetCompleteResponseCopyWith<$Res> {
  __$DailySetCompleteResponseCopyWithImpl(this._self, this._then);

  final _DailySetCompleteResponse _self;
  final $Res Function(_DailySetCompleteResponse) _then;

/// Create a copy of DailySetCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? correctCount = null,Object? rank = null,Object? totalParticipants = null,}) {
  return _then(_DailySetCompleteResponse(
correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,totalParticipants: null == totalParticipants ? _self.totalParticipants : totalParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LeaderboardEntry {

 int get rank; String get nickname; int get correctCount;
/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardEntryCopyWith<LeaderboardEntry> get copyWith => _$LeaderboardEntryCopyWithImpl<LeaderboardEntry>(this as LeaderboardEntry, _$identity);

  /// Serializes this LeaderboardEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardEntry&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,nickname,correctCount);

@override
String toString() {
  return 'LeaderboardEntry(rank: $rank, nickname: $nickname, correctCount: $correctCount)';
}


}

/// @nodoc
abstract mixin class $LeaderboardEntryCopyWith<$Res>  {
  factory $LeaderboardEntryCopyWith(LeaderboardEntry value, $Res Function(LeaderboardEntry) _then) = _$LeaderboardEntryCopyWithImpl;
@useResult
$Res call({
 int rank, String nickname, int correctCount
});




}
/// @nodoc
class _$LeaderboardEntryCopyWithImpl<$Res>
    implements $LeaderboardEntryCopyWith<$Res> {
  _$LeaderboardEntryCopyWithImpl(this._self, this._then);

  final LeaderboardEntry _self;
  final $Res Function(LeaderboardEntry) _then;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? nickname = null,Object? correctCount = null,}) {
  return _then(_self.copyWith(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardEntry].
extension LeaderboardEntryPatterns on LeaderboardEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardEntry value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  String nickname,  int correctCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that.rank,_that.nickname,_that.correctCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  String nickname,  int correctCount)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntry():
return $default(_that.rank,_that.nickname,_that.correctCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  String nickname,  int correctCount)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that.rank,_that.nickname,_that.correctCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardEntry implements LeaderboardEntry {
  const _LeaderboardEntry({required this.rank, required this.nickname, required this.correctCount});
  factory _LeaderboardEntry.fromJson(Map<String, dynamic> json) => _$LeaderboardEntryFromJson(json);

@override final  int rank;
@override final  String nickname;
@override final  int correctCount;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardEntryCopyWith<_LeaderboardEntry> get copyWith => __$LeaderboardEntryCopyWithImpl<_LeaderboardEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardEntry&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,nickname,correctCount);

@override
String toString() {
  return 'LeaderboardEntry(rank: $rank, nickname: $nickname, correctCount: $correctCount)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardEntryCopyWith<$Res> implements $LeaderboardEntryCopyWith<$Res> {
  factory _$LeaderboardEntryCopyWith(_LeaderboardEntry value, $Res Function(_LeaderboardEntry) _then) = __$LeaderboardEntryCopyWithImpl;
@override @useResult
$Res call({
 int rank, String nickname, int correctCount
});




}
/// @nodoc
class __$LeaderboardEntryCopyWithImpl<$Res>
    implements _$LeaderboardEntryCopyWith<$Res> {
  __$LeaderboardEntryCopyWithImpl(this._self, this._then);

  final _LeaderboardEntry _self;
  final $Res Function(_LeaderboardEntry) _then;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? nickname = null,Object? correctCount = null,}) {
  return _then(_LeaderboardEntry(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LeaderboardResponse {

// 서버는 날짜(yyyy-MM-dd)를 내려준다. 화면은 문자열 그대로 보여준다.
 String? get date; List<LeaderboardEntry> get entries;// 내가 오늘 완료하지 않았으면 null.
 LeaderboardEntry? get myEntry;// 순위 대상 전체 인원 (entries 는 상위 100명까지, 구버전 서버는 0)
 int get totalParticipants;
/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardResponseCopyWith<LeaderboardResponse> get copyWith => _$LeaderboardResponseCopyWithImpl<LeaderboardResponse>(this as LeaderboardResponse, _$identity);

  /// Serializes this LeaderboardResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardResponse&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.myEntry, myEntry) || other.myEntry == myEntry)&&(identical(other.totalParticipants, totalParticipants) || other.totalParticipants == totalParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(entries),myEntry,totalParticipants);

@override
String toString() {
  return 'LeaderboardResponse(date: $date, entries: $entries, myEntry: $myEntry, totalParticipants: $totalParticipants)';
}


}

/// @nodoc
abstract mixin class $LeaderboardResponseCopyWith<$Res>  {
  factory $LeaderboardResponseCopyWith(LeaderboardResponse value, $Res Function(LeaderboardResponse) _then) = _$LeaderboardResponseCopyWithImpl;
@useResult
$Res call({
 String? date, List<LeaderboardEntry> entries, LeaderboardEntry? myEntry, int totalParticipants
});


$LeaderboardEntryCopyWith<$Res>? get myEntry;

}
/// @nodoc
class _$LeaderboardResponseCopyWithImpl<$Res>
    implements $LeaderboardResponseCopyWith<$Res> {
  _$LeaderboardResponseCopyWithImpl(this._self, this._then);

  final LeaderboardResponse _self;
  final $Res Function(LeaderboardResponse) _then;

/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? entries = null,Object? myEntry = freezed,Object? totalParticipants = null,}) {
  return _then(_self.copyWith(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,myEntry: freezed == myEntry ? _self.myEntry : myEntry // ignore: cast_nullable_to_non_nullable
as LeaderboardEntry?,totalParticipants: null == totalParticipants ? _self.totalParticipants : totalParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderboardEntryCopyWith<$Res>? get myEntry {
    if (_self.myEntry == null) {
    return null;
  }

  return $LeaderboardEntryCopyWith<$Res>(_self.myEntry!, (value) {
    return _then(_self.copyWith(myEntry: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaderboardResponse].
extension LeaderboardResponsePatterns on LeaderboardResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardResponse value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? date,  List<LeaderboardEntry> entries,  LeaderboardEntry? myEntry,  int totalParticipants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardResponse() when $default != null:
return $default(_that.date,_that.entries,_that.myEntry,_that.totalParticipants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? date,  List<LeaderboardEntry> entries,  LeaderboardEntry? myEntry,  int totalParticipants)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardResponse():
return $default(_that.date,_that.entries,_that.myEntry,_that.totalParticipants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? date,  List<LeaderboardEntry> entries,  LeaderboardEntry? myEntry,  int totalParticipants)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardResponse() when $default != null:
return $default(_that.date,_that.entries,_that.myEntry,_that.totalParticipants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardResponse implements LeaderboardResponse {
  const _LeaderboardResponse({this.date, final  List<LeaderboardEntry> entries = const [], this.myEntry, this.totalParticipants = 0}): _entries = entries;
  factory _LeaderboardResponse.fromJson(Map<String, dynamic> json) => _$LeaderboardResponseFromJson(json);

// 서버는 날짜(yyyy-MM-dd)를 내려준다. 화면은 문자열 그대로 보여준다.
@override final  String? date;
 final  List<LeaderboardEntry> _entries;
@override@JsonKey() List<LeaderboardEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

// 내가 오늘 완료하지 않았으면 null.
@override final  LeaderboardEntry? myEntry;
// 순위 대상 전체 인원 (entries 는 상위 100명까지, 구버전 서버는 0)
@override@JsonKey() final  int totalParticipants;

/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardResponseCopyWith<_LeaderboardResponse> get copyWith => __$LeaderboardResponseCopyWithImpl<_LeaderboardResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardResponse&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.myEntry, myEntry) || other.myEntry == myEntry)&&(identical(other.totalParticipants, totalParticipants) || other.totalParticipants == totalParticipants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_entries),myEntry,totalParticipants);

@override
String toString() {
  return 'LeaderboardResponse(date: $date, entries: $entries, myEntry: $myEntry, totalParticipants: $totalParticipants)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardResponseCopyWith<$Res> implements $LeaderboardResponseCopyWith<$Res> {
  factory _$LeaderboardResponseCopyWith(_LeaderboardResponse value, $Res Function(_LeaderboardResponse) _then) = __$LeaderboardResponseCopyWithImpl;
@override @useResult
$Res call({
 String? date, List<LeaderboardEntry> entries, LeaderboardEntry? myEntry, int totalParticipants
});


@override $LeaderboardEntryCopyWith<$Res>? get myEntry;

}
/// @nodoc
class __$LeaderboardResponseCopyWithImpl<$Res>
    implements _$LeaderboardResponseCopyWith<$Res> {
  __$LeaderboardResponseCopyWithImpl(this._self, this._then);

  final _LeaderboardResponse _self;
  final $Res Function(_LeaderboardResponse) _then;

/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? entries = null,Object? myEntry = freezed,Object? totalParticipants = null,}) {
  return _then(_LeaderboardResponse(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,myEntry: freezed == myEntry ? _self.myEntry : myEntry // ignore: cast_nullable_to_non_nullable
as LeaderboardEntry?,totalParticipants: null == totalParticipants ? _self.totalParticipants : totalParticipants // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LeaderboardResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaderboardEntryCopyWith<$Res>? get myEntry {
    if (_self.myEntry == null) {
    return null;
  }

  return $LeaderboardEntryCopyWith<$Res>(_self.myEntry!, (value) {
    return _then(_self.copyWith(myEntry: value));
  });
}
}

// dart format on

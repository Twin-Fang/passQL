// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_comment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AiCommentResponse {

// 옛 앱 호환 글 코멘트 (analysis 없을 때 표시)
 String get comment; String? get generatedAt; AiStatsAnalysis? get analysis;
/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiCommentResponseCopyWith<AiCommentResponse> get copyWith => _$AiCommentResponseCopyWithImpl<AiCommentResponse>(this as AiCommentResponse, _$identity);

  /// Serializes this AiCommentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiCommentResponse&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.analysis, analysis) || other.analysis == analysis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,comment,generatedAt,analysis);

@override
String toString() {
  return 'AiCommentResponse(comment: $comment, generatedAt: $generatedAt, analysis: $analysis)';
}


}

/// @nodoc
abstract mixin class $AiCommentResponseCopyWith<$Res>  {
  factory $AiCommentResponseCopyWith(AiCommentResponse value, $Res Function(AiCommentResponse) _then) = _$AiCommentResponseCopyWithImpl;
@useResult
$Res call({
 String comment, String? generatedAt, AiStatsAnalysis? analysis
});


$AiStatsAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class _$AiCommentResponseCopyWithImpl<$Res>
    implements $AiCommentResponseCopyWith<$Res> {
  _$AiCommentResponseCopyWithImpl(this._self, this._then);

  final AiCommentResponse _self;
  final $Res Function(AiCommentResponse) _then;

/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? comment = null,Object? generatedAt = freezed,Object? analysis = freezed,}) {
  return _then(_self.copyWith(
comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,generatedAt: freezed == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as String?,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as AiStatsAnalysis?,
  ));
}
/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiStatsAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $AiStatsAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}


/// Adds pattern-matching-related methods to [AiCommentResponse].
extension AiCommentResponsePatterns on AiCommentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiCommentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiCommentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiCommentResponse value)  $default,){
final _that = this;
switch (_that) {
case _AiCommentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiCommentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AiCommentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String comment,  String? generatedAt,  AiStatsAnalysis? analysis)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiCommentResponse() when $default != null:
return $default(_that.comment,_that.generatedAt,_that.analysis);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String comment,  String? generatedAt,  AiStatsAnalysis? analysis)  $default,) {final _that = this;
switch (_that) {
case _AiCommentResponse():
return $default(_that.comment,_that.generatedAt,_that.analysis);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String comment,  String? generatedAt,  AiStatsAnalysis? analysis)?  $default,) {final _that = this;
switch (_that) {
case _AiCommentResponse() when $default != null:
return $default(_that.comment,_that.generatedAt,_that.analysis);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiCommentResponse implements AiCommentResponse {
  const _AiCommentResponse({required this.comment, this.generatedAt, this.analysis});
  factory _AiCommentResponse.fromJson(Map<String, dynamic> json) => _$AiCommentResponseFromJson(json);

// 옛 앱 호환 글 코멘트 (analysis 없을 때 표시)
@override final  String comment;
@override final  String? generatedAt;
@override final  AiStatsAnalysis? analysis;

/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiCommentResponseCopyWith<_AiCommentResponse> get copyWith => __$AiCommentResponseCopyWithImpl<_AiCommentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiCommentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiCommentResponse&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.analysis, analysis) || other.analysis == analysis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,comment,generatedAt,analysis);

@override
String toString() {
  return 'AiCommentResponse(comment: $comment, generatedAt: $generatedAt, analysis: $analysis)';
}


}

/// @nodoc
abstract mixin class _$AiCommentResponseCopyWith<$Res> implements $AiCommentResponseCopyWith<$Res> {
  factory _$AiCommentResponseCopyWith(_AiCommentResponse value, $Res Function(_AiCommentResponse) _then) = __$AiCommentResponseCopyWithImpl;
@override @useResult
$Res call({
 String comment, String? generatedAt, AiStatsAnalysis? analysis
});


@override $AiStatsAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class __$AiCommentResponseCopyWithImpl<$Res>
    implements _$AiCommentResponseCopyWith<$Res> {
  __$AiCommentResponseCopyWithImpl(this._self, this._then);

  final _AiCommentResponse _self;
  final $Res Function(_AiCommentResponse) _then;

/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? comment = null,Object? generatedAt = freezed,Object? analysis = freezed,}) {
  return _then(_AiCommentResponse(
comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,generatedAt: freezed == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as String?,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as AiStatsAnalysis?,
  ));
}

/// Create a copy of AiCommentResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiStatsAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $AiStatsAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}

// dart format on

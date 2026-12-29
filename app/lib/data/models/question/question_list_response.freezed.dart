// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionListResponse {

 List<QuestionSummary> get content; int get totalElements; int get totalPages; int get number; bool get last;
/// Create a copy of QuestionListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionListResponseCopyWith<QuestionListResponse> get copyWith => _$QuestionListResponseCopyWithImpl<QuestionListResponse>(this as QuestionListResponse, _$identity);

  /// Serializes this QuestionListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionListResponse&&const DeepCollectionEquality().equals(other.content, content)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.number, number) || other.number == number)&&(identical(other.last, last) || other.last == last));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(content),totalElements,totalPages,number,last);

@override
String toString() {
  return 'QuestionListResponse(content: $content, totalElements: $totalElements, totalPages: $totalPages, number: $number, last: $last)';
}


}

/// @nodoc
abstract mixin class $QuestionListResponseCopyWith<$Res>  {
  factory $QuestionListResponseCopyWith(QuestionListResponse value, $Res Function(QuestionListResponse) _then) = _$QuestionListResponseCopyWithImpl;
@useResult
$Res call({
 List<QuestionSummary> content, int totalElements, int totalPages, int number, bool last
});




}
/// @nodoc
class _$QuestionListResponseCopyWithImpl<$Res>
    implements $QuestionListResponseCopyWith<$Res> {
  _$QuestionListResponseCopyWithImpl(this._self, this._then);

  final QuestionListResponse _self;
  final $Res Function(QuestionListResponse) _then;

/// Create a copy of QuestionListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? totalElements = null,Object? totalPages = null,Object? number = null,Object? last = null,}) {
  return _then(_self.copyWith(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionListResponse].
extension QuestionListResponsePatterns on QuestionListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionListResponse value)  $default,){
final _that = this;
switch (_that) {
case _QuestionListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuestionSummary> content,  int totalElements,  int totalPages,  int number,  bool last)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionListResponse() when $default != null:
return $default(_that.content,_that.totalElements,_that.totalPages,_that.number,_that.last);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuestionSummary> content,  int totalElements,  int totalPages,  int number,  bool last)  $default,) {final _that = this;
switch (_that) {
case _QuestionListResponse():
return $default(_that.content,_that.totalElements,_that.totalPages,_that.number,_that.last);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuestionSummary> content,  int totalElements,  int totalPages,  int number,  bool last)?  $default,) {final _that = this;
switch (_that) {
case _QuestionListResponse() when $default != null:
return $default(_that.content,_that.totalElements,_that.totalPages,_that.number,_that.last);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionListResponse implements QuestionListResponse {
  const _QuestionListResponse({required final  List<QuestionSummary> content, required this.totalElements, required this.totalPages, required this.number, required this.last}): _content = content;
  factory _QuestionListResponse.fromJson(Map<String, dynamic> json) => _$QuestionListResponseFromJson(json);

 final  List<QuestionSummary> _content;
@override List<QuestionSummary> get content {
  if (_content is EqualUnmodifiableListView) return _content;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_content);
}

@override final  int totalElements;
@override final  int totalPages;
@override final  int number;
@override final  bool last;

/// Create a copy of QuestionListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionListResponseCopyWith<_QuestionListResponse> get copyWith => __$QuestionListResponseCopyWithImpl<_QuestionListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionListResponse&&const DeepCollectionEquality().equals(other._content, _content)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.number, number) || other.number == number)&&(identical(other.last, last) || other.last == last));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),totalElements,totalPages,number,last);

@override
String toString() {
  return 'QuestionListResponse(content: $content, totalElements: $totalElements, totalPages: $totalPages, number: $number, last: $last)';
}


}

/// @nodoc
abstract mixin class _$QuestionListResponseCopyWith<$Res> implements $QuestionListResponseCopyWith<$Res> {
  factory _$QuestionListResponseCopyWith(_QuestionListResponse value, $Res Function(_QuestionListResponse) _then) = __$QuestionListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<QuestionSummary> content, int totalElements, int totalPages, int number, bool last
});




}
/// @nodoc
class __$QuestionListResponseCopyWithImpl<$Res>
    implements _$QuestionListResponseCopyWith<$Res> {
  __$QuestionListResponseCopyWithImpl(this._self, this._then);

  final _QuestionListResponse _self;
  final $Res Function(_QuestionListResponse) _then;

/// Create a copy of QuestionListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? totalElements = null,Object? totalPages = null,Object? number = null,Object? last = null,}) {
  return _then(_QuestionListResponse(
content: null == content ? _self._content : content // ignore: cast_nullable_to_non_nullable
as List<QuestionSummary>,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

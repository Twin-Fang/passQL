// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_notice_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppNoticePage {

 List<AppNotice> get notices; int get page; bool get hasNextPage;
/// Create a copy of AppNoticePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNoticePageCopyWith<AppNoticePage> get copyWith => _$AppNoticePageCopyWithImpl<AppNoticePage>(this as AppNoticePage, _$identity);

  /// Serializes this AppNoticePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNoticePage&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),page,hasNextPage);

@override
String toString() {
  return 'AppNoticePage(notices: $notices, page: $page, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class $AppNoticePageCopyWith<$Res>  {
  factory $AppNoticePageCopyWith(AppNoticePage value, $Res Function(AppNoticePage) _then) = _$AppNoticePageCopyWithImpl;
@useResult
$Res call({
 List<AppNotice> notices, int page, bool hasNextPage
});




}
/// @nodoc
class _$AppNoticePageCopyWithImpl<$Res>
    implements $AppNoticePageCopyWith<$Res> {
  _$AppNoticePageCopyWithImpl(this._self, this._then);

  final AppNoticePage _self;
  final $Res Function(AppNoticePage) _then;

/// Create a copy of AppNoticePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? page = null,Object? hasNextPage = null,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<AppNotice>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNoticePage].
extension AppNoticePagePatterns on AppNoticePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNoticePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNoticePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNoticePage value)  $default,){
final _that = this;
switch (_that) {
case _AppNoticePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNoticePage value)?  $default,){
final _that = this;
switch (_that) {
case _AppNoticePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AppNotice> notices,  int page,  bool hasNextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNoticePage() when $default != null:
return $default(_that.notices,_that.page,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AppNotice> notices,  int page,  bool hasNextPage)  $default,) {final _that = this;
switch (_that) {
case _AppNoticePage():
return $default(_that.notices,_that.page,_that.hasNextPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AppNotice> notices,  int page,  bool hasNextPage)?  $default,) {final _that = this;
switch (_that) {
case _AppNoticePage() when $default != null:
return $default(_that.notices,_that.page,_that.hasNextPage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNoticePage implements AppNoticePage {
  const _AppNoticePage({final  List<AppNotice> notices = const [], this.page = 0, this.hasNextPage = false}): _notices = notices;
  factory _AppNoticePage.fromJson(Map<String, dynamic> json) => _$AppNoticePageFromJson(json);

 final  List<AppNotice> _notices;
@override@JsonKey() List<AppNotice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasNextPage;

/// Create a copy of AppNoticePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNoticePageCopyWith<_AppNoticePage> get copyWith => __$AppNoticePageCopyWithImpl<_AppNoticePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNoticePageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNoticePage&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),page,hasNextPage);

@override
String toString() {
  return 'AppNoticePage(notices: $notices, page: $page, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class _$AppNoticePageCopyWith<$Res> implements $AppNoticePageCopyWith<$Res> {
  factory _$AppNoticePageCopyWith(_AppNoticePage value, $Res Function(_AppNoticePage) _then) = __$AppNoticePageCopyWithImpl;
@override @useResult
$Res call({
 List<AppNotice> notices, int page, bool hasNextPage
});




}
/// @nodoc
class __$AppNoticePageCopyWithImpl<$Res>
    implements _$AppNoticePageCopyWith<$Res> {
  __$AppNoticePageCopyWithImpl(this._self, this._then);

  final _AppNoticePage _self;
  final $Res Function(_AppNoticePage) _then;

/// Create a copy of AppNoticePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? page = null,Object? hasNextPage = null,}) {
  return _then(_AppNoticePage(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<AppNotice>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

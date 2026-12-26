// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppPlatformVersionPolicy {

 String get minimumVersion; String get recommendedVersion; String? get storeUrl;
/// Create a copy of AppPlatformVersionPolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppPlatformVersionPolicyCopyWith<AppPlatformVersionPolicy> get copyWith => _$AppPlatformVersionPolicyCopyWithImpl<AppPlatformVersionPolicy>(this as AppPlatformVersionPolicy, _$identity);

  /// Serializes this AppPlatformVersionPolicy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppPlatformVersionPolicy&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.recommendedVersion, recommendedVersion) || other.recommendedVersion == recommendedVersion)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minimumVersion,recommendedVersion,storeUrl);

@override
String toString() {
  return 'AppPlatformVersionPolicy(minimumVersion: $minimumVersion, recommendedVersion: $recommendedVersion, storeUrl: $storeUrl)';
}


}

/// @nodoc
abstract mixin class $AppPlatformVersionPolicyCopyWith<$Res>  {
  factory $AppPlatformVersionPolicyCopyWith(AppPlatformVersionPolicy value, $Res Function(AppPlatformVersionPolicy) _then) = _$AppPlatformVersionPolicyCopyWithImpl;
@useResult
$Res call({
 String minimumVersion, String recommendedVersion, String? storeUrl
});




}
/// @nodoc
class _$AppPlatformVersionPolicyCopyWithImpl<$Res>
    implements $AppPlatformVersionPolicyCopyWith<$Res> {
  _$AppPlatformVersionPolicyCopyWithImpl(this._self, this._then);

  final AppPlatformVersionPolicy _self;
  final $Res Function(AppPlatformVersionPolicy) _then;

/// Create a copy of AppPlatformVersionPolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minimumVersion = null,Object? recommendedVersion = null,Object? storeUrl = freezed,}) {
  return _then(_self.copyWith(
minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,recommendedVersion: null == recommendedVersion ? _self.recommendedVersion : recommendedVersion // ignore: cast_nullable_to_non_nullable
as String,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppPlatformVersionPolicy].
extension AppPlatformVersionPolicyPatterns on AppPlatformVersionPolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppPlatformVersionPolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppPlatformVersionPolicy value)  $default,){
final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppPlatformVersionPolicy value)?  $default,){
final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String minimumVersion,  String recommendedVersion,  String? storeUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy() when $default != null:
return $default(_that.minimumVersion,_that.recommendedVersion,_that.storeUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String minimumVersion,  String recommendedVersion,  String? storeUrl)  $default,) {final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy():
return $default(_that.minimumVersion,_that.recommendedVersion,_that.storeUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String minimumVersion,  String recommendedVersion,  String? storeUrl)?  $default,) {final _that = this;
switch (_that) {
case _AppPlatformVersionPolicy() when $default != null:
return $default(_that.minimumVersion,_that.recommendedVersion,_that.storeUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppPlatformVersionPolicy implements AppPlatformVersionPolicy {
  const _AppPlatformVersionPolicy({this.minimumVersion = '0.0.0', this.recommendedVersion = '0.0.0', this.storeUrl});
  factory _AppPlatformVersionPolicy.fromJson(Map<String, dynamic> json) => _$AppPlatformVersionPolicyFromJson(json);

@override@JsonKey() final  String minimumVersion;
@override@JsonKey() final  String recommendedVersion;
@override final  String? storeUrl;

/// Create a copy of AppPlatformVersionPolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppPlatformVersionPolicyCopyWith<_AppPlatformVersionPolicy> get copyWith => __$AppPlatformVersionPolicyCopyWithImpl<_AppPlatformVersionPolicy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppPlatformVersionPolicyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppPlatformVersionPolicy&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.recommendedVersion, recommendedVersion) || other.recommendedVersion == recommendedVersion)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minimumVersion,recommendedVersion,storeUrl);

@override
String toString() {
  return 'AppPlatformVersionPolicy(minimumVersion: $minimumVersion, recommendedVersion: $recommendedVersion, storeUrl: $storeUrl)';
}


}

/// @nodoc
abstract mixin class _$AppPlatformVersionPolicyCopyWith<$Res> implements $AppPlatformVersionPolicyCopyWith<$Res> {
  factory _$AppPlatformVersionPolicyCopyWith(_AppPlatformVersionPolicy value, $Res Function(_AppPlatformVersionPolicy) _then) = __$AppPlatformVersionPolicyCopyWithImpl;
@override @useResult
$Res call({
 String minimumVersion, String recommendedVersion, String? storeUrl
});




}
/// @nodoc
class __$AppPlatformVersionPolicyCopyWithImpl<$Res>
    implements _$AppPlatformVersionPolicyCopyWith<$Res> {
  __$AppPlatformVersionPolicyCopyWithImpl(this._self, this._then);

  final _AppPlatformVersionPolicy _self;
  final $Res Function(_AppPlatformVersionPolicy) _then;

/// Create a copy of AppPlatformVersionPolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minimumVersion = null,Object? recommendedVersion = null,Object? storeUrl = freezed,}) {
  return _then(_AppPlatformVersionPolicy(
minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,recommendedVersion: null == recommendedVersion ? _self.recommendedVersion : recommendedVersion // ignore: cast_nullable_to_non_nullable
as String,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppMaintenanceStatus {

 bool get isUnderMaintenance; String get message;
/// Create a copy of AppMaintenanceStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppMaintenanceStatusCopyWith<AppMaintenanceStatus> get copyWith => _$AppMaintenanceStatusCopyWithImpl<AppMaintenanceStatus>(this as AppMaintenanceStatus, _$identity);

  /// Serializes this AppMaintenanceStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppMaintenanceStatus&&(identical(other.isUnderMaintenance, isUnderMaintenance) || other.isUnderMaintenance == isUnderMaintenance)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isUnderMaintenance,message);

@override
String toString() {
  return 'AppMaintenanceStatus(isUnderMaintenance: $isUnderMaintenance, message: $message)';
}


}

/// @nodoc
abstract mixin class $AppMaintenanceStatusCopyWith<$Res>  {
  factory $AppMaintenanceStatusCopyWith(AppMaintenanceStatus value, $Res Function(AppMaintenanceStatus) _then) = _$AppMaintenanceStatusCopyWithImpl;
@useResult
$Res call({
 bool isUnderMaintenance, String message
});




}
/// @nodoc
class _$AppMaintenanceStatusCopyWithImpl<$Res>
    implements $AppMaintenanceStatusCopyWith<$Res> {
  _$AppMaintenanceStatusCopyWithImpl(this._self, this._then);

  final AppMaintenanceStatus _self;
  final $Res Function(AppMaintenanceStatus) _then;

/// Create a copy of AppMaintenanceStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isUnderMaintenance = null,Object? message = null,}) {
  return _then(_self.copyWith(
isUnderMaintenance: null == isUnderMaintenance ? _self.isUnderMaintenance : isUnderMaintenance // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppMaintenanceStatus].
extension AppMaintenanceStatusPatterns on AppMaintenanceStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppMaintenanceStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppMaintenanceStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppMaintenanceStatus value)  $default,){
final _that = this;
switch (_that) {
case _AppMaintenanceStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppMaintenanceStatus value)?  $default,){
final _that = this;
switch (_that) {
case _AppMaintenanceStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isUnderMaintenance,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppMaintenanceStatus() when $default != null:
return $default(_that.isUnderMaintenance,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isUnderMaintenance,  String message)  $default,) {final _that = this;
switch (_that) {
case _AppMaintenanceStatus():
return $default(_that.isUnderMaintenance,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isUnderMaintenance,  String message)?  $default,) {final _that = this;
switch (_that) {
case _AppMaintenanceStatus() when $default != null:
return $default(_that.isUnderMaintenance,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppMaintenanceStatus implements AppMaintenanceStatus {
  const _AppMaintenanceStatus({this.isUnderMaintenance = false, this.message = ''});
  factory _AppMaintenanceStatus.fromJson(Map<String, dynamic> json) => _$AppMaintenanceStatusFromJson(json);

@override@JsonKey() final  bool isUnderMaintenance;
@override@JsonKey() final  String message;

/// Create a copy of AppMaintenanceStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppMaintenanceStatusCopyWith<_AppMaintenanceStatus> get copyWith => __$AppMaintenanceStatusCopyWithImpl<_AppMaintenanceStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppMaintenanceStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppMaintenanceStatus&&(identical(other.isUnderMaintenance, isUnderMaintenance) || other.isUnderMaintenance == isUnderMaintenance)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isUnderMaintenance,message);

@override
String toString() {
  return 'AppMaintenanceStatus(isUnderMaintenance: $isUnderMaintenance, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AppMaintenanceStatusCopyWith<$Res> implements $AppMaintenanceStatusCopyWith<$Res> {
  factory _$AppMaintenanceStatusCopyWith(_AppMaintenanceStatus value, $Res Function(_AppMaintenanceStatus) _then) = __$AppMaintenanceStatusCopyWithImpl;
@override @useResult
$Res call({
 bool isUnderMaintenance, String message
});




}
/// @nodoc
class __$AppMaintenanceStatusCopyWithImpl<$Res>
    implements _$AppMaintenanceStatusCopyWith<$Res> {
  __$AppMaintenanceStatusCopyWithImpl(this._self, this._then);

  final _AppMaintenanceStatus _self;
  final $Res Function(_AppMaintenanceStatus) _then;

/// Create a copy of AppMaintenanceStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isUnderMaintenance = null,Object? message = null,}) {
  return _then(_AppMaintenanceStatus(
isUnderMaintenance: null == isUnderMaintenance ? _self.isUnderMaintenance : isUnderMaintenance // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppNotice {

 String get noticeUuid; String get title; String get body; bool get isImportant; DateTime? get publishedAt;
/// Create a copy of AppNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNoticeCopyWith<AppNotice> get copyWith => _$AppNoticeCopyWithImpl<AppNotice>(this as AppNotice, _$identity);

  /// Serializes this AppNotice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotice&&(identical(other.noticeUuid, noticeUuid) || other.noticeUuid == noticeUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.isImportant, isImportant) || other.isImportant == isImportant)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noticeUuid,title,body,isImportant,publishedAt);

@override
String toString() {
  return 'AppNotice(noticeUuid: $noticeUuid, title: $title, body: $body, isImportant: $isImportant, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class $AppNoticeCopyWith<$Res>  {
  factory $AppNoticeCopyWith(AppNotice value, $Res Function(AppNotice) _then) = _$AppNoticeCopyWithImpl;
@useResult
$Res call({
 String noticeUuid, String title, String body, bool isImportant, DateTime? publishedAt
});




}
/// @nodoc
class _$AppNoticeCopyWithImpl<$Res>
    implements $AppNoticeCopyWith<$Res> {
  _$AppNoticeCopyWithImpl(this._self, this._then);

  final AppNotice _self;
  final $Res Function(AppNotice) _then;

/// Create a copy of AppNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noticeUuid = null,Object? title = null,Object? body = null,Object? isImportant = null,Object? publishedAt = freezed,}) {
  return _then(_self.copyWith(
noticeUuid: null == noticeUuid ? _self.noticeUuid : noticeUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isImportant: null == isImportant ? _self.isImportant : isImportant // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotice].
extension AppNoticePatterns on AppNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotice value)  $default,){
final _that = this;
switch (_that) {
case _AppNotice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotice value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noticeUuid,  String title,  String body,  bool isImportant,  DateTime? publishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotice() when $default != null:
return $default(_that.noticeUuid,_that.title,_that.body,_that.isImportant,_that.publishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noticeUuid,  String title,  String body,  bool isImportant,  DateTime? publishedAt)  $default,) {final _that = this;
switch (_that) {
case _AppNotice():
return $default(_that.noticeUuid,_that.title,_that.body,_that.isImportant,_that.publishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noticeUuid,  String title,  String body,  bool isImportant,  DateTime? publishedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppNotice() when $default != null:
return $default(_that.noticeUuid,_that.title,_that.body,_that.isImportant,_that.publishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotice implements AppNotice {
  const _AppNotice({required this.noticeUuid, required this.title, required this.body, this.isImportant = false, this.publishedAt});
  factory _AppNotice.fromJson(Map<String, dynamic> json) => _$AppNoticeFromJson(json);

@override final  String noticeUuid;
@override final  String title;
@override final  String body;
@override@JsonKey() final  bool isImportant;
@override final  DateTime? publishedAt;

/// Create a copy of AppNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNoticeCopyWith<_AppNotice> get copyWith => __$AppNoticeCopyWithImpl<_AppNotice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNoticeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotice&&(identical(other.noticeUuid, noticeUuid) || other.noticeUuid == noticeUuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.isImportant, isImportant) || other.isImportant == isImportant)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noticeUuid,title,body,isImportant,publishedAt);

@override
String toString() {
  return 'AppNotice(noticeUuid: $noticeUuid, title: $title, body: $body, isImportant: $isImportant, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class _$AppNoticeCopyWith<$Res> implements $AppNoticeCopyWith<$Res> {
  factory _$AppNoticeCopyWith(_AppNotice value, $Res Function(_AppNotice) _then) = __$AppNoticeCopyWithImpl;
@override @useResult
$Res call({
 String noticeUuid, String title, String body, bool isImportant, DateTime? publishedAt
});




}
/// @nodoc
class __$AppNoticeCopyWithImpl<$Res>
    implements _$AppNoticeCopyWith<$Res> {
  __$AppNoticeCopyWithImpl(this._self, this._then);

  final _AppNotice _self;
  final $Res Function(_AppNotice) _then;

/// Create a copy of AppNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeUuid = null,Object? title = null,Object? body = null,Object? isImportant = null,Object? publishedAt = freezed,}) {
  return _then(_AppNotice(
noticeUuid: null == noticeUuid ? _self.noticeUuid : noticeUuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isImportant: null == isImportant ? _self.isImportant : isImportant // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$BusinessInfo {

 String? get companyName; String? get representativeName; String? get registrationNumber; String? get contactEmail; String? get mailOrderSalesNumber;
/// Create a copy of BusinessInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessInfoCopyWith<BusinessInfo> get copyWith => _$BusinessInfoCopyWithImpl<BusinessInfo>(this as BusinessInfo, _$identity);

  /// Serializes this BusinessInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessInfo&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.representativeName, representativeName) || other.representativeName == representativeName)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.mailOrderSalesNumber, mailOrderSalesNumber) || other.mailOrderSalesNumber == mailOrderSalesNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,companyName,representativeName,registrationNumber,contactEmail,mailOrderSalesNumber);

@override
String toString() {
  return 'BusinessInfo(companyName: $companyName, representativeName: $representativeName, registrationNumber: $registrationNumber, contactEmail: $contactEmail, mailOrderSalesNumber: $mailOrderSalesNumber)';
}


}

/// @nodoc
abstract mixin class $BusinessInfoCopyWith<$Res>  {
  factory $BusinessInfoCopyWith(BusinessInfo value, $Res Function(BusinessInfo) _then) = _$BusinessInfoCopyWithImpl;
@useResult
$Res call({
 String? companyName, String? representativeName, String? registrationNumber, String? contactEmail, String? mailOrderSalesNumber
});




}
/// @nodoc
class _$BusinessInfoCopyWithImpl<$Res>
    implements $BusinessInfoCopyWith<$Res> {
  _$BusinessInfoCopyWithImpl(this._self, this._then);

  final BusinessInfo _self;
  final $Res Function(BusinessInfo) _then;

/// Create a copy of BusinessInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyName = freezed,Object? representativeName = freezed,Object? registrationNumber = freezed,Object? contactEmail = freezed,Object? mailOrderSalesNumber = freezed,}) {
  return _then(_self.copyWith(
companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,representativeName: freezed == representativeName ? _self.representativeName : representativeName // ignore: cast_nullable_to_non_nullable
as String?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,mailOrderSalesNumber: freezed == mailOrderSalesNumber ? _self.mailOrderSalesNumber : mailOrderSalesNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessInfo].
extension BusinessInfoPatterns on BusinessInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessInfo value)  $default,){
final _that = this;
switch (_that) {
case _BusinessInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessInfo value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? companyName,  String? representativeName,  String? registrationNumber,  String? contactEmail,  String? mailOrderSalesNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessInfo() when $default != null:
return $default(_that.companyName,_that.representativeName,_that.registrationNumber,_that.contactEmail,_that.mailOrderSalesNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? companyName,  String? representativeName,  String? registrationNumber,  String? contactEmail,  String? mailOrderSalesNumber)  $default,) {final _that = this;
switch (_that) {
case _BusinessInfo():
return $default(_that.companyName,_that.representativeName,_that.registrationNumber,_that.contactEmail,_that.mailOrderSalesNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? companyName,  String? representativeName,  String? registrationNumber,  String? contactEmail,  String? mailOrderSalesNumber)?  $default,) {final _that = this;
switch (_that) {
case _BusinessInfo() when $default != null:
return $default(_that.companyName,_that.representativeName,_that.registrationNumber,_that.contactEmail,_that.mailOrderSalesNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessInfo implements BusinessInfo {
  const _BusinessInfo({this.companyName, this.representativeName, this.registrationNumber, this.contactEmail, this.mailOrderSalesNumber});
  factory _BusinessInfo.fromJson(Map<String, dynamic> json) => _$BusinessInfoFromJson(json);

@override final  String? companyName;
@override final  String? representativeName;
@override final  String? registrationNumber;
@override final  String? contactEmail;
@override final  String? mailOrderSalesNumber;

/// Create a copy of BusinessInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessInfoCopyWith<_BusinessInfo> get copyWith => __$BusinessInfoCopyWithImpl<_BusinessInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessInfo&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.representativeName, representativeName) || other.representativeName == representativeName)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.mailOrderSalesNumber, mailOrderSalesNumber) || other.mailOrderSalesNumber == mailOrderSalesNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,companyName,representativeName,registrationNumber,contactEmail,mailOrderSalesNumber);

@override
String toString() {
  return 'BusinessInfo(companyName: $companyName, representativeName: $representativeName, registrationNumber: $registrationNumber, contactEmail: $contactEmail, mailOrderSalesNumber: $mailOrderSalesNumber)';
}


}

/// @nodoc
abstract mixin class _$BusinessInfoCopyWith<$Res> implements $BusinessInfoCopyWith<$Res> {
  factory _$BusinessInfoCopyWith(_BusinessInfo value, $Res Function(_BusinessInfo) _then) = __$BusinessInfoCopyWithImpl;
@override @useResult
$Res call({
 String? companyName, String? representativeName, String? registrationNumber, String? contactEmail, String? mailOrderSalesNumber
});




}
/// @nodoc
class __$BusinessInfoCopyWithImpl<$Res>
    implements _$BusinessInfoCopyWith<$Res> {
  __$BusinessInfoCopyWithImpl(this._self, this._then);

  final _BusinessInfo _self;
  final $Res Function(_BusinessInfo) _then;

/// Create a copy of BusinessInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyName = freezed,Object? representativeName = freezed,Object? registrationNumber = freezed,Object? contactEmail = freezed,Object? mailOrderSalesNumber = freezed,}) {
  return _then(_BusinessInfo(
companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,representativeName: freezed == representativeName ? _self.representativeName : representativeName // ignore: cast_nullable_to_non_nullable
as String?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,contactEmail: freezed == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String?,mailOrderSalesNumber: freezed == mailOrderSalesNumber ? _self.mailOrderSalesNumber : mailOrderSalesNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppConfig {

 AppPlatformVersionPolicy get ios; AppPlatformVersionPolicy get android; AppMaintenanceStatus get maintenance; List<AppNotice> get notices;// 서버 결제 스위치 (false 면 잠금·칩·시트를 그리지 않음)
 bool get isAndroidBillingEnabled;// 사업자 정보 (구버전 서버면 빈 값 > 섹션 숨김)
 BusinessInfo get businessInfo;// 잠금화면 문제 (#990): 전체 스위치(false 면 메뉴 숨김), 기본 간격(분, 0 = 매번), 실행형 출제 여부
 bool get isLockScreenEnabled; int get lockScreenDefaultIntervalMinutes; bool get isLockScreenExecutableIncluded;
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);

  /// Serializes this AppConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.ios, ios) || other.ios == ios)&&(identical(other.android, android) || other.android == android)&&(identical(other.maintenance, maintenance) || other.maintenance == maintenance)&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.isAndroidBillingEnabled, isAndroidBillingEnabled) || other.isAndroidBillingEnabled == isAndroidBillingEnabled)&&(identical(other.businessInfo, businessInfo) || other.businessInfo == businessInfo)&&(identical(other.isLockScreenEnabled, isLockScreenEnabled) || other.isLockScreenEnabled == isLockScreenEnabled)&&(identical(other.lockScreenDefaultIntervalMinutes, lockScreenDefaultIntervalMinutes) || other.lockScreenDefaultIntervalMinutes == lockScreenDefaultIntervalMinutes)&&(identical(other.isLockScreenExecutableIncluded, isLockScreenExecutableIncluded) || other.isLockScreenExecutableIncluded == isLockScreenExecutableIncluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ios,android,maintenance,const DeepCollectionEquality().hash(notices),isAndroidBillingEnabled,businessInfo,isLockScreenEnabled,lockScreenDefaultIntervalMinutes,isLockScreenExecutableIncluded);

@override
String toString() {
  return 'AppConfig(ios: $ios, android: $android, maintenance: $maintenance, notices: $notices, isAndroidBillingEnabled: $isAndroidBillingEnabled, businessInfo: $businessInfo, isLockScreenEnabled: $isLockScreenEnabled, lockScreenDefaultIntervalMinutes: $lockScreenDefaultIntervalMinutes, isLockScreenExecutableIncluded: $isLockScreenExecutableIncluded)';
}


}

/// @nodoc
abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
 AppPlatformVersionPolicy ios, AppPlatformVersionPolicy android, AppMaintenanceStatus maintenance, List<AppNotice> notices, bool isAndroidBillingEnabled, BusinessInfo businessInfo, bool isLockScreenEnabled, int lockScreenDefaultIntervalMinutes, bool isLockScreenExecutableIncluded
});


$AppPlatformVersionPolicyCopyWith<$Res> get ios;$AppPlatformVersionPolicyCopyWith<$Res> get android;$AppMaintenanceStatusCopyWith<$Res> get maintenance;$BusinessInfoCopyWith<$Res> get businessInfo;

}
/// @nodoc
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ios = null,Object? android = null,Object? maintenance = null,Object? notices = null,Object? isAndroidBillingEnabled = null,Object? businessInfo = null,Object? isLockScreenEnabled = null,Object? lockScreenDefaultIntervalMinutes = null,Object? isLockScreenExecutableIncluded = null,}) {
  return _then(_self.copyWith(
ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as AppPlatformVersionPolicy,android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AppPlatformVersionPolicy,maintenance: null == maintenance ? _self.maintenance : maintenance // ignore: cast_nullable_to_non_nullable
as AppMaintenanceStatus,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<AppNotice>,isAndroidBillingEnabled: null == isAndroidBillingEnabled ? _self.isAndroidBillingEnabled : isAndroidBillingEnabled // ignore: cast_nullable_to_non_nullable
as bool,businessInfo: null == businessInfo ? _self.businessInfo : businessInfo // ignore: cast_nullable_to_non_nullable
as BusinessInfo,isLockScreenEnabled: null == isLockScreenEnabled ? _self.isLockScreenEnabled : isLockScreenEnabled // ignore: cast_nullable_to_non_nullable
as bool,lockScreenDefaultIntervalMinutes: null == lockScreenDefaultIntervalMinutes ? _self.lockScreenDefaultIntervalMinutes : lockScreenDefaultIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,isLockScreenExecutableIncluded: null == isLockScreenExecutableIncluded ? _self.isLockScreenExecutableIncluded : isLockScreenExecutableIncluded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppPlatformVersionPolicyCopyWith<$Res> get ios {
  
  return $AppPlatformVersionPolicyCopyWith<$Res>(_self.ios, (value) {
    return _then(_self.copyWith(ios: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppPlatformVersionPolicyCopyWith<$Res> get android {
  
  return $AppPlatformVersionPolicyCopyWith<$Res>(_self.android, (value) {
    return _then(_self.copyWith(android: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppMaintenanceStatusCopyWith<$Res> get maintenance {
  
  return $AppMaintenanceStatusCopyWith<$Res>(_self.maintenance, (value) {
    return _then(_self.copyWith(maintenance: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessInfoCopyWith<$Res> get businessInfo {
  
  return $BusinessInfoCopyWith<$Res>(_self.businessInfo, (value) {
    return _then(_self.copyWith(businessInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppConfig].
extension AppConfigPatterns on AppConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppPlatformVersionPolicy ios,  AppPlatformVersionPolicy android,  AppMaintenanceStatus maintenance,  List<AppNotice> notices,  bool isAndroidBillingEnabled,  BusinessInfo businessInfo,  bool isLockScreenEnabled,  int lockScreenDefaultIntervalMinutes,  bool isLockScreenExecutableIncluded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.ios,_that.android,_that.maintenance,_that.notices,_that.isAndroidBillingEnabled,_that.businessInfo,_that.isLockScreenEnabled,_that.lockScreenDefaultIntervalMinutes,_that.isLockScreenExecutableIncluded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppPlatformVersionPolicy ios,  AppPlatformVersionPolicy android,  AppMaintenanceStatus maintenance,  List<AppNotice> notices,  bool isAndroidBillingEnabled,  BusinessInfo businessInfo,  bool isLockScreenEnabled,  int lockScreenDefaultIntervalMinutes,  bool isLockScreenExecutableIncluded)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.ios,_that.android,_that.maintenance,_that.notices,_that.isAndroidBillingEnabled,_that.businessInfo,_that.isLockScreenEnabled,_that.lockScreenDefaultIntervalMinutes,_that.isLockScreenExecutableIncluded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppPlatformVersionPolicy ios,  AppPlatformVersionPolicy android,  AppMaintenanceStatus maintenance,  List<AppNotice> notices,  bool isAndroidBillingEnabled,  BusinessInfo businessInfo,  bool isLockScreenEnabled,  int lockScreenDefaultIntervalMinutes,  bool isLockScreenExecutableIncluded)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.ios,_that.android,_that.maintenance,_that.notices,_that.isAndroidBillingEnabled,_that.businessInfo,_that.isLockScreenEnabled,_that.lockScreenDefaultIntervalMinutes,_that.isLockScreenExecutableIncluded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppConfig implements AppConfig {
  const _AppConfig({this.ios = const AppPlatformVersionPolicy(), this.android = const AppPlatformVersionPolicy(), this.maintenance = const AppMaintenanceStatus(), final  List<AppNotice> notices = const [], this.isAndroidBillingEnabled = false, this.businessInfo = const BusinessInfo(), this.isLockScreenEnabled = false, this.lockScreenDefaultIntervalMinutes = 30, this.isLockScreenExecutableIncluded = true}): _notices = notices;
  factory _AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);

@override@JsonKey() final  AppPlatformVersionPolicy ios;
@override@JsonKey() final  AppPlatformVersionPolicy android;
@override@JsonKey() final  AppMaintenanceStatus maintenance;
 final  List<AppNotice> _notices;
@override@JsonKey() List<AppNotice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

// 서버 결제 스위치 (false 면 잠금·칩·시트를 그리지 않음)
@override@JsonKey() final  bool isAndroidBillingEnabled;
// 사업자 정보 (구버전 서버면 빈 값 > 섹션 숨김)
@override@JsonKey() final  BusinessInfo businessInfo;
// 잠금화면 문제 (#990): 전체 스위치(false 면 메뉴 숨김), 기본 간격(분, 0 = 매번), 실행형 출제 여부
@override@JsonKey() final  bool isLockScreenEnabled;
@override@JsonKey() final  int lockScreenDefaultIntervalMinutes;
@override@JsonKey() final  bool isLockScreenExecutableIncluded;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.ios, ios) || other.ios == ios)&&(identical(other.android, android) || other.android == android)&&(identical(other.maintenance, maintenance) || other.maintenance == maintenance)&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.isAndroidBillingEnabled, isAndroidBillingEnabled) || other.isAndroidBillingEnabled == isAndroidBillingEnabled)&&(identical(other.businessInfo, businessInfo) || other.businessInfo == businessInfo)&&(identical(other.isLockScreenEnabled, isLockScreenEnabled) || other.isLockScreenEnabled == isLockScreenEnabled)&&(identical(other.lockScreenDefaultIntervalMinutes, lockScreenDefaultIntervalMinutes) || other.lockScreenDefaultIntervalMinutes == lockScreenDefaultIntervalMinutes)&&(identical(other.isLockScreenExecutableIncluded, isLockScreenExecutableIncluded) || other.isLockScreenExecutableIncluded == isLockScreenExecutableIncluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ios,android,maintenance,const DeepCollectionEquality().hash(_notices),isAndroidBillingEnabled,businessInfo,isLockScreenEnabled,lockScreenDefaultIntervalMinutes,isLockScreenExecutableIncluded);

@override
String toString() {
  return 'AppConfig(ios: $ios, android: $android, maintenance: $maintenance, notices: $notices, isAndroidBillingEnabled: $isAndroidBillingEnabled, businessInfo: $businessInfo, isLockScreenEnabled: $isLockScreenEnabled, lockScreenDefaultIntervalMinutes: $lockScreenDefaultIntervalMinutes, isLockScreenExecutableIncluded: $isLockScreenExecutableIncluded)';
}


}

/// @nodoc
abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
 AppPlatformVersionPolicy ios, AppPlatformVersionPolicy android, AppMaintenanceStatus maintenance, List<AppNotice> notices, bool isAndroidBillingEnabled, BusinessInfo businessInfo, bool isLockScreenEnabled, int lockScreenDefaultIntervalMinutes, bool isLockScreenExecutableIncluded
});


@override $AppPlatformVersionPolicyCopyWith<$Res> get ios;@override $AppPlatformVersionPolicyCopyWith<$Res> get android;@override $AppMaintenanceStatusCopyWith<$Res> get maintenance;@override $BusinessInfoCopyWith<$Res> get businessInfo;

}
/// @nodoc
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ios = null,Object? android = null,Object? maintenance = null,Object? notices = null,Object? isAndroidBillingEnabled = null,Object? businessInfo = null,Object? isLockScreenEnabled = null,Object? lockScreenDefaultIntervalMinutes = null,Object? isLockScreenExecutableIncluded = null,}) {
  return _then(_AppConfig(
ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as AppPlatformVersionPolicy,android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AppPlatformVersionPolicy,maintenance: null == maintenance ? _self.maintenance : maintenance // ignore: cast_nullable_to_non_nullable
as AppMaintenanceStatus,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<AppNotice>,isAndroidBillingEnabled: null == isAndroidBillingEnabled ? _self.isAndroidBillingEnabled : isAndroidBillingEnabled // ignore: cast_nullable_to_non_nullable
as bool,businessInfo: null == businessInfo ? _self.businessInfo : businessInfo // ignore: cast_nullable_to_non_nullable
as BusinessInfo,isLockScreenEnabled: null == isLockScreenEnabled ? _self.isLockScreenEnabled : isLockScreenEnabled // ignore: cast_nullable_to_non_nullable
as bool,lockScreenDefaultIntervalMinutes: null == lockScreenDefaultIntervalMinutes ? _self.lockScreenDefaultIntervalMinutes : lockScreenDefaultIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,isLockScreenExecutableIncluded: null == isLockScreenExecutableIncluded ? _self.isLockScreenExecutableIncluded : isLockScreenExecutableIncluded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppPlatformVersionPolicyCopyWith<$Res> get ios {
  
  return $AppPlatformVersionPolicyCopyWith<$Res>(_self.ios, (value) {
    return _then(_self.copyWith(ios: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppPlatformVersionPolicyCopyWith<$Res> get android {
  
  return $AppPlatformVersionPolicyCopyWith<$Res>(_self.android, (value) {
    return _then(_self.copyWith(android: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppMaintenanceStatusCopyWith<$Res> get maintenance {
  
  return $AppMaintenanceStatusCopyWith<$Res>(_self.maintenance, (value) {
    return _then(_self.copyWith(maintenance: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BusinessInfoCopyWith<$Res> get businessInfo {
  
  return $BusinessInfoCopyWith<$Res>(_self.businessInfo, (value) {
    return _then(_self.copyWith(businessInfo: value));
  });
}
}

// dart format on

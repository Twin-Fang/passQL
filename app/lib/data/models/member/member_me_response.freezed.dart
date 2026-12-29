// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_me_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberMeResponse {

 String get memberUuid; String get nickname;// 서버에 새 값이 생겨도 앱이 깨지지 않도록 모르는 값은 practice 로 받는다.
@JsonKey(unknownEnumValue: ChoiceGenerationMode.practice) ChoiceGenerationMode? get choiceGenerationMode; DateTime? get nicknameChangedAt;// 로그인 제공자 서버 값 (GOOGLE, APPLE, KAKAO, NAVER, GITHUB): 탈퇴 연결 해제 분기 기준
 String? get authProvider;// 제공자 회원 식별자 (GOOGLE·APPLE 은 Firebase uid): 탈퇴 재인증 계정 대조 기준
 String? get providerUserId;// 가입 시각 (KST): 계정 화면 가입일 (#816)
 DateTime? get createdAt;// 가린 이메일 (예: sq***@kakao.com, 이메일 없는 제공자면 null, #816)
 String? get maskedEmail;// 회원 번호 표시값 (PQL- + UUID 앞 8자리 대문자): 문의 때 회원 확인 (#816)
 String? get memberCode;// 소셜 계정 이메일 원문 (본인 응답 전용, 없으면 null): 계정 화면 로그인 방법 (#908)
 String? get email;// 소셜 계정 프로필 이미지 https 주소 (없으면 null > 닉네임 첫 글자): 프로필 머리 (#908)
 String? get profileImageUrl;
/// Create a copy of MemberMeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberMeResponseCopyWith<MemberMeResponse> get copyWith => _$MemberMeResponseCopyWithImpl<MemberMeResponse>(this as MemberMeResponse, _$identity);

  /// Serializes this MemberMeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberMeResponse&&(identical(other.memberUuid, memberUuid) || other.memberUuid == memberUuid)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.choiceGenerationMode, choiceGenerationMode) || other.choiceGenerationMode == choiceGenerationMode)&&(identical(other.nicknameChangedAt, nicknameChangedAt) || other.nicknameChangedAt == nicknameChangedAt)&&(identical(other.authProvider, authProvider) || other.authProvider == authProvider)&&(identical(other.providerUserId, providerUserId) || other.providerUserId == providerUserId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.maskedEmail, maskedEmail) || other.maskedEmail == maskedEmail)&&(identical(other.memberCode, memberCode) || other.memberCode == memberCode)&&(identical(other.email, email) || other.email == email)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberUuid,nickname,choiceGenerationMode,nicknameChangedAt,authProvider,providerUserId,createdAt,maskedEmail,memberCode,email,profileImageUrl);

@override
String toString() {
  return 'MemberMeResponse(memberUuid: $memberUuid, nickname: $nickname, choiceGenerationMode: $choiceGenerationMode, nicknameChangedAt: $nicknameChangedAt, authProvider: $authProvider, providerUserId: $providerUserId, createdAt: $createdAt, maskedEmail: $maskedEmail, memberCode: $memberCode, email: $email, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class $MemberMeResponseCopyWith<$Res>  {
  factory $MemberMeResponseCopyWith(MemberMeResponse value, $Res Function(MemberMeResponse) _then) = _$MemberMeResponseCopyWithImpl;
@useResult
$Res call({
 String memberUuid, String nickname,@JsonKey(unknownEnumValue: ChoiceGenerationMode.practice) ChoiceGenerationMode? choiceGenerationMode, DateTime? nicknameChangedAt, String? authProvider, String? providerUserId, DateTime? createdAt, String? maskedEmail, String? memberCode, String? email, String? profileImageUrl
});




}
/// @nodoc
class _$MemberMeResponseCopyWithImpl<$Res>
    implements $MemberMeResponseCopyWith<$Res> {
  _$MemberMeResponseCopyWithImpl(this._self, this._then);

  final MemberMeResponse _self;
  final $Res Function(MemberMeResponse) _then;

/// Create a copy of MemberMeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? memberUuid = null,Object? nickname = null,Object? choiceGenerationMode = freezed,Object? nicknameChangedAt = freezed,Object? authProvider = freezed,Object? providerUserId = freezed,Object? createdAt = freezed,Object? maskedEmail = freezed,Object? memberCode = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(_self.copyWith(
memberUuid: null == memberUuid ? _self.memberUuid : memberUuid // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,choiceGenerationMode: freezed == choiceGenerationMode ? _self.choiceGenerationMode : choiceGenerationMode // ignore: cast_nullable_to_non_nullable
as ChoiceGenerationMode?,nicknameChangedAt: freezed == nicknameChangedAt ? _self.nicknameChangedAt : nicknameChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authProvider: freezed == authProvider ? _self.authProvider : authProvider // ignore: cast_nullable_to_non_nullable
as String?,providerUserId: freezed == providerUserId ? _self.providerUserId : providerUserId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maskedEmail: freezed == maskedEmail ? _self.maskedEmail : maskedEmail // ignore: cast_nullable_to_non_nullable
as String?,memberCode: freezed == memberCode ? _self.memberCode : memberCode // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberMeResponse].
extension MemberMeResponsePatterns on MemberMeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberMeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberMeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberMeResponse value)  $default,){
final _that = this;
switch (_that) {
case _MemberMeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberMeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MemberMeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String memberUuid,  String nickname, @JsonKey(unknownEnumValue: ChoiceGenerationMode.practice)  ChoiceGenerationMode? choiceGenerationMode,  DateTime? nicknameChangedAt,  String? authProvider,  String? providerUserId,  DateTime? createdAt,  String? maskedEmail,  String? memberCode,  String? email,  String? profileImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberMeResponse() when $default != null:
return $default(_that.memberUuid,_that.nickname,_that.choiceGenerationMode,_that.nicknameChangedAt,_that.authProvider,_that.providerUserId,_that.createdAt,_that.maskedEmail,_that.memberCode,_that.email,_that.profileImageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String memberUuid,  String nickname, @JsonKey(unknownEnumValue: ChoiceGenerationMode.practice)  ChoiceGenerationMode? choiceGenerationMode,  DateTime? nicknameChangedAt,  String? authProvider,  String? providerUserId,  DateTime? createdAt,  String? maskedEmail,  String? memberCode,  String? email,  String? profileImageUrl)  $default,) {final _that = this;
switch (_that) {
case _MemberMeResponse():
return $default(_that.memberUuid,_that.nickname,_that.choiceGenerationMode,_that.nicknameChangedAt,_that.authProvider,_that.providerUserId,_that.createdAt,_that.maskedEmail,_that.memberCode,_that.email,_that.profileImageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String memberUuid,  String nickname, @JsonKey(unknownEnumValue: ChoiceGenerationMode.practice)  ChoiceGenerationMode? choiceGenerationMode,  DateTime? nicknameChangedAt,  String? authProvider,  String? providerUserId,  DateTime? createdAt,  String? maskedEmail,  String? memberCode,  String? email,  String? profileImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _MemberMeResponse() when $default != null:
return $default(_that.memberUuid,_that.nickname,_that.choiceGenerationMode,_that.nicknameChangedAt,_that.authProvider,_that.providerUserId,_that.createdAt,_that.maskedEmail,_that.memberCode,_that.email,_that.profileImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberMeResponse implements MemberMeResponse {
  const _MemberMeResponse({required this.memberUuid, required this.nickname, @JsonKey(unknownEnumValue: ChoiceGenerationMode.practice) this.choiceGenerationMode, this.nicknameChangedAt, this.authProvider, this.providerUserId, this.createdAt, this.maskedEmail, this.memberCode, this.email, this.profileImageUrl});
  factory _MemberMeResponse.fromJson(Map<String, dynamic> json) => _$MemberMeResponseFromJson(json);

@override final  String memberUuid;
@override final  String nickname;
// 서버에 새 값이 생겨도 앱이 깨지지 않도록 모르는 값은 practice 로 받는다.
@override@JsonKey(unknownEnumValue: ChoiceGenerationMode.practice) final  ChoiceGenerationMode? choiceGenerationMode;
@override final  DateTime? nicknameChangedAt;
// 로그인 제공자 서버 값 (GOOGLE, APPLE, KAKAO, NAVER, GITHUB): 탈퇴 연결 해제 분기 기준
@override final  String? authProvider;
// 제공자 회원 식별자 (GOOGLE·APPLE 은 Firebase uid): 탈퇴 재인증 계정 대조 기준
@override final  String? providerUserId;
// 가입 시각 (KST): 계정 화면 가입일 (#816)
@override final  DateTime? createdAt;
// 가린 이메일 (예: sq***@kakao.com, 이메일 없는 제공자면 null, #816)
@override final  String? maskedEmail;
// 회원 번호 표시값 (PQL- + UUID 앞 8자리 대문자): 문의 때 회원 확인 (#816)
@override final  String? memberCode;
// 소셜 계정 이메일 원문 (본인 응답 전용, 없으면 null): 계정 화면 로그인 방법 (#908)
@override final  String? email;
// 소셜 계정 프로필 이미지 https 주소 (없으면 null > 닉네임 첫 글자): 프로필 머리 (#908)
@override final  String? profileImageUrl;

/// Create a copy of MemberMeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberMeResponseCopyWith<_MemberMeResponse> get copyWith => __$MemberMeResponseCopyWithImpl<_MemberMeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberMeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberMeResponse&&(identical(other.memberUuid, memberUuid) || other.memberUuid == memberUuid)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.choiceGenerationMode, choiceGenerationMode) || other.choiceGenerationMode == choiceGenerationMode)&&(identical(other.nicknameChangedAt, nicknameChangedAt) || other.nicknameChangedAt == nicknameChangedAt)&&(identical(other.authProvider, authProvider) || other.authProvider == authProvider)&&(identical(other.providerUserId, providerUserId) || other.providerUserId == providerUserId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.maskedEmail, maskedEmail) || other.maskedEmail == maskedEmail)&&(identical(other.memberCode, memberCode) || other.memberCode == memberCode)&&(identical(other.email, email) || other.email == email)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,memberUuid,nickname,choiceGenerationMode,nicknameChangedAt,authProvider,providerUserId,createdAt,maskedEmail,memberCode,email,profileImageUrl);

@override
String toString() {
  return 'MemberMeResponse(memberUuid: $memberUuid, nickname: $nickname, choiceGenerationMode: $choiceGenerationMode, nicknameChangedAt: $nicknameChangedAt, authProvider: $authProvider, providerUserId: $providerUserId, createdAt: $createdAt, maskedEmail: $maskedEmail, memberCode: $memberCode, email: $email, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class _$MemberMeResponseCopyWith<$Res> implements $MemberMeResponseCopyWith<$Res> {
  factory _$MemberMeResponseCopyWith(_MemberMeResponse value, $Res Function(_MemberMeResponse) _then) = __$MemberMeResponseCopyWithImpl;
@override @useResult
$Res call({
 String memberUuid, String nickname,@JsonKey(unknownEnumValue: ChoiceGenerationMode.practice) ChoiceGenerationMode? choiceGenerationMode, DateTime? nicknameChangedAt, String? authProvider, String? providerUserId, DateTime? createdAt, String? maskedEmail, String? memberCode, String? email, String? profileImageUrl
});




}
/// @nodoc
class __$MemberMeResponseCopyWithImpl<$Res>
    implements _$MemberMeResponseCopyWith<$Res> {
  __$MemberMeResponseCopyWithImpl(this._self, this._then);

  final _MemberMeResponse _self;
  final $Res Function(_MemberMeResponse) _then;

/// Create a copy of MemberMeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? memberUuid = null,Object? nickname = null,Object? choiceGenerationMode = freezed,Object? nicknameChangedAt = freezed,Object? authProvider = freezed,Object? providerUserId = freezed,Object? createdAt = freezed,Object? maskedEmail = freezed,Object? memberCode = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(_MemberMeResponse(
memberUuid: null == memberUuid ? _self.memberUuid : memberUuid // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,choiceGenerationMode: freezed == choiceGenerationMode ? _self.choiceGenerationMode : choiceGenerationMode // ignore: cast_nullable_to_non_nullable
as ChoiceGenerationMode?,nicknameChangedAt: freezed == nicknameChangedAt ? _self.nicknameChangedAt : nicknameChangedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authProvider: freezed == authProvider ? _self.authProvider : authProvider // ignore: cast_nullable_to_non_nullable
as String?,providerUserId: freezed == providerUserId ? _self.providerUserId : providerUserId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maskedEmail: freezed == maskedEmail ? _self.maskedEmail : maskedEmail // ignore: cast_nullable_to_non_nullable
as String?,memberCode: freezed == memberCode ? _self.memberCode : memberCode // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

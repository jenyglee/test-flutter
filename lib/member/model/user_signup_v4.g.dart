// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_signup_v4.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSingupV4 _$UserSingupV4FromJson(Map<String, dynamic> json) => UserSingupV4(
      email: json['email'] as String?,
      password: json['password'] as String?,
      name: json['name'] as String?,
      nickname: json['nickname'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      mbti: json['mbti'] as String?,
      termsIds: (json['termsIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      deviceNumber: json['deviceNumber'] as String?,
    );

Map<String, dynamic> _$UserSingupV4ToJson(UserSingupV4 instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'name': instance.name,
      'nickname': instance.nickname,
      'phoneNumber': instance.phoneNumber,
      'mbti': instance.mbti,
      'termsIds': instance.termsIds,
      'deviceNumber': instance.deviceNumber,
    };

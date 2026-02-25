// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_signup_second.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSingupSecond _$UserSingupSecondFromJson(Map<String, dynamic> json) =>
    UserSingupSecond(
      email: json['email'] as String?,
      password: json['password'] as String?,
      name: json['name'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      mbti: json['mbti'] as String?,
      termsIds: (json['termsIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      storeId: (json['storeId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserSingupSecondToJson(UserSingupSecond instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'mbti': instance.mbti,
      'termsIds': instance.termsIds,
      'storeId': instance.storeId,
    };

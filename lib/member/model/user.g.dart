// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      email: json['email'] as String?,
      password: json['password'] as String?,
      name: json['name'] as String?,
      birth: json['birth'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      mbti: json['mbti'] as String?,
      gender: json['gender'] as String?,
      termsIds: (json['termsIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'name': instance.name,
      'birth': instance.birth,
      'phoneNumber': instance.phoneNumber,
      'mbti': instance.mbti,
      'gender': instance.gender,
      'termsIds': instance.termsIds,
    };

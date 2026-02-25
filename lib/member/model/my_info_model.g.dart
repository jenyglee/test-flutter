// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyInfoModel _$MyInfoModelFromJson(Map<String, dynamic> json) => MyInfoModel(
      email: json['email'] as String,
      name: json['name'] as String,
      mbti: json['mbti'] as String,
      nickName: json['nickName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      bankName: json['bankName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      accountHolder: json['accountHolder'] as String?,
      zimusaId: json['zimusaId'] as String?,
    );

Map<String, dynamic> _$MyInfoModelToJson(MyInfoModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'mbti': instance.mbti,
      'nickName': instance.nickName,
      'phoneNumber': instance.phoneNumber,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'accountHolder': instance.accountHolder,
      'zimusaId': instance.zimusaId,
    };

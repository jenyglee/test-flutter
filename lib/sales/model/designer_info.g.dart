// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'designer_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DesignerInfo _$DesignerInfoFromJson(Map<String, dynamic> json) => DesignerInfo(
      storeName: json['storeName'] as String,
      name: json['name'] as String,
      nickname: json['nickname'] as String,
      mbti: json['mbti'] as String,
      phoneNumber: json['phoneNumber'] as String,
      staffAddressResponse: json['staffAddressResponse'] == null
          ? null
          : StaffAddressResponse.fromJson(
              json['staffAddressResponse'] as Map<String, dynamic>),
      joinDate: json['joinDate'] as String?,
      endDate: json['endDate'] as String?,
      bankName: json['bankName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      accountHolder: json['accountHolder'] as String?,
      ownerFlag: json['ownerFlag'] as bool?,
    );

Map<String, dynamic> _$DesignerInfoToJson(DesignerInfo instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'name': instance.name,
      'nickname': instance.nickname,
      'mbti': instance.mbti,
      'phoneNumber': instance.phoneNumber,
      'staffAddressResponse': instance.staffAddressResponse,
      'joinDate': instance.joinDate,
      'endDate': instance.endDate,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
      'accountHolder': instance.accountHolder,
      'ownerFlag': instance.ownerFlag,
    };

StaffAddressResponse _$StaffAddressResponseFromJson(
        Map<String, dynamic> json) =>
    StaffAddressResponse(
      address: json['address'] as String?,
      buildingName: json['buildingName'] as String?,
      roadAddress: json['roadAddress'] as String?,
      jibunAddress: json['jibunAddress'] as String?,
      detailsAddress: json['detailsAddress'] as String?,
    );

Map<String, dynamic> _$StaffAddressResponseToJson(
        StaffAddressResponse instance) =>
    <String, dynamic>{
      'address': instance.address,
      'buildingName': instance.buildingName,
      'roadAddress': instance.roadAddress,
      'jibunAddress': instance.jibunAddress,
      'detailsAddress': instance.detailsAddress,
    };

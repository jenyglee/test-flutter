// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_name_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreNameModel _$StoreNameModelFromJson(Map<String, dynamic> json) =>
    StoreNameModel(
      storeName: json['storeName'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      name: json['name'] as String?,
      stylistName: json['stylistName'] as String?,
    );

Map<String, dynamic> _$StoreNameModelToJson(StoreNameModel instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'phoneNumber': instance.phoneNumber,
      'name': instance.name,
      'stylistName': instance.stylistName,
    };

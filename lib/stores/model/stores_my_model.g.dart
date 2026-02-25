// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stores_my_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoresMyModel _$StoresMyModelFromJson(Map<String, dynamic> json) =>
    StoresMyModel(
      storeId: (json['storeId'] as num).toInt(),
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      openDate: json['openDate'] as String,
      address: json['address'] as String,
    );

Map<String, dynamic> _$StoresMyModelToJson(StoresMyModel instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'openDate': instance.openDate,
      'address': instance.address,
    };

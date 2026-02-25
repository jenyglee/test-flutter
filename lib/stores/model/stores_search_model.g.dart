// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stores_search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoresSearchModel _$StoresSearchModelFromJson(Map<String, dynamic> json) =>
    StoresSearchModel(
      storeId: (json['storeId'] as num).toInt(),
      name: json['name'] as String,
      address: json['address'] as String,
      code: json['code'] as String,
      registerYn: json['registerYn'] as bool,
    );

Map<String, dynamic> _$StoresSearchModelToJson(StoresSearchModel instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'name': instance.name,
      'address': instance.address,
      'code': instance.code,
      'registerYn': instance.registerYn,
    };

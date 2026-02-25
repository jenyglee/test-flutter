// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stores_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoresModel _$StoresModelFromJson(Map<String, dynamic> json) => StoresModel(
      storeId: (json['storeId'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$StoresModelToJson(StoresModel instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'name': instance.name,
    };

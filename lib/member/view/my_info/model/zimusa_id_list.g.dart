// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zimusa_id_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZimusaIdListModel _$ZimusaIdListModelFromJson(Map<String, dynamic> json) =>
    ZimusaIdListModel(
      id: json['id'] as String,
      storeName: json['storeName'] as String,
      isSettingPassword: json['isSettingPassword'] as bool,
    );

Map<String, dynamic> _$ZimusaIdListModelToJson(ZimusaIdListModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeName': instance.storeName,
      'isSettingPassword': instance.isSettingPassword,
    };

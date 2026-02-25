// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_position_change_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyPositionChangeHistoryModelImpl
    _$$ApplyPositionChangeHistoryModelImplFromJson(Map<String, dynamic> json) =>
        _$ApplyPositionChangeHistoryModelImpl(
          name: json['name'] as String,
          storeName: json['storeName'] as String,
          profileImageUrl: json['profileImageUrl'] as String?,
          beforeDesignerPosition: json['beforeDesignerPosition'] as String?,
          afterDesignerPosition: json['afterDesignerPosition'] as String?,
          refuseContents: json['refuseContents'] as String?,
          priceTableType: json['priceTableType'] as String?,
          priceType: json['priceType'] as String?,
          longTermDesignerTitle:
              json['longTermDesignerTitle'] as bool? ?? false,
        );

Map<String, dynamic> _$$ApplyPositionChangeHistoryModelImplToJson(
        _$ApplyPositionChangeHistoryModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'storeName': instance.storeName,
      'profileImageUrl': instance.profileImageUrl,
      'beforeDesignerPosition': instance.beforeDesignerPosition,
      'afterDesignerPosition': instance.afterDesignerPosition,
      'refuseContents': instance.refuseContents,
      'priceTableType': instance.priceTableType,
      'priceType': instance.priceType,
      'longTermDesignerTitle': instance.longTermDesignerTitle,
    };

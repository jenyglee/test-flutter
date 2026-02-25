// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_top_designer_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplyTopDesignerHistoryModelImpl _$$ApplyTopDesignerHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplyTopDesignerHistoryModelImpl(
      name: json['name'] as String,
      storeName: json['storeName'] as String,
      cutPriceType: json['cutPriceType'] as String,
      status: json['status'] as String,
      refuseContents: json['refuseContents'] as String?,
      priceTableType: json['priceTableType'] as String?,
      longTermDesignerTitle: json['longTermDesignerTitle'] as bool? ?? false,
    );

Map<String, dynamic> _$$ApplyTopDesignerHistoryModelImplToJson(
        _$ApplyTopDesignerHistoryModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'storeName': instance.storeName,
      'cutPriceType': instance.cutPriceType,
      'status': instance.status,
      'refuseContents': instance.refuseContents,
      'priceTableType': instance.priceTableType,
      'longTermDesignerTitle': instance.longTermDesignerTitle,
    };

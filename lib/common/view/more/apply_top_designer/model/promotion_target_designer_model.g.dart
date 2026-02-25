// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion_target_designer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromotionTargetDesignerModel _$PromotionTargetDesignerModelFromJson(
        Map<String, dynamic> json) =>
    PromotionTargetDesignerModel(
      designers: (json['designers'] as List<dynamic>)
          .map((e) => e == null
              ? null
              : DesignersResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PromotionTargetDesignerModelToJson(
        PromotionTargetDesignerModel instance) =>
    <String, dynamic>{
      'designers': instance.designers,
    };

DesignersResponse _$DesignersResponseFromJson(Map<String, dynamic> json) =>
    DesignersResponse(
      promotionTargetMemberId: (json['promotionTargetMemberId'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$DesignersResponseToJson(DesignersResponse instance) =>
    <String, dynamic>{
      'promotionTargetMemberId': instance.promotionTargetMemberId,
      'name': instance.name,
    };

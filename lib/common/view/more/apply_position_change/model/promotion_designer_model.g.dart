// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion_designer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PromotionDesignerModelImpl _$$PromotionDesignerModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PromotionDesignerModelImpl(
      promotionTargetMemberId: (json['promotionTargetMemberId'] as num).toInt(),
      beforeDesignerPosition: json['beforeDesignerPosition'] as String,
      afterDesignerPosition: json['afterDesignerPosition'] as String,
    );

Map<String, dynamic> _$$PromotionDesignerModelImplToJson(
        _$PromotionDesignerModelImpl instance) =>
    <String, dynamic>{
      'promotionTargetMemberId': instance.promotionTargetMemberId,
      'beforeDesignerPosition': instance.beforeDesignerPosition,
      'afterDesignerPosition': instance.afterDesignerPosition,
    };

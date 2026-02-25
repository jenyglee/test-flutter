import 'package:freezed_annotation/freezed_annotation.dart';

part 'promotion_designer_model.freezed.dart';
part 'promotion_designer_model.g.dart';

@freezed
class PromotionDesignerModel with _$PromotionDesignerModel {
  const factory PromotionDesignerModel({
    required int promotionTargetMemberId,
    required String beforeDesignerPosition,
    required String afterDesignerPosition,
  }) = _PromotionDesignerModel;

  factory PromotionDesignerModel.fromJson(Map<String, dynamic> json) =>
      _$PromotionDesignerModelFromJson(json);
}

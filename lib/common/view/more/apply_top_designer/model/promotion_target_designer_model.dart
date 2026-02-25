import 'package:json_annotation/json_annotation.dart';

part 'promotion_target_designer_model.g.dart';

@JsonSerializable()
class PromotionTargetDesignerModel {
  List<DesignersResponse?> designers;

  PromotionTargetDesignerModel({
    required this.designers,
  });

  factory PromotionTargetDesignerModel.fromJson(Map<String, dynamic> json) =>
      _$PromotionTargetDesignerModelFromJson(json);

  Map<String, dynamic> toJson() => _$PromotionTargetDesignerModelToJson(this);
}

@JsonSerializable()
class DesignersResponse {
  final int promotionTargetMemberId;
  final String name;

  DesignersResponse({
    required this.promotionTargetMemberId,
    required this.name,
  });

  factory DesignersResponse.fromJson(Map<String, dynamic> json) =>
      _$DesignersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DesignersResponseToJson(this);
}

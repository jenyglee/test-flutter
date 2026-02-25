class ApplyPositionChangeRequest {
  final int promotionTargetMemberId;
  final String priceTableType;
  final String priceType;
  final bool longTermDesignerTitle;

  ApplyPositionChangeRequest({
    required this.promotionTargetMemberId,
    required this.priceTableType,
    required this.priceType,
    required this.longTermDesignerTitle,
  });

  Map<String, dynamic> toJson() {
    return {
      'promotionTargetMemberId': promotionTargetMemberId,
      'priceTableType': priceTableType,
      'priceType': priceType,
      'longTermDesignerTitle': longTermDesignerTitle,
    };
  }
}

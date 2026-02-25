class ApplyTopDesingerRequest {
  final int promotionTargetMemberId;
  final String cutPriceType;
  final String priceTableType;
  final bool longTermDesignerTitle;

  ApplyTopDesingerRequest({
    required this.promotionTargetMemberId,
    required this.cutPriceType,
    required this.priceTableType,
    required this.longTermDesignerTitle,
  });

  Map<String, dynamic> toJson() {
    return {
      'promotionTargetMemberId': promotionTargetMemberId,
      'priceTableType': priceTableType,
      'cutPriceType': cutPriceType,
      'longTermDesignerTitle': longTermDesignerTitle,
    };
  }
}

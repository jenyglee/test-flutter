class ApplyPositionChangeRequest2 {
  final int promotionTargetMemberId;
  final String beforeDesignerPosition;
  final String afterDesignerPosition;

  ApplyPositionChangeRequest2({
    required this.promotionTargetMemberId,
    required this.beforeDesignerPosition,
    required this.afterDesignerPosition,
  });

  Map<String, dynamic> toJson() {
    return {
      'promotionTargetMemberId': promotionTargetMemberId,
      'beforeDesignerPosition': beforeDesignerPosition,
      'afterDesignerPosition': afterDesignerPosition,
    };
  }
}

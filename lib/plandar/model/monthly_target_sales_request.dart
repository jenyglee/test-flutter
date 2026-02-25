class MonthlyTargetSalesRequest {
  final int targetSales;
  final int targetProductSales;
  final int targetHeadker;

  MonthlyTargetSalesRequest({
    required this.targetSales,
    required this.targetProductSales,
    required this.targetHeadker,
  });

  Map<String, dynamic> toJson() {
    return {
      'targetSales': targetSales,
      'targetProductSales': targetProductSales,
      'targetHeadker': targetHeadker,
    };
  }
}

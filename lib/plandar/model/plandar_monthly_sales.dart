import 'package:json_annotation/json_annotation.dart';

part 'plandar_monthly_sales.g.dart';

@JsonSerializable()
class PlandarMonthlySales {
  final int totalSales;
  final int totalProductSales;
  final int totalHeadker;
  final int targetSales;
  final int targetProductSales;
  final int targetHeadker;
  final int salesProfit;
  final int salesProfitRatio;
  final int productProfit;
  final int productProfitRatio;
  final int headkerProfit;
  final int headkerProfitRatio;
  final int salesTotalAmount;
  final int averagePurchaseValue;
  final int? originalTargetSales;
  final int? originalTargetProductSales;
  final int? originalTargetHeadker;

  PlandarMonthlySales({
    required this.totalSales,
    required this.totalProductSales,
    required this.totalHeadker,
    required this.targetSales,
    required this.targetProductSales,
    required this.targetHeadker,
    required this.salesProfit,
    required this.salesProfitRatio,
    required this.productProfit,
    required this.productProfitRatio,
    required this.headkerProfit,
    required this.headkerProfitRatio,
    required this.salesTotalAmount,
    required this.averagePurchaseValue,
    this.originalTargetSales,
    this.originalTargetProductSales,
    this.originalTargetHeadker,
  });

  factory PlandarMonthlySales.fromJson(Map<String, dynamic> json) =>
      _$PlandarMonthlySalesFromJson(json);
  Map<String, dynamic> toJson() => _$PlandarMonthlySalesToJson(this);
}

import 'package:json_annotation/json_annotation.dart';
part 'plandar_sales_info.g.dart';

// enum DailySalesRecordType {
//   AUTO,
//   MANUAL,
// }

@JsonSerializable()
class PlandarSalesInfo {
  final String? localDate;
  final int sales;
  final String dailySalesRecordType;

  PlandarSalesInfo({
    required this.localDate,
    required this.sales,
    required this.dailySalesRecordType,
  });

  factory PlandarSalesInfo.fromJson(Map<String, dynamic> json) => _$PlandarSalesInfoFromJson(json);
}

@JsonSerializable()
class MonthlySalesInfo {
  final int totalSales;
  final List<PlandarSalesInfo> dailySalesInfos;
  final int totalProductSales;
  final int totalHeadker;
  final int targetSales;
  final int targetProductSales;
  final int targetHeadker;
  final int productProfit;
  final int productProfitRatio;
  final int salesProfitRatio;
  final int salesProfit;
  final int headkerProfit;
  final int headkerProfitRatio;
  final int salesTotalAmount;
  final int averagePurchaseValue;

  MonthlySalesInfo({
    required this.totalSales,
    required this.dailySalesInfos,
    required this.totalProductSales,
    required this.totalHeadker,
    required this.targetSales,
    required this.targetProductSales,
    required this.targetHeadker,
    required this.productProfit,
    required this.productProfitRatio,
    required this.salesProfitRatio,
    required this.salesProfit,
    required this.headkerProfit,
    required this.headkerProfitRatio,
    required this.salesTotalAmount,
    required this.averagePurchaseValue,
  });

  factory MonthlySalesInfo.fromJson(Map<String, dynamic> json) => _$MonthlySalesInfoFromJson(json);
}

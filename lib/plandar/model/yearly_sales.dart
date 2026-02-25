import 'package:json_annotation/json_annotation.dart';

part 'yearly_sales.g.dart';

@JsonSerializable()
class PlandarYearlySales {
  final List<SalesInfo> salesInfos;
  final int totalSales;
  final int averageSales;
  final int averageCustomerTransaction;
  final int averageHeadker;

  PlandarYearlySales({
    required this.salesInfos,
    required this.totalSales,
    required this.averageSales,
    required this.averageCustomerTransaction,
    required this.averageHeadker,
  });

  factory PlandarYearlySales.fromJson(Map<String, dynamic> json) =>
      _$PlandarYearlySalesFromJson(json);
  Map<String, dynamic> toJson() => _$PlandarYearlySalesToJson(this);
}

@JsonSerializable()
class SalesInfo {
  final int month;
  final int totalSales;
  final int headker;
  final int customerTransaction;

  SalesInfo({
    required this.month,
    required this.totalSales,
    required this.headker,
    required this.customerTransaction,
  });

  factory SalesInfo.fromJson(Map<String, dynamic> json) => _$SalesInfoFromJson(json);
  Map<String, dynamic> toJson() => _$SalesInfoToJson(this);
}

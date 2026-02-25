import 'package:json_annotation/json_annotation.dart';

part 'sales_history.g.dart';

@JsonSerializable()
class YearlySalesInfo {
  final List<MonthlyHistoryInfo> historySalesInfos;

  YearlySalesInfo({
    required this.historySalesInfos,
  });

  factory YearlySalesInfo.fromJson(Map<String, dynamic> json) => _$YearlySalesInfoFromJson(json);
}

@JsonSerializable()
class MonthlyHistoryInfo {
  final int month;
  final int totalSales;
  final int totalProductSales;
  final int totalHeadker;

  MonthlyHistoryInfo({
    required this.month,
    required this.totalSales,
    required this.totalProductSales,
    required this.totalHeadker,
  });

  factory MonthlyHistoryInfo.fromJson(Map<String, dynamic> json) =>
      _$MonthlyHistoryInfoFromJson(json);
}

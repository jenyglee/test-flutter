import 'package:json_annotation/json_annotation.dart';

part 'monthly_sales_info_v2.g.dart';

@JsonSerializable()
class MonthlySalesInfoV2 {
  final int monthlyTargetSales; // 월 목표 매출
  final int nowMonthTargetSales; // n일까지의 목표 매출
  final int totalSales; // 총 매출
  final int averagePurchaseValue; // 평균 객단가
  final int totalHeadker; // 총 객수
  final int totalProductSales; // 점판 매출
  final int productSalesCount; // 점판 건수
  final double shoppingMallUsageRate; // 쇼핑몰 이용 비율 (소수점)
  final int salesTotalAmount; // 매출 합계
  final int incentiveRate; // 인센티브율
  final int expectedProfit; // 예상 수익

  MonthlySalesInfoV2({
    required this.monthlyTargetSales,
    required this.nowMonthTargetSales,
    required this.totalSales,
    required this.averagePurchaseValue,
    required this.totalHeadker,
    required this.totalProductSales,
    required this.productSalesCount,
    required this.shoppingMallUsageRate,
    required this.salesTotalAmount,
    required this.incentiveRate,
    required this.expectedProfit,
  });

  factory MonthlySalesInfoV2.fromJson(Map<String, dynamic> json) =>
      _$MonthlySalesInfoV2FromJson(json);
  Map<String, dynamic> toJson() => _$MonthlySalesInfoV2ToJson(this);
}

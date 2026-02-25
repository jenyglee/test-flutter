import 'package:json_annotation/json_annotation.dart';
part 'daily_target_sales.g.dart';

@JsonSerializable()
class PlandarDailySales {
  final String? dailySalesRecordType;
  final int otherSales;
  final int cashSales;
  final int alternativeSales;
  final int productSales;
  final int headker;

  PlandarDailySales({
    this.dailySalesRecordType,
    required this.otherSales,
    required this.cashSales,
    required this.alternativeSales,
    required this.productSales,
    required this.headker,
  });

  factory PlandarDailySales.fromJson(Map<String, dynamic> json) =>
      _$PlandarDailySalesFromJson(json);

  Map<String, dynamic> toJson() => _$PlandarDailySalesToJson(this);
}

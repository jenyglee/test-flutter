import 'package:json_annotation/json_annotation.dart';
part 'daily_target_sales_request.g.dart';

@JsonSerializable()
class DailyTargetSales {
  final String? dailySalesRecordType;
  final int otherSales;
  final int cashSales;
  final int alternativeSales;
  final int productSales;
  final int headker;

  DailyTargetSales({
    this.dailySalesRecordType,
    required this.otherSales,
    required this.cashSales,
    required this.alternativeSales,
    required this.productSales,
    required this.headker,
  });

  factory DailyTargetSales.fromJson(Map<String, dynamic> json) => _$DailyTargetSalesFromJson(json);

  Map<String, dynamic> toJson() => _$DailyTargetSalesToJson(this);
}

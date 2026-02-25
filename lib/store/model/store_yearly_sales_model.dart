import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/sales/model/sales_history.dart';
part 'store_yearly_sales_model.g.dart';

@JsonSerializable()
class StoreYearlySalesModel {
  final List<StoreYearlySalesInfo> salesInfos;

  StoreYearlySalesModel({
    required this.salesInfos,
  });

  factory StoreYearlySalesModel.fromJson(Map<String, dynamic> json) =>
      _$StoreYearlySalesModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreYearlySalesModelToJson(this);
}

@JsonSerializable()
class StoreYearlySalesInfo {
  final int month;
  final int totalSales;

  StoreYearlySalesInfo({
    required this.month,
    required this.totalSales,
  });

  factory StoreYearlySalesInfo.fromJson(Map<String, dynamic> json) =>
      _$StoreYearlySalesInfoFromJson(json);
  Map<String, dynamic> toJson() => _$StoreYearlySalesInfoToJson(this);
}

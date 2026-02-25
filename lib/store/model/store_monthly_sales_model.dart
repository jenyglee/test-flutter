// store_monthly_sales_model.dart
import 'package:json_annotation/json_annotation.dart';

part 'store_monthly_sales_model.g.dart';

@JsonSerializable()
class StoreMonthlySalesModel {
  final int totalPrice; // 매출 합계
  final int customerTransaction; // 객단가
  final int procedurePrice; // 시술 매출
  final int productPrice; // 점판 매출
  final int visitCount; // 방문수
  final int? zimusaPrice;
  final double? zimusaRate;

  StoreMonthlySalesModel({
    required this.totalPrice,
    required this.customerTransaction,
    required this.procedurePrice,
    required this.productPrice,
    required this.visitCount,
    this.zimusaPrice,
    this.zimusaRate,
  });

  factory StoreMonthlySalesModel.fromJson(Map<String, dynamic> json) =>
      _$StoreMonthlySalesModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreMonthlySalesModelToJson(this);
}

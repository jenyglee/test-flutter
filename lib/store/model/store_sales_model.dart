import 'package:json_annotation/json_annotation.dart';
part 'store_sales_model.g.dart';

@JsonSerializable()
class StoreSalesModel {
  int nowPrice; // 현 매장 매출
  int beforePrice; // 전달 매장 매출
  int priceRate; // 매장 매출 상승/하락 비율
  int customerTransaction; // 현 매장 객단가
  int customerTransactionRate; // 매장 객단가 상승/하락 비율

  StoreSalesModel({
    required this.nowPrice,
    required this.beforePrice,
    required this.priceRate,
    required this.customerTransaction,
    required this.customerTransactionRate,
  });

  factory StoreSalesModel.fromJson(Map<String, dynamic> json) => _$StoreSalesModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreSalesModelToJson(this);
}

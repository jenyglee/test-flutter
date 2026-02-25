import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/store/model/owner_list_model.dart';
part 'store_quickscroll_model.g.dart';

@JsonSerializable()
class StoreQuickscrollModel {
  final int storeId;
  final String name;
  final String storeName;
  final double benefitPercent;
  final String contents;
  final int totalPrice; // 매출 합계
  final int customerTransaction; // 객단가
  final int procedurePrice; // 시술 매출
  final int productPrice; // 점판 매출
  final int visitCount; // 방문수
  final int shareCount;
  final int? zimusaPrice;
  final double? zimusaRate;

  StoreQuickscrollModel({
    required this.storeId,
    required this.name,
    required this.storeName,
    required this.benefitPercent,
    required this.contents,
    required this.totalPrice,
    required this.customerTransaction,
    required this.procedurePrice,
    required this.productPrice,
    required this.visitCount,
    required this.shareCount,
    this.zimusaPrice,
    this.zimusaRate,
  });

  factory StoreQuickscrollModel.fromJson(Map<String, dynamic> json) =>
      _$StoreQuickscrollModelFromJson(json);
}

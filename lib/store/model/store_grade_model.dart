import 'package:json_annotation/json_annotation.dart';
part 'store_grade_model.g.dart';

@JsonSerializable()
class StoreGradeModel {
  int storeId; // 매장 id
  String name; // 매장명
  String storeName;
  double benefitPercent; // 매장 등급 퍼센트
  String contents; // 매장 등급 설명
  int shareCount; // 오너 공유 수

  StoreGradeModel({
    required this.storeId,
    required this.name,
    required this.storeName,
    required this.benefitPercent,
    required this.contents,
    required this.shareCount,
  });

  factory StoreGradeModel.fromJson(Map<String, dynamic> json) => _$StoreGradeModelFromJson(json);

  Map<String, dynamic> toJson() => _$StoreGradeModelToJson(this);
}

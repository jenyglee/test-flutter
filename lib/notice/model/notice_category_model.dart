import 'package:json_annotation/json_annotation.dart';

part 'notice_category_model.g.dart';

@JsonSerializable()
class NoticeCategoryModel {
  int categoryId; // 카테고리 id
  String name; // 카테고리명
  int exposureOrder;  // 카테고리 노출 순서


  NoticeCategoryModel({
    required this.categoryId,
    required this.name,
    required this.exposureOrder,
  });

  factory NoticeCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeCategoryModelFromJson(json);
}

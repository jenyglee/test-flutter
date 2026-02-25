import 'package:json_annotation/json_annotation.dart';

part 'top_tab_bar_model.g.dart';

@JsonSerializable()
class TopTabBarModel {
  int categoryId; // 카테고리 id
  String name; // 카테고리명
  int? exposureOrder; // 카테고리 노출 순서

  TopTabBarModel({
    required this.categoryId,
    required this.name,
    this.exposureOrder,
  });

  factory TopTabBarModel.fromJson(Map<String, dynamic> json) => _$TopTabBarModelFromJson(json);
}

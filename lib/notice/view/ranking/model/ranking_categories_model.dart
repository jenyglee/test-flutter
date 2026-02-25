import 'package:freezed_annotation/freezed_annotation.dart';
part 'ranking_categories_model.freezed.dart';
part 'ranking_categories_model.g.dart';

@freezed
class RankingCategoriesModel with _$RankingCategoriesModel {
  const factory RankingCategoriesModel({
    required int id,
    required String name, // 카테고리명 SALES(매출), HEADKER(객수), WORKING(역사), SHOPPING(쇼핑), COUNTRY(전국)
    required String code,
  }) = _RankingCategoriesModel;

  factory RankingCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$RankingCategoriesModelFromJson(json);
}

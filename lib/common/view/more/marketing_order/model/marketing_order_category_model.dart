import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_category_model.freezed.dart';
part 'marketing_order_category_model.g.dart';

@freezed
class MarketingOrderCategoryModel with _$MarketingOrderCategoryModel {
  factory MarketingOrderCategoryModel({
    required int categoryId, // 카테고리 아이디
    required String name, // 카테고리 명
    required String titleHint, // 제목 힌트
    required String contentsHint, // 내용 힌트
  }) = _MarketingOrderCategoryModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory MarketingOrderCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderCategoryModelFromJson(json);
}

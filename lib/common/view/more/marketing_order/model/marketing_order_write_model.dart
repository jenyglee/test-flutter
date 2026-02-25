import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_write_model.freezed.dart';
part 'marketing_order_write_model.g.dart';

@freezed
class MarketingOrderWriteModel with _$MarketingOrderWriteModel {
  factory MarketingOrderWriteModel({
    required String categoryId, // 카테고리 아이디
    required String name, // 카테고리 명
    required String titleHint, // 제목 힌트
    required String contentsHint, // 내용 힌트
  }) = _MarketingOrderWriteModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory MarketingOrderWriteModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderWriteModelFromJson(json);
}

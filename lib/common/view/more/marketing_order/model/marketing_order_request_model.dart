import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_request_model.freezed.dart';
part 'marketing_order_request_model.g.dart';

@freezed
class MarketingOrderRequestModel with _$MarketingOrderRequestModel {
  factory MarketingOrderRequestModel({
    required String phoneNumber, // 폰넘버
    required int categoryId, // 카테고리 아이디
    required String title, // 제목
    required String contents, // 내용
  }) = _MarketingOrderRequestModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory MarketingOrderRequestModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderRequestModelFromJson(json);
}

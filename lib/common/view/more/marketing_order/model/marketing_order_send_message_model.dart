import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_send_message_model.freezed.dart';
part 'marketing_order_send_message_model.g.dart';

@freezed
class MarketingOrderSendMessageModel with _$MarketingOrderSendMessageModel {
  factory MarketingOrderSendMessageModel({
    required String contents, // 내용
  }) = _MarketingOrderSendMessageModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory MarketingOrderSendMessageModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderSendMessageModelFromJson(json);
}

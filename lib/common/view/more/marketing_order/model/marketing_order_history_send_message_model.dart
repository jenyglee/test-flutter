import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_history_send_message_model.freezed.dart';
part 'marketing_order_history_send_message_model.g.dart';

@freezed
class MarketingOrderHistorySendMessageModel with _$MarketingOrderHistorySendMessageModel {
  factory MarketingOrderHistorySendMessageModel({
    /// 작성날짜
    required String writeDate,

    /// 내용
    required String contents,
  }) = _MarketingOrderHistorySendMessageModel;

  factory MarketingOrderHistorySendMessageModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderHistorySendMessageModelFromJson(json);
}

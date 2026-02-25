import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_list_model.freezed.dart';
part 'marketing_order_list_model.g.dart';

@freezed
class MarketingOrderResponse with _$MarketingOrderResponse {
  const factory MarketingOrderResponse({
    /// 응답 설명 (예: 결과 데이터)
    required String description,

    /// 마케팅 오더 목록 정보
    required List<MarketingOrderInfo> contents,

    /// 첫 페이지 여부
    required bool first,

    /// 마지막 페이지 여부
    required bool last,
  }) = _MarketingOrderResponse;

  factory MarketingOrderResponse.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderResponseFromJson(json);
}

@freezed
class MarketingOrderInfo with _$MarketingOrderInfo {
  const factory MarketingOrderInfo({
    /// 마케팅 오더 id
    required int id,

    /// 제목
    required String title,

    /// 작성 날짜 (문자열 형식, 필요에 따라 DateTime으로 변환 가능)
    required String writeDate,

    /// 작성자의 매장명
    required String storeName,

    /// 상태
    required String marketingOrderStatus,

    /// 본인 글 여부
    required bool isMine,
  }) = _MarketingOrderInfo;

  factory MarketingOrderInfo.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderInfoFromJson(json);
}

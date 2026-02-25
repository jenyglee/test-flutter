import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_category_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_detail_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_image_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_list_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_request_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_send_message_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_response_paging.dart';

import '../model/marketing_order_edit_model.dart';
import '../model/marketing_order_history_send_message_model.dart';
part 'marketing_order_repository.g.dart';

@RestApi()
abstract class MarketingOrderRepository {
  factory MarketingOrderRepository(Dio dio, {String baseUrl}) = _MarketingOrderRepository;

  /// 대표 이미지 배너 조회
  @GET("/api/v1/marketing-order-image")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MarketingOrderImageModel>> getMarketingOrderImage();

  /// 마케팅 오더 목록 조회 (페이징)
  @GET("/api/v1/marketing-orders")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<MarketingOrderInfo>> getMarketingOrders({
    @Query("page") required int page,
    @Query("isMine") bool? isMine, // 선택되었을 경우 true, 아니면 null
  });

  /// 마케팅 오더 상세 조회
  @GET("/api/v1/marketing-order/{marketingOrderId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MarketingOrderDetailModel>> getMarketingOrder({
    @Path("marketingOrderId") required int marketingOrderId,
  });

  /// 마케팅 오더 등록
  @POST("/api/v1/marketing-order")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> createMarketingOrder({
    @Body() required MarketingOrderRequestModel body,
  });

  /// 마케팅 수정을 위한 상세 조회
  @GET("/api/v1/marketing-order-updated/{marketingOrderId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MarketingOrderEditModel>> getForUpdateMarketingOrder({
    @Path("marketingOrderId") required int marketingOrderId,
  });

  /// 마케팅 오더 수정
  @PUT("/api/v1/marketing-order/{marketingOrderId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> updateMarketingOrder({
    @Path("marketingOrderId") required int marketingOrderId,
    @Body() required MarketingOrderRequestModel body,
  });

  /// 마케팅 오더 삭제
  @DELETE("/api/v1/marketing-order/{marketingOrderId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> deleteMarketingOrder({
    @Path("marketingOrderId") required int marketingOrderId,
  });

  /// 오더 신청을 위한 요청 구분 목록 조회
  @GET("/api/v1/marketing-order-categories")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<List<MarketingOrderCategoryModel>>> getMarketingOrderCategories();

  /// 마케팅 오더 댓글(쪽지) 작성
  @POST("/api/v1/marketing-order-reply/{marketingOrderReplyId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> createMarketingOrderSendMessage({
    @Path("marketingOrderReplyId") required int marketingOrderReplyId,
    @Body() required MarketingOrderSendMessageModel body,
  });

  /// 마케팅 오더 댓글 파일 다운로드
  @GET("/api/v1/marketing-order-reply-file/{marketingOrderReplyFileId}/download")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> downloadMarketingOrderFile({
    @Path("marketingOrderReplyFileId") required int marketingOrderReplyFileId,
  });

  /// 마케팅 오더 문의내역 조회
  @GET("/api/v1/marketing-order-reply/{marketingOrderReplyId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MarketingOrderHistorySendMessageModel>> getHistoryMarketingOrderSendMessage({
    @Path("marketingOrderReplyId") required int marketingOrderReplyId,
  });
}

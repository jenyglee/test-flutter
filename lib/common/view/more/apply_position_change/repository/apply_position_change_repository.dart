import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/store_name_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:http_parser/http_parser.dart';

part 'apply_position_change_repository.g.dart';

@RestApi()
abstract class ApplyPositionChangeRepository {
  factory ApplyPositionChangeRepository(Dio dio, {String baseUrl}) = _ApplyPositionChangeRepository;

  /*
   * 연동된 내 매장 정보 조회
   **/
  @GET("/api/v1/my-link-store-info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreNameModel>> getMyStoreName();

  /*
   * 직책 승급 신청
   **/
  @POST("/api/v1/position-promotion/designers")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PromotionTargetDesignerModel>> getDesignerList();

  /*
   * 휴이엠 직책 승급 요청
   **/
  @POST("/api/v1/position-promotion")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestPositionChange({
    @Body() required ApplyPositionChangeRequest body,
  });

  /*
   * 휴이엠 직책 승급 요청
   **/
  @POST("/api/v2/position-promotion")
  @MultiPart()
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestPositionChange2({
    @Part(name: 'request') required ApplyPositionChangeRequest request, // JSON 문자열
    @Part(name: 'imageFile') required File imageFile, // 파일 포함
  });

  /*
   * 휴이엠 직책 승급 요청 V3
   **/
  @POST("/api/v3/position-promotion")
  @MultiPart()
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestPositionChange3({
    @Part(name: 'request') required ApplyPositionChangeRequest request, // JSON 문자열
    @Part(name: 'imageFile') required File imageFile, // 파일 포함
  });
}

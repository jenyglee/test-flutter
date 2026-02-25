import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'comeback_allowance_repository.g.dart';

@RestApi()
abstract class ComebackAllowanceRepository {
  factory ComebackAllowanceRepository(Dio dio, {String baseUrl}) = _ComebackAllowanceRepository;

  /*
   * 컴백 수당 신청
   **/
  @POST("/api/v1/comeback-allowance")
  @MultiPart()
  @Headers({'accessToken': "true"})
  Future<ApiResponse> requestComebackAllowance({
    @Part(name: "request") required String request,
    @Part(name: "idCardImage") required File idCardImage,
    @Part(name: "bankbookImage") required File bankbookImage,
    @Part(name: "messageImage") required File messageImage,
  });
}

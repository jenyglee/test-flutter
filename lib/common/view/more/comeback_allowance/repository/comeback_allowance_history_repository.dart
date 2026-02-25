import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/view/more/comeback_allowance/model/comeback_allowance_history_model.dart';
import 'package:retrofit/retrofit.dart';

part 'comeback_allowance_history_repository.g.dart';

@RestApi()
abstract class ComebackAllowanceHistoryRepository {
  factory ComebackAllowanceHistoryRepository(Dio dio, {String baseUrl}) =
      _ComebackAllowanceHistoryRepository;

  /*
   * 컴백 수당 신청 내역 상세 조회
   **/
  @GET("/api/v1/comeback-allowance/{id}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<ComebackAllowanceHistoryModel>> getComebackAllowanceHistory({
    @Path("id") required String comebackAllowanceId,
  });

  /*
   * 컴백 수당 신청 취소
   **/
  @PATCH("/api/v1/comeback-allowance/{id}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> cancelComebackAllowance({
    @Path("id") required String comebackAllowanceId,
  });
}

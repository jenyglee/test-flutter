import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/plandar/model/daily_target_sales.dart';
import 'package:plandar/plandar/model/daily_target_sales_request.dart';
import 'package:plandar/plandar/model/incentive_request.dart';
import 'package:plandar/plandar/model/monthly_level_plan_v2.dart';
import 'package:plandar/plandar/model/monthly_target_sales_request.dart';
import 'package:plandar/plandar/model/plandar_monthly_sales.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/plandar/model/plandar_sales_date.dart';
import 'package:plandar/sales/model/sales_history.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'plandar_repository.g.dart';

@RestApi()
abstract class PlandarRepository {
  factory PlandarRepository(Dio dio, {String baseUrl}) = _PlandarRepository;

  /*
   * 플랜더 월간 목표 매출 설정
   **/
  @PATCH("/api/v1/plandar/monthly-target-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> patchMonthlyTargetSales({
    @Query("date") required String date,
    @Body() required MonthlyTargetSalesRequest body,
  });

  /*
   * 플랜더 초기화면 조회
   **/
  @GET("/api/v1/plandar/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PlandarSalesDate>> getPlandarSalesInfo({
    @Path("designerId") required String designerId,
    @Query("date") required String date,
  });

  /*
   * 플랜더 디자이너 연매출 조회
   **/
  @GET("/api/v1/plandar/yearly-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PlandarYearlySales>> getYearlySales({
    @Path("designerId") required String designerId,
    @Query("year") required String year,
  });

  /*
   * 플랜더 디자이너 월간 매출 조회
   **/
  @GET("/api/v1/plandar/monthly-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PlandarMonthlySales>> getMonthlySales({
    @Path("designerId") required String designerId,
    @Query("date") required String date,
  });

  /*
   * 플랜더 일 매출 상세 조회
   **/
  @GET("/api/v1/plandar/daily-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<PlandarDailySales>> getDailySales({
    @Path("designerId") required String designerId,
    @Query("date") required String date,
  });

  /*
   * 플랜더 일일 매출 수기 입력
   **/
  @PATCH("/api/v1/plandar/daily-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> patchDaiilySales({
    @Query("date") required String date,
    @Body() required DailyTargetSales body,
  });

  /*
   * 플랜더 일 매출 상세 조회
   **/
  @GET("/api/v1/plandar/daily-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<DailyTargetSales>> getDaiilySales({
    @Query("date") required String date,
  });

  /*
   * 플랜더 월간매출 조회
   **/
  @GET("/api/v2/plandar/monthly-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> getMonthlySalesV2({
    @Path("designerId") required String designerId,
    @Query("date") required String date,
  });

  /*
   * 플랜더 레벨 저장
   **/
  @PATCH("/api/v2/plandar/monthly-target-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> patchMonthlyTargetSalesV2({
    @Query("targetSalesLevel") required String targetSalesLevel,
    @Query("date") required String date,
  });

  /*
   * 플랜더 레벨에 따른 월간 목표 플랜 결과 페이지 표시
   **/
  @GET("/api/v1/plandar/recommend-monthly-target-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MonthlyLevelPlanV2>> getRecommendMonthlyTargetSales({
    @Query("targetSalesLevel") required String targetSalesLevel,
    @Query("date") required String date,
  });

  @POST("/api/v1/plandar/incentive")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> postPlandarIncentive({
    @Body() required IncentiveRequest rate,
  });
}

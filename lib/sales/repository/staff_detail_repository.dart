import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/sales/model/account_info.dart';
import 'package:plandar/sales/model/designer_info.dart';
import 'package:plandar/sales/model/plandar_sales_info.dart';
import 'package:plandar/sales/model/sales_history.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'staff_detail_repository.g.dart';

@RestApi()
abstract class StaffSalesDetailRepository {
  factory StaffSalesDetailRepository(Dio dio, {String baseUrl}) = _StaffSalesDetailRepository;

  /*
   * 근무중 디자이너 조회
   **/
  @GET("/api/v1/sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<SalesListModel>> designerList({
    @Query("page") required int page,
  });

  /*
   * 퇴사한 디자이너 조회
   **/
  @GET("/api/v1/sales-resignation")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<SalesListModel>> designerResignList({
    @Query("page") required int page,
  });

  /*
   * 근무중 디자이너 매출 상세 조회
   **/
  @GET("/api/v1/designer-details-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<MonthlySalesInfo>> designerDetailSalesInfo({
    @Path("designerId") required int designerId,
  });

  /*
   * 근무중 디자이너 매출 히스토리
   **/
  @GET("/api/v1/designer-history-sales/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<YearlySalesInfo>> designerDetailSalesHistory({
    @Path("designerId") required int designerId,
    @Query("year") required String year,
  });

  /*
   * 디자이너 정보 조회
   **/
  @GET("/api/v1/designer/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<DesignerInfo>> designerInfo({
    @Path("designerId") required int designerId,
  });

  /*
   * 디자이너 정보 조회 V2
   **/
  @GET("/api/v2/designer/{memberStoreId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<DesignerInfo>> designerInfoMemberStoreId({
    @Path("memberStoreId") required int memberStoreId,
  });

  /*
   * 디자이너 계좌 등록
   **/
  @POST("/api/v1/designer-account/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<String>> designerAccountRegister(
    @Path("designerId") int designerId,
    @Field("bankName") String bankName,
    @Field("accountNumber") String accountNumber,
    @Field("accountHolder") String accountHolder,
  );

  /*
   * 디자이너 지점 연동 해지
   **/
  @PATCH("/api/v1/designer-resign/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> designerResign({
    @Path("designerId") required int designerId,
  });

  /*
   * 디자이너 지점 연동 해지 요청 승인
   **/
  @PATCH("/api/v1/designer-request/resign-accept/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> designerRequestResignAccept({
    @Path("designerId") required int designerId,
  });

  /*
   * 디자이너 지점 연동 해지 요청 거절
   **/
  @PATCH("/api/v1/designer-request/resign-refusal/{designerId}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse> designerRequestResignRefusal({
    @Path("designerId") required int designerId,
  });
}

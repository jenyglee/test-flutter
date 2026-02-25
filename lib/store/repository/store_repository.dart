import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/store/model/owner_list_model.dart';
import 'package:plandar/store/model/side_bar_details_info.dart';
import 'package:plandar/store/model/store_grade_model.dart';
import 'package:plandar/store/model/store_monthly_sales_model.dart';
import 'package:plandar/store/model/store_sales_model.dart';
import 'package:plandar/store/model/store_yearly_sales_model.dart';
import 'package:retrofit/retrofit.dart';

part 'store_repository.g.dart';

@RestApi()
abstract class StoreRepository {
  factory StoreRepository(Dio dio, {String baseUrl}) = _StoreRepository;

  /*
   * 매장 매출 조회
   **/
  @GET("/api/v1/store-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreSalesModel>> getStoreSales();

  /*
   * 매장 등급 조회
   **/
  @GET("/api/v1/store-grade")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreGradeModel>> getStoreGrade();

  /*
   * 매장 등급 조회
   **/
  @GET("/api/v1/quick-scroll-details-info")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<SideBarDetailsInfoModel>> getDetailsInfo();

  /*
   * 매장 오너 리스트 조회
   **/
  @GET("/api/v1/store-owner")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<OwnerListModel>> getStoreOwnerList();

  /*
   * 매장 월매출 조회
   **/
  @GET("/api/v1/store-monthly-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreMonthlySalesModel>> getStoreMonthlySales({
    @Query("date") required String date,
  });

  /*
   * 매장 연매출 조회
   **/
  @GET("/api/v1/store-yearly-sales")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<StoreYearlySalesModel>> getStoreYearlySales({
    @Query("year") required String year,
  });
}

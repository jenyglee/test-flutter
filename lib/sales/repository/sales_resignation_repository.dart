import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/sales/model/plandar_sales_info.dart';
import 'package:plandar/sales/model/sales_history.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/model/pagination_params.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/repository/base_pagination_repository.dart';
import 'package:retrofit/retrofit.dart';
part 'sales_resignation_repository.g.dart';

final salesResignationRepositoryProvider = Provider<SalesResignationRepository>(
  (ref) {
    final dio = ref.watch(dioProvider);
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = SalesResignationRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    return repository;
  },
);

@RestApi()
abstract class SalesResignationRepository implements IBasePaginationRepository<SalesItemModel> {
  factory SalesResignationRepository(Dio dio, {String baseUrl}) = _SalesResignationRepository;

  // /*
  //  * 근무중 디자이너 매출 상세 조회
  //  **/
  //
  // @GET("/api/v1/designer-details-sales")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse<MonthlySalesInfo>> designerDetailSalesInfo({
  //   @Field("designerId") required int designerId,
  // });
  //
  // /*
  //  * 근무중 디자이너 매출 히스토리
  //  **/
  //
  // @GET("/api/v1/designer-details-sales")
  // @Headers({'accessToken': "true"})
  // Future<ApiResponse<YearlySalesInfo>> designerDetailSalesHistory({
  //   @Field("designerId") required int designerId,
  //   @Query("year") required String year,
  // });

  /*
   * 퇴사한 디자이너 정보 조회
   **/
  @GET("/api/v1/sales-resignation")
  @Headers({'accessToken': "true"})
  Future<CursorPagination<SalesItemModel>> paginate({
    @Queries() PaginationParams? paginationParams = const PaginationParams(),
  });
}

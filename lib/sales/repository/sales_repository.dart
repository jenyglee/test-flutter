import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/model/pagination_params.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/repository/base_pagination_repository.dart';
import 'package:retrofit/retrofit.dart';

part 'sales_repository.g.dart';

final salesRepositoryProvider = Provider<SalesRepository>(
  (ref) {
    final dio = ref.watch(dioProvider);
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = SalesRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    return repository;
  },
);

@RestApi()
abstract class SalesRepository implements IBasePaginationRepository<SalesItemModel> {
  factory SalesRepository(Dio dio, {String baseUrl}) = _SalesRepository;

  /*
   * 근무중인 디자이너 정보 조회
   **/
  @GET("/api/v1/sales")
  @Headers({'accessToken': "true"})
  Future<CursorPagination<SalesItemModel>> paginate({
    @Queries() PaginationParams? paginationParams = const PaginationParams(),
  });

  /*
   * 퇴사한 디자이너 정보 조회
   **/
  // @GET("/api/v1/sales-resignation")
  // @Headers({'accessToken': "true"})
  // Future<CursorPagination<SalesItemModel>> paginate({
  //   @Queries() PaginationParams? paginationParams = const PaginationParams(),
  // });
}

import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/model/pagination_params.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/repository/base_pagination_repository.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'notice_list_repository.g.dart';

final noticeListRepositoryProvider = Provider<NoticeListRepository>(
  (ref) {
    final dio = ref.watch(dioProvider);
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = NoticeListRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

    return repository;
  },
);

@RestApi()
abstract class NoticeListRepository implements IBasePaginationRepository<NoticeListItemModel> {
  factory NoticeListRepository(Dio dio, {String baseUrl}) = _NoticeListRepository;

  /*
   * 게시글 조회
   **/

  @GET("/api/v1/notices")
  @Headers({'accessToken': "true"})
  Future<CursorPagination<NoticeListItemModel>> paginate({
    @Queries() PaginationParams? paginationParams = const PaginationParams(),
  });
}

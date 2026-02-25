import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/model/model_with_id.dart';
import 'package:plandar/common/model/pagination_params.dart';

abstract class IBasePaginationRepository<T extends IModelWithId> {
  Future<CursorPagination<T>> paginate({
    PaginationParams? paginationParams = const PaginationParams(),
  });

  // Future<CursorPagination<T>> paginate2({
  //   String categoryId,
  //   String type,
  //   PaginationParams? paginationParams = const PaginationParams(),
  // });
}

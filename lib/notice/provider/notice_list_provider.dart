import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/notice/model/notice_list_model.dart';
import 'package:plandar/notice/repository/notice_list_repository.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/sales/repository/sales_repository.dart';
import 'package:plandar/sales/repository/sales_resignation_repository.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/provider/pagination_provider.dart';

final noticeListProvider =
    StateNotifierProvider<NoticeListStateNotifier, CursorPaginationBase>((ref) {
  final repository = ref.watch(noticeListRepositoryProvider);

  // 데이터 가져오기를 명시적으로 요청할 때까지 지연합니다 (예: initState에서)
  final notifier = NoticeListStateNotifier(repository: repository);

  return notifier;
});

class NoticeListStateNotifier
    extends PaginationProvider<NoticeListItemModel, NoticeListRepository> {
  NoticeListStateNotifier({required super.repository});
}

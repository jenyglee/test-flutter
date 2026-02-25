import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/sales/repository/sales_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/provider/pagination_provider.dart';

final toggleProvider = StateProvider<String>((ref) => "근무중");

final salesProvider = StateNotifierProvider<SalesStateNotifier, CursorPaginationBase>((ref) {
  final repository = ref.watch(salesRepositoryProvider);

  // 데이터 가져오기를 명시적으로 요청할 때까지 지연합니다 (예: initState에서)
  final notifier = SalesStateNotifier(repository: repository);

  return notifier;
});

class SalesStateNotifier extends PaginationProvider<SalesItemModel, SalesRepository> {
  // 퇴사자 여부를 저장하는 변수

  SalesStateNotifier({
    required super.repository,
  });

  // @override
  // Future<void> fetchData() async {
  //   // 퇴사자 정보를 가져오는 API를 호출합니다.
  //   final result = await repository.paginate();
  //   state = result;
  // }
}

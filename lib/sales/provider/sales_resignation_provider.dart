import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/sales/repository/sales_repository.dart';
import 'package:plandar/sales/repository/sales_resignation_repository.dart';
import 'package:plandar/common/model/cursor_pagination_model.dart';
import 'package:plandar/common/provider/pagination_provider.dart';

final toggleProvider = StateProvider<String>((ref) => "퇴사자");

final salesResignationProvider =
    StateNotifierProvider<SalesStateNotifier, CursorPaginationBase>((ref) {
  final repository = ref.watch(salesResignationRepositoryProvider);

  // 데이터 가져오기를 명시적으로 요청할 때까지 지연합니다 (예: initState에서)
  final notifier =
      SalesStateNotifier(repository: repository, isResignation: ref.watch(toggleProvider) != "퇴사자");

  return notifier;
});

class SalesStateNotifier extends PaginationProvider<SalesItemModel, SalesResignationRepository> {
  final bool isResignation; // 퇴사자 여부를 저장하는 변수

  SalesStateNotifier({required super.repository, required this.isResignation});
//
// @override
// Future<void> fetchData() async {
//   loggerNoStack.f(isResignation ? "퇴사자 정보 조회" : "근무중인 디자이너 정보 조회");
//   if (isResignation) {
//     // 퇴사자 정보를 가져오는 API를 호출합니다.
//     final result = await repository.salesResignation();
//     state = result;
//   } else {
//     // 근무중인 디자이너 정보를 가져오는 API를 호출합니다.
//     final result = await repository.salesResignation();
//     state = result;
//   }
// }
}

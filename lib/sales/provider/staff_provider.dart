import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/sales/repository/staff_detail_repository.dart';
import 'package:plandar/common/network/api_router.dart';

final staffProvider = StateNotifierProvider<StaffStateNotifier, List<SalesItemModel>>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StaffSalesDetailRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  final notifier = StaffStateNotifier(repository: repository);
  return notifier;
});

class StaffStateNotifier extends StateNotifier<List<SalesItemModel>> {
  final StaffSalesDetailRepository repository;

  StaffStateNotifier({
    required this.repository,
  }) : super([]) {
    designerList();
  }

  designerList() async {
    final resp = await repository.designerList(page: 0);
    state = resp.data?.contents ?? [];
  }
}

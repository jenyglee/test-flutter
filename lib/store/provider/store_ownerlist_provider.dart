// owner_list_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/store/model/owner_list_model.dart';
import 'package:plandar/store/repository/store_repository.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/logging/logger.dart';

final ownerListProvider = FutureProvider.autoDispose<List<Owner>>((ref) async {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = StoreRepository(dio, baseUrl: BaseUrlConstants.baseUrl);

  try {
    final resOwnerList = await repository.getStoreOwnerList();
    if (resOwnerList.data?.ownerList == null) {
      return [];
    }
    loggerNoStack.w("resOwnerList: ${resOwnerList.data?.ownerList}");
    return resOwnerList.data!.ownerList;
  } catch (e) {
    loggerNoStack.w("오너 리스트 조회 에러: $e");
    return [];
  }
});

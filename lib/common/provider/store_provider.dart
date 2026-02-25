import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/model/login_user_store.dart';
import 'package:plandar/member/repository/member_repository.dart';

final storeProvider = StateNotifierProvider<StoreStateNotifier, LoginUserStore>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  final notifier = StoreStateNotifier(repository: repository);
  return notifier;
});

class StoreStateNotifier extends StateNotifier<LoginUserStore> {
  final MemberRepository repository;

  StoreStateNotifier({required this.repository})
      : super(LoginUserStore(
          memberName: "",
          email: "",
          memberRole: MemberRole.OWNER,
          storeName: "",
          storeCode: "",
        )) {
    getStoreInfo();
  }

  getStoreInfo() async {
    final response = await repository.getLoginUserStoreInfo();
    state = response.data!;
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/error_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/member/view/my_info/model/zimusa_id_list.dart';
import 'package:plandar/member/view/my_info/model/zimusa_login.dart';
import 'package:plandar/member/view/my_info/model/zimusa_pw_confirm.dart';

import '../repository/zimusa_repository.dart';

/// 1) Repository Provider
final zimusaRepositoryProvider = Provider<ZimusaRepository>((ref) {
  final dio = ref.read(dioProvider);
  return ZimusaRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

// 지무사 프로바이더
final zimusaLoginProvider = StateNotifierProvider<ZimusaNotifier, ZimusaState>((ref) {
  final repo = ref.read(zimusaRepositoryProvider);
  return ZimusaNotifier(repo);
});

// 지무사 프로바이더
final zimusaIDListProvider = StateNotifierProvider.autoDispose<ZimusaNotifier, ZimusaState>((ref) {
  final repo = ref.read(zimusaRepositoryProvider);
  return ZimusaNotifier(repo);
});

final zimusaPWSettingProvider =
    StateNotifierProvider.autoDispose<ZimusaNotifier, ZimusaState>((ref) {
  final repo = ref.read(zimusaRepositoryProvider);
  return ZimusaNotifier(repo);
});

final zimusaPWChangeProvider =
    StateNotifierProvider.autoDispose<ZimusaNotifier, ZimusaState>((ref) {
  final repo = ref.read(zimusaRepositoryProvider);
  return ZimusaNotifier(repo);
});

/// 2) State 정의
class ZimusaState {
  final bool isLoading;
  final String? error;
  final String? code;
  final String? temporaryPassword;
  final String? zimusaToken;
  final List<ZimusaIdListModel>? idList;

  ZimusaState({
    this.isLoading = false,
    this.error,
    this.code,
    this.temporaryPassword,
    this.zimusaToken,
    this.idList,
  });

  ZimusaState copyWith({
    bool? isLoading,
    String? error,
    String? code,
    String? temporaryPassword,
    String? zimusaToken,
    List<ZimusaIdListModel>? idList,
  }) {
    return ZimusaState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      code: code,
      temporaryPassword: temporaryPassword,
      zimusaToken: zimusaToken ?? this.zimusaToken,
      idList: idList ?? this.idList,
    );
  }
}

/// 3) Notifier 구현
class ZimusaNotifier extends StateNotifier<ZimusaState> {
  final ZimusaRepository repository;
  ZimusaNotifier(this.repository) : super(ZimusaState());

  Future<void> login({
    required String id,
    required String password,
  }) async {
    loggerNoStack.i("🟢지무사 로그인 실행");
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: "sss");
    try {
      final resp = await repository.login(body: ZimusaLoginRequest(id: id, password: password));
      print(resp);
      loggerNoStack.d("❗️loginResponse : ${resp.code}");

      if (resp.code == "S200") {
        // loggerNoStack.d("❗️loginResponse Header ${resp.response.headers}");
        state = state.copyWith(
          code: resp.code,
          zimusaToken: resp.data?.toString(),
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          code: resp.code,
          isLoading: false,
          error: resp.message,
        );
      }
    } on DioException catch (e) {
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.f("❗️confirmPassword errorResponse : ${errorResponse.code}");
      state = state.copyWith(isLoading: false, error: e.message, code: errorResponse.code);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> confirmPassword({
    required String zimusaId,
    required ZimusaPWRequest body,
  }) async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null);
    try {
      final resp = await repository.confirmPassword(
        zimusaId: zimusaId,
        body: body,
      );

      state = state.copyWith(
        isLoading: false,
        code: resp.code,
        // updatePwdResponse: resp,
      );
    } on DioException catch (e) {
      ErrorResponse errorResponse = ErrorResponse.fromJson(e.response?.data);
      loggerNoStack.f("❗️confirmPassword errorResponse : ${errorResponse.code}");
      state = state.copyWith(isLoading: false, error: e.message, code: errorResponse.code);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updatePassword({
    required String zimusaId,
    required ZimusaPWRequest body,
  }) async {
    loggerNoStack.w("❗️updatePassword body : ${body.toJson()}");
    loggerNoStack.w("❗️updatePassword zimusaId : $zimusaId");
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null);
    try {
      final resp = await repository.updatePassword(
        zimusaId: zimusaId,
        body: body,
      );
      state = state.copyWith(
        isLoading: false,
        code: resp.code,
      );
    } on DioException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getTemporaryPassword({
    required String zimusaId,
  }) async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null);
    try {
      final resp = await repository.getTemporaryPassword(zimusaId: zimusaId);
      // resp.data가 String이라 가정
      state = state.copyWith(
        isLoading: false,
        temporaryPassword: resp.data?.toString(),
      );
    } on DioException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getIdList() async {
    if (state.idList != null) return;

    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null);

    try {
      final resp = await repository.getIdList();
      // resp.data가 List<dynamic> 형태의 JSON이므로, 모델로 파싱
      final list = resp.data;

      state = state.copyWith(
        isLoading: false,
        idList: list,
      );
    } on DioException catch (e) {
      state = state.copyWith(isLoading: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

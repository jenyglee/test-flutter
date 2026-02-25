import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_history_send_message_model.dart';

// 모델 임포트
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_image_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_list_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_detail_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_request_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_category_model.dart';
import 'package:plandar/common/view/more/marketing_order/model/marketing_order_send_message_model.dart';

// Repository 임포트
import 'package:plandar/common/view/more/marketing_order/repository/marketing_order_repository.dart';

import '../../../../../config/baseurl.dart';
import '../model/marketing_order_edit_model.dart';

/// MarketingOrderRepository provider
final marketingOrderRepositoryProvider = Provider<MarketingOrderRepository>((ref) {
  final dio = ref.read(dioProvider);
  dio.options.headers['Content-Type'] = 'application/json';
  return MarketingOrderRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
});

/// MarketingOrder 상태를 관리하는 StateNotifierProvider
final marketingOrderNotifierProvider =
    StateNotifierProvider.autoDispose<MarketingOrderNotifier, MarketingOrderState>((ref) {
  final repository = ref.read(marketingOrderRepositoryProvider);
  return MarketingOrderNotifier(repository);
});

/// 마케팅 오더 관련 상태 클래스
class MarketingOrderState {
  final List<MarketingOrderInfo> orders;
  final int currentPage;
  final bool last;
  final bool isLoading;
  final String? error;
  final String? errorCode;
  final MarketingOrderImageModel? image;
  final MarketingOrderDetailModel? detail;
  final MarketingOrderEditModel? edit;
  final List<MarketingOrderCategoryModel>? categories;
  final MarketingOrderHistorySendMessageModel? historySendMessage;

  MarketingOrderState({
    this.orders = const [],
    this.currentPage = 0,
    this.last = true,
    this.isLoading = false,
    this.error,
    this.errorCode,
    this.image,
    this.detail,
    this.edit,
    this.categories,
    this.historySendMessage,
  });

  MarketingOrderState copyWith({
    List<MarketingOrderInfo>? orders,
    int? currentPage,
    bool? last,
    bool? isLoading,
    String? error,
    String? errorCode,
    MarketingOrderImageModel? image,
    MarketingOrderDetailModel? detail,
    MarketingOrderEditModel? edit,
    List<MarketingOrderCategoryModel>? categories,
    MarketingOrderHistorySendMessageModel? historySendMessage,
  }) {
    return MarketingOrderState(
      orders: orders ?? this.orders,
      currentPage: currentPage ?? this.currentPage,
      last: last ?? this.last,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      errorCode: errorCode,
      image: image ?? this.image,
      detail: detail ?? this.detail,
      edit: edit ?? this.edit,
      categories: categories ?? this.categories,
      historySendMessage: historySendMessage ?? this.historySendMessage,
    );
  }
}

/// MarketingOrder 관련 API 호출을 처리하는 Notifier
class MarketingOrderNotifier extends StateNotifier<MarketingOrderState> {
  final MarketingOrderRepository repository;

  MarketingOrderNotifier(this.repository) : super(MarketingOrderState());

  /// 대표 이미지 배너 조회
  Future<void> fetchMarketingOrderImage() async {
    loggerNoStack.i('fetchMarketingOrderImage 호출');
    if (state.isLoading) {
      loggerNoStack.i('이미 로딩 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.getMarketingOrderImage();
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false, image: response.data);
        loggerNoStack.i('대표 이미지 배너 조회 성공');
      } else {
        throw Exception('대표 이미지 배너 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderImage 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderImage 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchMarketingOrders({
    required int page,
    bool isLoadMore = false,
    bool? isMine, // 추가: 내가 작성한 글만 보기를 위한 필터 값
  }) async {
    loggerNoStack.i('fetchMarketingOrders 호출: page=$page, isLoadMore=$isLoadMore, isMine=$isMine');
    if (state.isLoading) {
      loggerNoStack.i('마케팅 오더 목록 조회 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.getMarketingOrders(page: page, isMine: isMine);
      if (response.code == "S200") {
        final newOrders =
            (response.data?.contents as List<dynamic>?)?.cast<MarketingOrderInfo>() ?? [];
        final last = response.data?.last ?? false;
        final updatedOrders = isLoadMore ? [...state.orders, ...newOrders] : newOrders;
        state = state.copyWith(
          orders: updatedOrders,
          currentPage: page,
          last: last,
          isLoading: false,
        );
        loggerNoStack.i('마케팅 오더 목록 조회 성공: 페이지 $page');
      } else {
        throw Exception('마케팅 오더 목록 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrders 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrders 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 특정 마케팅 오더 상세 조회
  Future<void> fetchMarketingOrderDetail({required int marketingOrderId}) async {
    loggerNoStack.i('fetchMarketingOrderDetail 호출: marketingOrderId=$marketingOrderId');
    if (state.isLoading) {
      loggerNoStack.i('상세 조회 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.getMarketingOrder(marketingOrderId: marketingOrderId);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false, detail: response.data);
        loggerNoStack.i('마케팅 오더 상세 조회 성공');
      } else {
        throw Exception('마케팅 오더 상세 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderDetail 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderDetail 예기치 못한 오류: $e');
      loggerNoStack.e('fetchMarketingOrderDetail 예기치 못한 오류: ${e.toString()}');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 등록
  Future<void> createMarketingOrder({required MarketingOrderRequestModel body}) async {
    loggerNoStack.i('createMarketingOrder 호출');
    if (state.isLoading) {
      loggerNoStack.i('마케팅 오더 등록 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.createMarketingOrder(body: body);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false);
        loggerNoStack.i('마케팅 오더 등록 성공');
      } else {
        throw Exception('마케팅 오더 등록 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('createMarketingOrder 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('createMarketingOrder 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 수정
  Future<void> updateMarketingOrder({
    required int marketingOrderId,
    required MarketingOrderRequestModel body,
  }) async {
    loggerNoStack.i('updateMarketingOrder 호출: marketingOrderId=$marketingOrderId');
    if (state.isLoading) {
      loggerNoStack.i('마케팅 오더 수정 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response =
          await repository.updateMarketingOrder(marketingOrderId: marketingOrderId, body: body);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false);
        loggerNoStack.i('마케팅 오더 수정 성공');
      } else {
        throw Exception('마케팅 오더 수정 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('updateMarketingOrder 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('updateMarketingOrder 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 삭제
  Future<void> deleteMarketingOrder({required int marketingOrderId}) async {
    loggerNoStack.i('deleteMarketingOrder 호출: marketingOrderId=$marketingOrderId');
    if (state.isLoading) {
      loggerNoStack.i('마케팅 오더 삭제 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.deleteMarketingOrder(marketingOrderId: marketingOrderId);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false);
        loggerNoStack.i('마케팅 오더 삭제 성공');
      } else {
        throw Exception('마케팅 오더 삭제 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('deleteMarketingOrder 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('deleteMarketingOrder 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 카테고리 목록 조회
  Future<void> fetchMarketingOrderCategories() async {
    loggerNoStack.i('fetchMarketingOrderCategories 호출');
    // if (state.isLoading) {
    //   loggerNoStack.i('카테고리 조회 중이므로 무시');
    //   return;
    // }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.getMarketingOrderCategories();
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false, categories: response.data);
        loggerNoStack.i('마케팅 오더 카테고리 조회 성공');
      } else {
        throw Exception('마케팅 오더 카테고리 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderCategories 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('fetchMarketingOrderCategories 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 댓글(쪽지) 전송
  Future<void> sendMarketingOrderMessage({
    required int marketingOrderReplyId,
    required MarketingOrderSendMessageModel body,
  }) async {
    loggerNoStack.i('sendMarketingOrderMessage 호출: marketingOrderReplyId=$marketingOrderReplyId');
    if (state.isLoading) {
      loggerNoStack.i('메시지 전송 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.createMarketingOrderSendMessage(
        marketingOrderReplyId: marketingOrderReplyId,
        body: body,
      );
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false);
        loggerNoStack.i('마케팅 오더 메시지 전송 성공');
      } else {
        throw Exception('마케팅 오더 메시지 전송 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('sendMarketingOrderMessage 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('sendMarketingOrderMessage 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 오더 댓글 파일 다운로드
  Future<void> downloadMarketingOrderFile({required int marketingOrderReplyFileId}) async {
    loggerNoStack
        .i('downloadMarketingOrderFile 호출: marketingOrderReplyFileId=$marketingOrderReplyFileId');
    if (state.isLoading) {
      loggerNoStack.i('파일 다운로드 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.downloadMarketingOrderFile(
          marketingOrderReplyFileId: marketingOrderReplyFileId);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false);
        loggerNoStack.i('마케팅 오더 파일 다운로드 성공');
      } else {
        throw Exception('마케팅 오더 파일 다운로드 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('downloadMarketingOrderFile 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('downloadMarketingOrderFile 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 마케팅 수정을 위한 상세 조회
  Future<void> fetchForUpdateMarketingOrder({required int marketingOrderId}) async {
    loggerNoStack.i('fetchForUpdateMarketingOrder 호출: marketingOrderId=$marketingOrderId');
    if (state.isLoading) {
      loggerNoStack.i('마케팅 오더 수정용 상세 조회 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response =
          await repository.getForUpdateMarketingOrder(marketingOrderId: marketingOrderId);
      if (response.code == "S200") {
        // 예시로 detail 필드에 데이터를 저장합니다. 필요시 별도의 수정용 필드를 추가할 수 있습니다.
        state = state.copyWith(isLoading: false, edit: response.data);
        loggerNoStack.i('마케팅 오더 수정용 상세 조회 성공');
      } else {
        throw Exception('마케팅 오더 수정용 상세 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('fetchForUpdateMarketingOrder 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('fetchForUpdateMarketingOrder 예기치 못한 오류: $e');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 특정 마케팅 오더 보낸 메시지 내역 조회
  Future<void> fetchMarketingOrderSendMessageHistory({required int marketingOrderReplyId}) async {
    loggerNoStack.i(
        'fetchMarketingOrderSendMessageHistory 호출: marketingOrderReplyId=$marketingOrderReplyId');
    if (state.isLoading) {
      loggerNoStack.i('상세 조회 중이므로 무시');
      return;
    }
    try {
      state = state.copyWith(isLoading: true, error: null);
      final response = await repository.getHistoryMarketingOrderSendMessage(
          marketingOrderReplyId: marketingOrderReplyId);
      if (response.code == "S200") {
        state = state.copyWith(isLoading: false, historySendMessage: response.data);
        loggerNoStack.i('마케팅 오더 보낸 메시지 내역 조회 성공');
      } else {
        throw Exception('마케팅 오더 보낸 메시지 내역 조회 실패: ${response.message}');
      }
    } on DioException catch (e, stack) {
      loggerNoStack.e('getHistoryMarketingOrderSendMessage 실패: ${e.message}');
      String? errorCode;
      if (e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('code')) {
            errorCode = data['code'] as String?;
          }
        } catch (_) {}
      }
      state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
    } catch (e, stack) {
      loggerNoStack.e('getHistoryMarketingOrderSendMessage 예기치 못한 오류: $e');
      loggerNoStack.e('getHistoryMarketingOrderSendMessage 예기치 못한 오류: ${e.toString()}');
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:dio/dio.dart';
// import 'package:plandar/common/logging/logger.dart';
// import 'package:plandar/common/view/more/marketing_order/model/marketing_order_history_send_message_model.dart';
//
// // 모델 임포트
// import 'package:plandar/common/view/more/marketing_order/model/marketing_order_list_model.dart';
// import 'package:plandar/common/view/more/marketing_order/model/marketing_order_category_model.dart';
//
// // Repository 임포트
// import 'package:plandar/common/view/more/marketing_order/repository/marketing_order_repository.dart';
//
// /// MarketingOrder 상태를 관리하는 StateNotifierProvider
// final myStoreNotifierProvider =
//     StateNotifierProvider.autoDispose<MyStoreNotifier, MyStoreState>((ref) {
//   final repository = ref.read(myStoreNotifierProvider);
//   return MyStoreNotifier(repository);
// });
//
// /// 마케팅 오더 관련 상태 클래스
// class MyStoreState {
//   final List<MarketingOrderInfo> orders;
//   final int currentPage;
//   final bool last;
//   final bool isLoading;
//   final String? error;
//   final String? errorCode;
//   final List<MarketingOrderCategoryModel>? categories;
//   final MarketingOrderHistorySendMessageModel? historySendMessage;
//
//   MyStoreState({
//     this.orders = const [],
//     this.currentPage = 0,
//     this.last = true,
//     this.isLoading = false,
//     this.error,
//     this.errorCode,
//     this.categories,
//     this.historySendMessage,
//   });
//
//   MyStoreState copyWith({
//     List<MarketingOrderInfo>? orders,
//     int? currentPage,
//     bool? last,
//     bool? isLoading,
//     String? error,
//     String? errorCode,
//     List<MarketingOrderCategoryModel>? categories,
//     MarketingOrderHistorySendMessageModel? historySendMessage,
//   }) {
//     return MyStoreState(
//       orders: orders ?? this.orders,
//       currentPage: currentPage ?? this.currentPage,
//       last: last ?? this.last,
//       isLoading: isLoading ?? this.isLoading,
//       error: error,
//       errorCode: errorCode,
//       categories: categories ?? this.categories,
//       historySendMessage: historySendMessage ?? this.historySendMessage,
//     );
//   }
// }
//
// /// MarketingOrder 관련 API 호출을 처리하는 Notifier
// class MyStoreNotifier extends StateNotifier<MyStoreNotifier> {
//   final MarketingOrderRepository repository;
//
//   MyStoreNotifier(this.repository) : super(MyStoreState());
//
//   /// 대표 이미지 배너 조회
//   Future<void> fetchMarketingOrderImage() async {
//     loggerNoStack.i('fetchMarketingOrderImage 호출');
//     if (state.isLoading) {
//       loggerNoStack.i('이미 로딩 중이므로 무시');
//       return;
//     }
//     try {
//       state = state.copyWith(isLoading: true, error: null);
//       final response = await repository.getMarketingOrderImage();
//       if (response.code == "S200") {
//         state = state.copyWith(isLoading: false, image: response.data);
//         loggerNoStack.i('대표 이미지 배너 조회 성공');
//       } else {
//         throw Exception('대표 이미지 배너 조회 실패: ${response.message}');
//       }
//     } on DioException catch (e, stack) {
//       loggerNoStack.e('fetchMarketingOrderImage 실패: ${e.message}');
//       String? errorCode;
//       if (e.response?.data != null) {
//         try {
//           final data = e.response!.data;
//           if (data is Map<String, dynamic> && data.containsKey('code')) {
//             errorCode = data['code'] as String?;
//           }
//         } catch (_) {}
//       }
//       state = state.copyWith(isLoading: false, error: e.message, errorCode: errorCode);
//     } catch (e, stack) {
//       loggerNoStack.e('fetchMarketingOrderImage 예기치 못한 오류: $e');
//       state = state.copyWith(isLoading: false, error: e.toString());
//     }
//   }
//
//
//   }
// }

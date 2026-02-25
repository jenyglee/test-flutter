// // lib/store_visit/provider/store_visit_provider.dart
//
// import 'package:dio/dio.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:plandar/common/components/popup/popup_basic.dart';
// import 'package:plandar/common/const/data.dart';
// import 'package:plandar/common/dio/dio.dart';
// import 'package:plandar/common/logging/logger.dart';
// import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_designer_history_model.dart';
// import 'package:plandar/common/view/more/apply_top_designer/model/apply_top_desinger_request.dart';
// import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
// import 'package:plandar/common/view/more/apply_top_designer/repository/apply_top_designer_repository.dart';
// import 'package:plandar/config/baseurl.dart';
//
// // Provider for the SubmitCommentNotifier
// final applyTopDesignerProvider =
//     StateNotifierProvider<ApplyTopDesignerNotifer, ApplyTopDesignerState>((ref) {
//   final dio = Dio();
//   dio.interceptors.add(CustomInterceptor(storage: storage)); // Add interceptor for logging
//   final repository = ApplyTopDesignerRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
//
//   return ApplyTopDesignerNotifer(repository); // ref 추가
// });
//
// class ApplyTopDesignerState {
//   final bool isLoading;
//   final String? error;
//   final String? errorCode;
//   final ApplyTopDesignerHistoryModel? applyTopDesignerHistoryModel; // 새로운 필드 추가
//
//   ApplyTopDesignerState({
//     this.isLoading = false,
//     this.error,
//     this.errorCode,
//     this.applyTopDesignerHistoryModel, // 새로운 필드 추가
//   });
//
//   ApplyTopDesignerState copyWith({
//     int? currentPage,
//     bool? last,
//     bool? isLoading,
//     String? error,
//     String? errorCode,
//     ApplyTopDesignerHistoryModel? applyTopDesignerHistoryModel,
//   }) {
//     return ApplyTopDesignerState(
//       isLoading: isLoading ?? this.isLoading,
//       error: error,
//       errorCode: errorCode,
//       applyTopDesignerHistoryModel: applyTopDesignerHistoryModel,
//     );
//   }
// }
//
// class ApplyTopDesignerNotifer extends StateNotifier<ApplyTopDesignerState> {
//   final ApplyTopDesignerRepository repository;
//
//   ApplyTopDesignerNotifer(this.repository) : super(ApplyTopDesignerState());
//
//   // 승급 요청
//   Future<void> requestTopDesignerPromotion({
//     required BuildContext context,
//     required int promotionTargetMemberId,
//     required String cutPriceType,
//   }) async {
//     state = state.copyWith(isLoading: true, error: null);
//
//     try {
//       loggerNoStack.f("승급 요청 시작");
//       loggerNoStack.f("promotionTargetMemberId: $promotionTargetMemberId");
//       loggerNoStack.f("cutPriceType: $cutPriceType");
//       // 승급 요청 객체 생성
//       final promotionRequest = ApplyTopDesingerRequest(
//         promotionTargetMemberId: promotionTargetMemberId,
//         cutPriceType: cutPriceType,
//       );
//
//       // API 호출: 승급 요청
//       final response = await repository.requestPositionPromotion(body: promotionRequest);
//       loggerNoStack.f("매장 방문 요청 response :: $response");
//
//       // 응답 처리
//       if (response.code == "S200") {
//         loggerNoStack.f("탑디자이너 승급 신청 완료");
//
//         // 승급 신청 완료 다이얼로그 띄우기
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (_) {
//             return PopupBasic(
//               title: "신청 완료",
//               content: "관리자 검토 후 알림이 발송됩니다.",
//               buttonTextFirst: "확인",
//               onPressFirst: () {
//                 context.pop();
//                 context.pop();
//               },
//             );
//           },
//         );
//
//         state = AsyncValue.data(null); // 성공 상태로 변경
//       } else {
//         throw Exception('Failed to submit promotion request'); // 실패 시 예외 처리
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("매장 방문 요청 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
//     }
//   }
//
//   // 디자이너 목록 조회
//   Future<List<DesignersResponse?>> getDesignerList() async {
//     state = const AsyncValue.loading(); // 상태를 로딩으로 설정
//
//     try {
//       // API 호출: 디자이너 목록 조회
//       final response = await repository.getDesignerList();
//
//       if (response.code == "S200" && response.data != null) {
//         loggerNoStack.f("디자이너 목록 조회 완료: ${response.data}");
//
//         // Deserialize the response into the model
//         final promotionTargetDesignerModel = response.data;
//         List<DesignersResponse?> designers = promotionTargetDesignerModel?.designers ?? [];
//
//         // Return the designers list directly
//         state = AsyncValue.data(promotionTargetDesignerModel); // 성공 상태로 변경
//         return designers; // Return the designers list
//       } else {
//         throw Exception('Failed to fetch designer list');
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("디자이너 목록 조회 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
//       return []; // Return an empty list in case of error
//     }
//   }
//
//   // 내 매장 정보 조회
//   Future<String?> getMyStoreName() async {
//     state = const AsyncValue.loading(); // 상태를 로딩으로 설정
//
//     try {
//       // API 호출: 내 매장 정보 조회
//       final response = await repository.getMyStoreName();
//
//       if (response.code == "S200" && response.data != null) {
//         // Assuming response.data contains the store name as a string
//         String? storeName = response.data?.storeName; // Extract store name from response
//
//         loggerNoStack.f("내 매장 정보 조회 완료: $storeName");
//
//         state = AsyncValue.data(storeName); // Return the store name
//         return storeName; // Return store name string
//       } else {
//         throw Exception('Failed to fetch store name');
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("내 매장 정보 조회 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
//       rethrow; // Optionally rethrow the exception for handling upstream
//     }
//   }
//
//   // 승급 요청 상세 조회
//   Future<void> getPositionPromotion({
//     required String topDesignerPromotionId,
//   }) async {
//     try {
//       final response = await repository.getPositionPromotion(
//         topDesignerPromotionId: topDesignerPromotionId,
//       );
//
//       if (response.code == "S200" && response.data != null) {
//       } else {
//         throw Exception('Failed to fetch getPositionPromotion info');
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("승급 상세 조회 실패 $e");
//       state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
//       rethrow; // Optionally rethrow the exception for handling upstream
//     }
//   }
//
//   // 승급 요청 취소
//   Future<void> patchPositionPromotion({
//     required String topDesignerPromotionId,
//   }) async {
//     state = const AsyncValue.loading(); // 상태를 로딩으로 설정
//
//     try {
//       // API 호출: 내 매장 정보 조회
//       final response = await repository.patchPositionPromotion(
//         topDesignerPromotionId: topDesignerPromotionId,
//       );
//
//       if (response.code == "S200" && response.data != null) {
//       } else {
//         throw Exception('Failed to fetch store name');
//       }
//     } on DioException catch (e) {
//       loggerNoStack.e("내 매장 정보 조회 실패: $e");
//       state = AsyncValue.error(e, StackTrace.current); // 오류 상태로 변경
//       rethrow; // Optionally rethrow the exception for handling upstream
//     }
//   }
// }

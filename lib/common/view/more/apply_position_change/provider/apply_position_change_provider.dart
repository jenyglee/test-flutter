// lib/store_visit/provider/store_visit_provider.dart

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/view/more/apply_position_change/model/apply_position_change_request.dart';
import 'package:plandar/common/view/more/apply_position_change/repository/apply_position_change_repository.dart';
import 'package:plandar/common/view/more/apply_top_designer/model/promotion_target_designer_model.dart';
import 'package:plandar/config/baseurl.dart';

class ApplyPositionChangeState {
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;
  final List<DesignersResponse?>? designers;
  final String? storeName;

  ApplyPositionChangeState({
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
    this.designers,
    this.storeName,
  });

  ApplyPositionChangeState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
    List<DesignersResponse?>? designers,
    String? storeName,
  }) {
    return ApplyPositionChangeState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
      designers: designers ?? this.designers,
      storeName: storeName ?? this.storeName,
    );
  }
}

final applyPositionChangeProvider =
    StateNotifierProvider<ApplyTopDesignerNotifier, ApplyPositionChangeState>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage)); // 로깅을 위한 인터셉터 추가
  final repository = ApplyPositionChangeRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  return ApplyTopDesignerNotifier(repository);
});

class ApplyTopDesignerNotifier extends StateNotifier<ApplyPositionChangeState> {
  final ApplyPositionChangeRepository repository;

  ApplyTopDesignerNotifier(this.repository) : super(ApplyPositionChangeState());

  // 직책 승급 요청
  Future<void> requestTopDesignerPromotion({
    required BuildContext context,
    required int promotionTargetMemberId,
    required String priceTableType,
    required String priceType,
    required String imageFile, // 원본 Image Path
    required bool longTermDesignerTitle,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null, isSuccess: false);

    try {
      loggerNoStack.f("직책 승급 요청 시작");
      loggerNoStack.f("promotionTargetMemberId: $promotionTargetMemberId");
      loggerNoStack.f("priceTableType: $priceTableType");
      loggerNoStack.f("priceType: $priceType");
      loggerNoStack.f("imageFile: $imageFile");
      loggerNoStack.f("longTermDesignerTitle: $longTermDesignerTitle");

      // 1) API 보낼 Request Body 생성
      final positionChangeRequest = ApplyPositionChangeRequest(
        promotionTargetMemberId: promotionTargetMemberId,
        priceTableType: priceTableType,
        priceType: priceType,
        longTermDesignerTitle: longTermDesignerTitle,
      );

      // 2) 원본 File 인스턴스 생성
      final originalImage = File(imageFile);

      final originalSizeBytes = originalImage.lengthSync();
      loggerNoStack.f("원본 파일 크기(바이트): $originalSizeBytes");
      loggerNoStack.f("원본 파일 크기(KB): ${originalSizeBytes / 1024}");
      loggerNoStack.f("원본 파일 크기(MB): ${originalSizeBytes / (1024 * 1024)}");

      // 3) 원본 이미지를 바로 서버에 전송 (이미지 압축 단계 생략)
      final response = await repository.requestPositionChange3(
        request: positionChangeRequest,
        imageFile: originalImage, // 압축 없이 원본 파일 사용
      );
      loggerNoStack.f("직책 승급 요청 response :: $response");

      // 4) 응답 처리
      if (response.code == "S200") {
        loggerNoStack.f("직책 승급 요청 성공");
        state = state.copyWith(isLoading: false, errorMessage: null, isSuccess: true);

        // 승급 신청 완료 다이얼로그 띄우기
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (_) {
            return PopupBasic(
              title: "신청 완료",
              content: "관리자 검토 후 알림이 발송됩니다.",
              buttonTextFirst: "확인",
              onPressFirst: () {
                context.pop('success');
                context.pop('success');
              },
            );
          },
        );
        state = state.copyWith(isLoading: false, isSuccess: true);
      } else {
        throw Exception('Failed to submit promotion request');
      }
    } on DioException catch (e) {
      loggerNoStack.e("매장 방문 요청 실패: $e");
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  // 디자이너 목록 조회
  Future<List<DesignersResponse?>> getDesignerList() async {
    state = state.copyWith(isLoading: true, errorMessage: null, isSuccess: false);

    try {
      // API 호출: 디자이너 목록 조회
      final response = await repository.getDesignerList();

      if (response.code == "S200" && response.data != null) {
        loggerNoStack.f("디자이너 목록 조회 완료: ${response.data}");

        // Deserialize the response into the model
        final promotionTargetDesignerModel = response.data;
        List<DesignersResponse?> designers = promotionTargetDesignerModel?.designers ?? [];

        // Return the designers list directly
        state = state.copyWith(isLoading: false, isSuccess: true);
        return designers; // Return the designers list
      } else {
        throw Exception('Failed to fetch designer list');
      }
    } on DioException catch (e) {
      loggerNoStack.e("디자이너 목록 조회 실패: $e");
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return []; // Return an empty list in case of error
    }
  }

  // 내 매장 정보 조회
  Future<String?> getMyStoreName() async {
    state = state.copyWith(isLoading: true, errorMessage: null, isSuccess: false);

    try {
      // API 호출: 내 매장 정보 조회
      final response = await repository.getMyStoreName();

      if (response.code == "S200" && response.data != null) {
        // Assuming response.data contains the store name as a string
        String? storeName = response.data?.storeName; // Extract store name from response

        loggerNoStack.f("내 매장 정보 조회 완료: $storeName");

        return storeName; // Return store name string
      } else {
        throw Exception('Failed to fetch store name');
      }
    } on DioException catch (e) {
      loggerNoStack.e("내 매장 정보 조회 실패: $e");
      state = state.copyWith(isLoading: true, errorMessage: null, isSuccess: false);
      rethrow; // Optionally rethrow the exception for handling upstream
    }
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'comeback_allowance_history_model.freezed.dart';
part 'comeback_allowance_history_model.g.dart';

@freezed
class ComebackAllowanceHistoryModel with _$ComebackAllowanceHistoryModel {
  factory ComebackAllowanceHistoryModel({
    required int id, // 신청 ID
    required String appliedAt, // 신청일시
    required String appType, // 앱 타입
    required String brandType, // 브랜드 타입
    required String storeName, // 매장명
    required String applicantName, // 신청자명
    required String phoneNumber, // 연락처
    required String bankName, // 은행명
    required String accountHolder, // 예금주
    required String accountNumber, // 계좌번호
    required String idCardImageUrl, // 신분증 이미지 URL
    required String bankbookImageUrl, // 통장 이미지 URL
    required String messageImageUrl, // 문자 수신 화면 이미지 URL
    required String status, // 처리 상태
    String? rejectionReason, // 거절 사유
    String? processedAt, // 처리일시
  }) = _ComebackAllowanceHistoryModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ComebackAllowanceHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ComebackAllowanceHistoryModelFromJson(json);
}

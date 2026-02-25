import 'package:freezed_annotation/freezed_annotation.dart';

part 'store_visit_history_model.freezed.dart';
part 'store_visit_history_model.g.dart';

@freezed
class StoreVisitHistoryModel with _$StoreVisitHistoryModel {
  factory StoreVisitHistoryModel({
    required bool headManagerYn, // 헤드 매니저 여부
    required String preferredSchedule, // 선호 일정 (예: "2025-01-21")
    required String inquiryType, // 문의 유형 (예: "FRANCHISE_MANAGEMENT")
    required String phoneNumber, // 전화번호 (예: "12312321321")
    required String status, // 상태 (예: "방문 보류")
    String? refuseContents, // 거절 내용 (선택 사항, 예: "ㅁㄴㅇ")
  }) = _StoreVisitHistoryModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory StoreVisitHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$StoreVisitHistoryModelFromJson(json);
}

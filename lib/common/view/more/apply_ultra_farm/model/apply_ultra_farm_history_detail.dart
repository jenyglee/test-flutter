import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_ultra_farm_history_detail.freezed.dart';
part 'apply_ultra_farm_history_detail.g.dart';

@freezed
class ApplyUltraFarmHistoryDetail with _$ApplyUltraFarmHistoryDetail {
  factory ApplyUltraFarmHistoryDetail({
    required String name, // 이름
    required String storeName, // 매장명
    required String phoneNumber, // 전화번호
    required String residentRegistrationFirstNumber, // 주민등록번호 앞자리
    required String residentRegistrationSecondNumber, // 주민등록번호 뒷자리
    required String bankName, // 은행명
    required String accountHolder, // 예금주명
    required String accountNumber, // 계좌번호
    required String status, // 상태
    String? refuseContents, // 거절 사유
  }) = _ApplyUltraFarmHistoryDetail;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ApplyUltraFarmHistoryDetail.fromJson(Map<String, dynamic> json) =>
      _$ApplyUltraFarmHistoryDetailFromJson(json);
}

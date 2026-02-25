import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_ultra_farm_history.freezed.dart';
part 'apply_ultra_farm_history.g.dart';

@freezed
class ApplyUltraFarmHistory with _$ApplyUltraFarmHistory {
  factory ApplyUltraFarmHistory({
    required bool isCompleted, // 데이터 존재 여부
    required String ultraFarmId, // 울트라팜 ID
    required String residentRegistrationFirstNumber, // 주민등록번호 앞자리
    required String residentRegistrationSecondNumber, // 주민등록번호 뒷자리
    required String bankName, // 은행명
    required String accountHolder, // 예금주명
    required String accountNumber, // 계좌번호
  }) = _ApplyUltraFarmHistory;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ApplyUltraFarmHistory.fromJson(Map<String, dynamic> json) =>
      _$ApplyUltraFarmHistoryFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_resort_history_model.freezed.dart';
part 'apply_resort_history_model.g.dart';

@freezed
class ApplyResortHistoryModel with _$ApplyResortHistoryModel {
  factory ApplyResortHistoryModel({
    required String storeName, // 지점명
    required String name, // 신청 대상
    required String memberPhoneNumber, // 신청 대상 연락처
    required String joinDate, // 입사일 (예: "2024-12-12")
    required String resort, // 리조트명
    required String accommodation, // 숙소명
    required String roomType, // 객실 타입
    required String userName, // 이용자 이름
    required String phoneNumber, // 이용자 전화번호
    required int numberOfPeople, // 인원수
    required String status, // 상태
    String? refuseContents, // 거절 사유
  }) = _ApplyResortHistoryModel;

  factory ApplyResortHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ApplyResortHistoryModelFromJson(json);
}

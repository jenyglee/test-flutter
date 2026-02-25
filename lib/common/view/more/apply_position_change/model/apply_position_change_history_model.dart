import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_position_change_history_model.freezed.dart';
part 'apply_position_change_history_model.g.dart';

@freezed
class ApplyPositionChangeHistoryModel with _$ApplyPositionChangeHistoryModel {
  factory ApplyPositionChangeHistoryModel({
    required String name, // 신청 대상명
    required String storeName, // 스토어 이름
    String? profileImageUrl, // 프로필 이미지 URL
    String? beforeDesignerPosition, // 이전 (2025.12.25 이후는 null)
    String? afterDesignerPosition, // 이후 (2025.12.25 이후는 null)
    String? refuseContents, // 거절사유
    String? priceTableType, // 가격표 타입 (2025.12.25 이후 추가)
    String? priceType, // 신청 타입 (2025.12.25 이후 추가)
    @Default(false) bool longTermDesignerTitle, // 장기 위촉자 타이틀 신청 여부
  }) = _ApplyPositionChangeHistoryModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ApplyPositionChangeHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ApplyPositionChangeHistoryModelFromJson(json);
}

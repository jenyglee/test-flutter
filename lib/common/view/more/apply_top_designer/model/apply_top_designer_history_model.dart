import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_top_designer_history_model.freezed.dart';
part 'apply_top_designer_history_model.g.dart';

@freezed
class ApplyTopDesignerHistoryModel with _$ApplyTopDesignerHistoryModel {
  factory ApplyTopDesignerHistoryModel({
    required String name, // 가입 날짜 (예: "2024-12-12")
    required String storeName, // 리조트 이름 (예: "HANHWA")
    required String cutPriceType, // 숙박 형태
    required String status, // 방 종류
    String? refuseContents, // 이름
    String? priceTableType, // 가격표 타입 (2025.12.25 이후 추가)
    @Default(false) bool longTermDesignerTitle, // 장기 위촉자 타이틀 신청 여부
  }) = _ApplyTopDesignerHistoryModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ApplyTopDesignerHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ApplyTopDesignerHistoryModelFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_resort_model.freezed.dart';
part 'apply_resort_model.g.dart';

@freezed
class ApplyResortModel with _$ApplyResortModel {
  factory ApplyResortModel({
    required String joinDate, // 가입 날짜 (예: "2024-12-12")
    required String resort, // 리조트 이름 (예: "HANHWA")
    required String accommodation, // 숙박 형태
    required String roomType, // 방 종류
    required String name, // 이름
    required String phoneNumber, // 전화번호
    required int numberOfPeople, // 인원 수
  }) = _ApplyResortModel;

  // JSON 데이터를 객체로 변환하는 팩토리 생성자
  factory ApplyResortModel.fromJson(Map<String, dynamic> json) => _$ApplyResortModelFromJson(json);
}

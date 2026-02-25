import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_history_model.freezed.dart';
part 'apply_history_model.g.dart';

@freezed
class ApplyHistoryModel with _$ApplyHistoryModel {
  const factory ApplyHistoryModel({
    required String applicationType, // 신청 유형
    required int id, // 고유 ID
    required String name, // 신청 이름
    required String date, // 신청 날짜
    required String status, // 신청 상태
  }) = _ApplyHistoryModel;

  factory ApplyHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ApplyHistoryModelFromJson(json);
}

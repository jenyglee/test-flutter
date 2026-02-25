import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'accusation_reply_model.g.dart';
part 'accusation_reply_model.freezed.dart';

@freezed
class AccusationReplyModel with _$AccusationReplyModel {
  factory AccusationReplyModel({
    required int accusationCount, // 신고 횟수
    required int limitedDays, // 이용 제한 일자
  }) = _AccusationReplyModel;

  factory AccusationReplyModel.fromJson(Map<String, dynamic> json) =>
      _$AccusationReplyModelFromJson(json);
}

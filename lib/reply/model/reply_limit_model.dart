import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reply_limit_model.g.dart';
part 'reply_limit_model.freezed.dart';

@freezed
class ReplyLimitModel with _$ReplyLimitModel {
  factory ReplyLimitModel({
    required int accusationCount, // 신고 횟수
    required int limitedDays, // 이용 제한 일자
    required bool visibleYn, // 표시 여부
  }) = _ReplyLimitModel;

  factory ReplyLimitModel.fromJson(Map<String, dynamic> json) => _$ReplyLimitModelFromJson(json);
}

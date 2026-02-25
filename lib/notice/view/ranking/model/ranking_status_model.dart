import 'package:freezed_annotation/freezed_annotation.dart';
part 'ranking_status_model.freezed.dart';
part 'ranking_status_model.g.dart';

@freezed
class RankingStatusModel with _$RankingStatusModel {
  const factory RankingStatusModel({
    required bool hasData,
  }) = _RankingStatusModel;

  factory RankingStatusModel.fromJson(Map<String, dynamic> json) =>
      _$RankingStatusModelFromJson(json);
}

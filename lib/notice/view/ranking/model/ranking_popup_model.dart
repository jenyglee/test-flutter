import 'package:freezed_annotation/freezed_annotation.dart';
part 'ranking_popup_model.freezed.dart';
part 'ranking_popup_model.g.dart';

@freezed
class RankingPopupModel with _$RankingPopupModel {
  const factory RankingPopupModel({
    required bool isPopup,
    String? ranking,
  }) = _RankingPopupModel;

  factory RankingPopupModel.fromJson(Map<String, dynamic> json) =>
      _$RankingPopupModelFromJson(json);
}

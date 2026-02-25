import 'package:freezed_annotation/freezed_annotation.dart';
part 'ranking_model.freezed.dart';
part 'ranking_model.g.dart';

@freezed
class RankingModel with _$RankingModel {
  const factory RankingModel({
    required String order, // 순위
    int? gapOrder, // 순위 변동
    required String brandName, // 브랜드명
    required String storeName, // 지점명
    required String nickname, // 디자이너명
    required String percent, // 퍼센트
    required String amount, // 시간/돈/정보의 양
    String? city, // 시도
    bool? isDeadline, // 마감 여부
  }) = _RankingModel;

  factory RankingModel.fromJson(Map<String, dynamic> json) => _$RankingModelFromJson(json);
}

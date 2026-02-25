import 'package:freezed_annotation/freezed_annotation.dart';
part 'ranking_country_model.freezed.dart';
part 'ranking_country_model.g.dart';

@freezed
class RankingCountryModel with _$RankingCountryModel {
  const factory RankingCountryModel({
    required String order, // 순위
    required String branName, // 브랜드명
    required String storeName, // 지점명
    required String nickname, // 디자이너명
    required String percent, // 퍼센트
    required String amount, // 시간/돈/정보의 양
    required String city, // 시도
  }) = _RankingCountryModel;

  factory RankingCountryModel.fromJson(Map<String, dynamic> json) =>
      _$RankingCountryModelFromJson(json);
}

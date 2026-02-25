import 'package:json_annotation/json_annotation.dart';

part 'card_board_model.g.dart';

@JsonSerializable()
class CardBoardModel {
  int noticeId;
  String categoryName;
  String title;
  String organization;
  String createdDate;
  bool readOrNot;

  CardBoardModel({
    required this.noticeId,
    required this.categoryName,
    required this.title,
    required this.organization,
    required this.createdDate,
    required this.readOrNot,
  });

  factory CardBoardModel.fromJson(Map<String, dynamic> json) =>
      _$CardBoardModelFromJson(json);
}

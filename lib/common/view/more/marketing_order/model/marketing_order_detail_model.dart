import 'package:freezed_annotation/freezed_annotation.dart';

part 'marketing_order_detail_model.freezed.dart';
part 'marketing_order_detail_model.g.dart';

@freezed
class MarketingOrderDetailModel with _$MarketingOrderDetailModel {
  factory MarketingOrderDetailModel({
    required String title,
    required String writeDate,
    required String storeName,
    required String contents,
    required List<MarketingOrderReplyModel> replies,
  }) = _MarketingOrderDetailModel;

  factory MarketingOrderDetailModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderDetailModelFromJson(json);
}

@freezed
class MarketingOrderReplyModel with _$MarketingOrderReplyModel {
  factory MarketingOrderReplyModel({
    required int replyId,
    required String writer,
    required String writeDate,
    required String contents,
    required bool isAnswered,
    required String fileType,
    required List<FileData> files,
  }) = _MarketingOrderReplyModel;

  factory MarketingOrderReplyModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderReplyModelFromJson(json);
}

@freezed
class FileData with _$FileData {
  factory FileData({
    required int fileId,
    required String originalFileName,
  }) = _FileData;

  factory FileData.fromJson(Map<String, dynamic> json) => _$FileDataFromJson(json);
}

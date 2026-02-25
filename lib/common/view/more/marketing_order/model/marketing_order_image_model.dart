import 'package:freezed_annotation/freezed_annotation.dart';
part 'marketing_order_image_model.freezed.dart';
part 'marketing_order_image_model.g.dart';

@freezed
class MarketingOrderImageModel with _$MarketingOrderImageModel {
  const factory MarketingOrderImageModel({
    required String bannerUrl,
    required String detailsUrl,
  }) = _MarketingOrderImageModel;

  factory MarketingOrderImageModel.fromJson(Map<String, dynamic> json) =>
      _$MarketingOrderImageModelFromJson(json);
}

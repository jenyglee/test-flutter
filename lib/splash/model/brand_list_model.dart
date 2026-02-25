import 'package:freezed_annotation/freezed_annotation.dart';

part 'brand_list_model.freezed.dart';
part 'brand_list_model.g.dart';

@freezed
class BrandListModel with _$BrandListModel {
  const factory BrandListModel({
    required String type,
    required int brandInfoId,
    String? iconImage,
    String? iconTitle,
    String? url,
    String? logoImage,
    String? logoTitle,

  }) = _BrandListModel;

  factory BrandListModel.fromJson(Map<String, dynamic> json) => _$BrandListModelFromJson(json);
}

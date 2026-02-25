import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/notification/model/notification_model.dart';
part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel {
  List<BrandInfoDetailResponse?> contents;
  int? page;
  bool? first;
  bool? last;

  BrandModel({
    required this.contents,
    this.page,
    this.first,
    this.last,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) => _$BrandModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrandModelToJson(this);
}

@JsonSerializable()
class BrandInfoDetailResponse {
  final int brandInfoId;
  final String representationImage;
  final String logoImage;
  String contents;
  final String representationColor;

  BrandInfoDetailResponse({
    required this.brandInfoId,
    required this.representationImage,
    required this.logoImage,
    this.contents = "",
    required this.representationColor,
  });

  factory BrandInfoDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$BrandInfoDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BrandInfoDetailResponseToJson(this);
}

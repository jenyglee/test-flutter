import 'package:json_annotation/json_annotation.dart';
part 'brand_type_model.g.dart';

@JsonSerializable()
class BrandTypeModel {
  final String brandType;

  BrandTypeModel({
    required this.brandType,
  });

  factory BrandTypeModel.fromJson(Map<String, dynamic> json) => _$BrandTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrandTypeModelToJson(this);
}

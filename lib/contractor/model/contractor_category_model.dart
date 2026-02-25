import 'package:json_annotation/json_annotation.dart';
part 'contractor_category_model.g.dart';

@JsonSerializable()
class ContractorCategoryModel {
  int categoryId;
  String name;
  String salonExposureType;

  ContractorCategoryModel({
    required this.categoryId,
    required this.name,
    required this.salonExposureType,
  });

  factory ContractorCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ContractorCategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContractorCategoryModelToJson(this);
}

import 'package:json_annotation/json_annotation.dart';
part 'store_name_model.g.dart';

@JsonSerializable()
class StoreNameModel {
  final String storeName;
  final String? phoneNumber;
  final String? name;
  final String? stylistName;

  StoreNameModel({
    required this.storeName,
    this.phoneNumber,
    this.name,
    this.stylistName,
  });

  factory StoreNameModel.fromJson(Map<String, dynamic> json) => _$StoreNameModelFromJson(json);
  Map<String, dynamic> toJson() => _$StoreNameModelToJson(this);
}

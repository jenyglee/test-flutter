import 'package:json_annotation/json_annotation.dart';
part 'stores_model.g.dart';

@JsonSerializable()
class StoresModel {
  int storeId; // 매장 id
  String name; // 매장명

  StoresModel({
    required this.storeId,
    required this.name,
  });

  factory StoresModel.fromJson(Map<String, dynamic> json) =>
      _$StoresModelFromJson(json);
}
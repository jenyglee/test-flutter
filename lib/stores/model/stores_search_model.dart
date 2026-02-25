import 'package:json_annotation/json_annotation.dart';

part 'stores_search_model.g.dart';

@JsonSerializable()
class StoresSearchModel {
  int storeId; // 매장 id
  String name; // 매장명
  String address; // 매장 주소
  String code; // 매장 code
  bool registerYn; // 매장 등록 여부

  StoresSearchModel({
    required this.storeId,
    required this.name,
    required this.address,
    required this.code,
    required this.registerYn,
  });

  factory StoresSearchModel.fromJson(Map<String, dynamic> json) =>
      _$StoresSearchModelFromJson(json);
}

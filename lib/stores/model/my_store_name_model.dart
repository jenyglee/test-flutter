import 'package:json_annotation/json_annotation.dart';

part 'my_store_name_model.g.dart';

@JsonSerializable()
class MyStoreNameModel {
  String name; // 매장명

  MyStoreNameModel({
    required this.name,
  });

  factory MyStoreNameModel.fromJson(Map<String, dynamic> json) => _$MyStoreNameModelFromJson(json);
}

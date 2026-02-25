import 'package:json_annotation/json_annotation.dart';

part 'stores_my_model.g.dart';

@JsonSerializable()
class StoresMyModel {
  int storeId; // 회원 매장 id
  String name; // 매장명
  String phoneNumber; // 매장 전화번호
  String openDate; // 매장 오픈일
  String address; // 매장 주소


  StoresMyModel({
    required this.storeId,
    required this.name,
    required this.phoneNumber,
    required this.openDate,
    required this.address,
  });

  factory StoresMyModel.fromJson(Map<String, dynamic> json) =>
      _$StoresMyModelFromJson(json);
}

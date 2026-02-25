import 'package:json_annotation/json_annotation.dart';

part 'owner_list_model.g.dart';

enum OWNER_STATUS {
  MAIN_OWNER,
  SUB_OWNER,
}

String ownerStatus(OWNER_STATUS status) {
  return status.toString().split('.').last;
}

@JsonSerializable()
class OwnerListModel {
  List<Owner> ownerList; // 오너 리스트

  OwnerListModel({
    required this.ownerList,
  });

  factory OwnerListModel.fromJson(Map<String, dynamic> json) => _$OwnerListModelFromJson(json);

  Map<String, dynamic> toJson() => _$OwnerListModelToJson(this);
}

@JsonSerializable()
class Owner {
  String ownerStatus; // 오너 상태
  String name; // 이름
  String mbti; // MBTI

  Owner({
    required this.ownerStatus,
    required this.name,
    required this.mbti,
  });

  factory Owner.fromJson(Map<String, dynamic> json) => _$OwnerFromJson(json);

  Map<String, dynamic> toJson() => _$OwnerToJson(this);
}

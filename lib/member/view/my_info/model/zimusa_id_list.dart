import 'package:json_annotation/json_annotation.dart';
part 'zimusa_id_list.g.dart';

@JsonSerializable()
class ZimusaIdListModel {
  String id;
  String storeName;
  bool isSettingPassword;

  ZimusaIdListModel({
    required this.id,
    required this.storeName,
    required this.isSettingPassword,
  });

  factory ZimusaIdListModel.fromJson(Map<String, dynamic> json) =>
      _$ZimusaIdListModelFromJson(json);
}

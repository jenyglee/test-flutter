import 'package:json_annotation/json_annotation.dart';
import 'package:plandar/common/model/model_with_id.dart';
part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel {
  List<NotificationItemModel> contents;
  int? page;
  bool? first;
  bool? last;

  NotificationModel({
    required this.contents,
    this.page,
    this.first,
    this.last,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}

@JsonSerializable()
class NotificationItemModel extends IModelWithId {
  final int memberPushNotificationId;
  final String title;
  final String contents;
  final String sendDate;
  bool isInquiry;
  final String type;
  int? noticeId;
  int? detailsId;
  String? categoryName;

  NotificationItemModel({
    required this.memberPushNotificationId,
    required this.title,
    required this.contents,
    required this.sendDate,
    required this.isInquiry,
    required this.type,
    this.noticeId,
    this.detailsId,
    this.categoryName,
  });

  factory NotificationItemModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemModelToJson(this);
}

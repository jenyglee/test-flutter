import 'package:json_annotation/json_annotation.dart';
part 'notification_check_model.g.dart';

@JsonSerializable()
class NotificationCheckModel {
  final bool isNotification;
  final bool hasMBTI;

  NotificationCheckModel({
    required this.isNotification,
    required this.hasMBTI,
  });

  factory NotificationCheckModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationCheckModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationCheckModelToJson(this);
}

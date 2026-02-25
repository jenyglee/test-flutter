import 'package:json_annotation/json_annotation.dart';

part 'post_deviceinfo_body.g.dart';

@JsonSerializable()
class PostDeviceInfoBody {
  final String fcmToken;
  final String deviceNumber;
  final String appVersion;
  final String deviceType;

  PostDeviceInfoBody({
    required this.fcmToken,
    required this.deviceNumber,
    required this.appVersion,
    required this.deviceType,
  });

  factory PostDeviceInfoBody.fromJson(Map<String, dynamic> json) =>
      _$PostDeviceInfoBodyFromJson(json);

  Map<String, dynamic> toJson() => _$PostDeviceInfoBodyToJson(this);
}

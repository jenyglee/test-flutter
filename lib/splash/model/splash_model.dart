import 'package:json_annotation/json_annotation.dart';

part 'splash_model.g.dart';

@JsonSerializable()
class SplashModel {
  final SplashModelItem splash;

  SplashModel({
    required this.splash,
  });

  // factory SplashModel.fromJson(Map<String, dynamic> json) => _$SplashModelFromJson(json);
  factory SplashModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      // 처리할 작업 추가
      throw Exception("Received null JSON data");
    }
    return _$SplashModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SplashModelToJson(this);
}

@JsonSerializable()
class SplashModelItem {
  final String installType;
  final String deviceType;
  final String version;
  final String storeUrl;
  final bool forcedUpdate;
  bool hasMBTI = false;

  SplashModelItem({
    required String this.installType,
    required String this.deviceType,
    required String this.version,
    required String this.storeUrl,
    required bool this.forcedUpdate,
    required this.hasMBTI,
  });

  factory SplashModelItem.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      // 처리할 작업 추가
      throw Exception("Received null JSON data!!");
    }
    return _$SplashModelItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SplashModelItemToJson(this);
}

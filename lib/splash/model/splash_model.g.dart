// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SplashModel _$SplashModelFromJson(Map<String, dynamic> json) => SplashModel(
      splash: SplashModelItem.fromJson(json['splash'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$SplashModelToJson(SplashModel instance) =>
    <String, dynamic>{
      'splash': instance.splash,
    };

SplashModelItem _$SplashModelItemFromJson(Map<String, dynamic> json) =>
    SplashModelItem(
      installType: json['installType'] as String,
      deviceType: json['deviceType'] as String,
      version: json['version'] as String,
      storeUrl: json['storeUrl'] as String,
      forcedUpdate: json['forcedUpdate'] as bool,
      hasMBTI: json['hasMBTI'] as bool,
    );

Map<String, dynamic> _$SplashModelItemToJson(SplashModelItem instance) =>
    <String, dynamic>{
      'installType': instance.installType,
      'deviceType': instance.deviceType,
      'version': instance.version,
      'storeUrl': instance.storeUrl,
      'forcedUpdate': instance.forcedUpdate,
      'hasMBTI': instance.hasMBTI,
    };

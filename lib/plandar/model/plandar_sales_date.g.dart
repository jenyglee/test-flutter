// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plandar_sales_date.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlandarSalesDate _$PlandarSalesDateFromJson(Map<String, dynamic> json) =>
    PlandarSalesDate(
      dailyInfos: (json['dailyInfos'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      targetSaved: json['targetSaved'] as bool,
      isMonthTargetSalesHits: json['isMonthTargetSalesHits'] as bool,
      dailyInfoList: (json['dailyInfoList'] as List<dynamic>)
          .map((e) => DailyInfoList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PlandarSalesDateToJson(PlandarSalesDate instance) =>
    <String, dynamic>{
      'targetSaved': instance.targetSaved,
      'isMonthTargetSalesHits': instance.isMonthTargetSalesHits,
      'dailyInfos': instance.dailyInfos,
      'dailyInfoList': instance.dailyInfoList,
    };

DailyInfoList _$DailyInfoListFromJson(Map<String, dynamic> json) =>
    DailyInfoList(
      localDate: json['localDate'] as String,
      dailySalesRecordType: json['dailySalesRecordType'] as String,
    );

Map<String, dynamic> _$DailyInfoListToJson(DailyInfoList instance) =>
    <String, dynamic>{
      'localDate': instance.localDate,
      'dailySalesRecordType': instance.dailySalesRecordType,
    };

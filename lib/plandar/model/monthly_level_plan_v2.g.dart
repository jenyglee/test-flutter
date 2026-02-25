// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_level_plan_v2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthlyLevelPlanV2 _$MonthlyLevelPlanV2FromJson(Map<String, dynamic> json) =>
    MonthlyLevelPlanV2(
      averageSalesLast3Months: (json['averageSalesLast3Months'] as num).toInt(),
      monthlyTargetSales: (json['monthlyTargetSales'] as num).toInt(),
      dailyTargetSales: (json['dailyTargetSales'] as num).toInt(),
    );

Map<String, dynamic> _$MonthlyLevelPlanV2ToJson(MonthlyLevelPlanV2 instance) =>
    <String, dynamic>{
      'averageSalesLast3Months': instance.averageSalesLast3Months,
      'monthlyTargetSales': instance.monthlyTargetSales,
      'dailyTargetSales': instance.dailyTargetSales,
    };

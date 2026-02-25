import 'package:json_annotation/json_annotation.dart';

part 'monthly_level_plan_v2.g.dart';

@JsonSerializable()
class MonthlyLevelPlanV2 {
  final int averageSalesLast3Months;
  final int monthlyTargetSales;
  final int dailyTargetSales;

  MonthlyLevelPlanV2({
    required this.averageSalesLast3Months,
    required this.monthlyTargetSales,
    required this.dailyTargetSales,
  });

  factory MonthlyLevelPlanV2.fromJson(Map<String, dynamic> json) =>
      _$MonthlyLevelPlanV2FromJson(json);
  Map<String, dynamic> toJson() => _$MonthlyLevelPlanV2ToJson(this);
}

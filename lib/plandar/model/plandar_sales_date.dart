import 'package:json_annotation/json_annotation.dart';

part 'plandar_sales_date.g.dart';

@JsonSerializable()
class PlandarSalesDate {
  final bool targetSaved;
  final bool isMonthTargetSalesHits;
  final List<String> dailyInfos;
  final List<DailyInfoList> dailyInfoList;

  PlandarSalesDate({
    required this.dailyInfos,
    required this.targetSaved,
    required this.isMonthTargetSalesHits,
    required this.dailyInfoList,
  });

  factory PlandarSalesDate.fromJson(Map<String, dynamic> json) => _$PlandarSalesDateFromJson(json);

  Map<String, dynamic> toJson() => _$PlandarSalesDateToJson(this);
}

@JsonSerializable()
class DailyInfoList {
  final String localDate;
  final String dailySalesRecordType;

  DailyInfoList({
    required this.localDate,
    required this.dailySalesRecordType,
  });

  factory DailyInfoList.fromJson(Map<String, dynamic> json) => _$DailyInfoListFromJson(json);
}

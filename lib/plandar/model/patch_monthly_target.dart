/// 월간 목표 매출 설정 요청 파라미터
class PatchMonthlyTargetParams {
  final String targetSalesLevel;
  final String date;

  PatchMonthlyTargetParams({
    required this.targetSalesLevel,
    required this.date,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchMonthlyTargetParams &&
          runtimeType == other.runtimeType &&
          targetSalesLevel == other.targetSalesLevel &&
          date == other.date;

  @override
  int get hashCode => targetSalesLevel.hashCode ^ date.hashCode;
}

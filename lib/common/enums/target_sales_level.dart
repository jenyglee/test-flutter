// lib/common/enums/target_sales_level.dart

/// 월간 목표 매출 레벨을 나타내는 enum
enum TargetSalesLevel { ONE, TWO, THREE, FOUR }

/// int → TargetSalesLevel 변환 및 문자열 변환 확장
extension TargetSalesLevelExt on int {
  /// 1,2,3,4 → ONE, TWO, THREE, FOUR
  TargetSalesLevel get toSalesLevel {
    switch (this) {
      case 1:
        return TargetSalesLevel.ONE;
      case 2:
        return TargetSalesLevel.TWO;
      case 3:
        return TargetSalesLevel.THREE;
      case 4:
        return TargetSalesLevel.FOUR;
      default:
        throw ArgumentError('Invalid sales level: $this');
    }
  }

  /// enum 이름("ONE")을 String으로
  String get toSalesLevelString => toSalesLevel.name;
}

/// 필요하다면 enum → int 변환도 추가 가능
extension TargetSalesLevelValueExt on TargetSalesLevel {
  /// ONE → 1, TWO → 2, ...
  int get value {
    switch (this) {
      case TargetSalesLevel.ONE:
        return 1;
      case TargetSalesLevel.TWO:
        return 2;
      case TargetSalesLevel.THREE:
        return 3;
      case TargetSalesLevel.FOUR:
        return 4;
    }
  }
}

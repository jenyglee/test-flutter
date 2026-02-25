import 'dart:math';

class PlandarMath {
  /// 퍼센테이지 문자열을 소수로 변환합니다.
  /// 예:
  /// - "18.62" -> 0.186
  /// - "50" -> 0.5
  /// - "21.55" -> 0.215
  /// - "100" -> 1.0
  double convertPercentage(String? percentageStr) {
    // null 또는 빈 문자열 처리
    if (percentageStr == null || percentageStr.isEmpty) {
      return 0.0;
    }

    // 퍼센트 기호 제거
    String cleanedStr = percentageStr.replaceAll('%', '');

    // 문자열을 double로 파싱, 실패 시 0.0
    double percentage = double.tryParse(cleanedStr) ?? 0.0;

    // 100으로 나누어 소수점 두 자리 이동
    double divided = percentage / 100.0;

    // 소수점 셋째 자리 절삭 (두 자리까지 표시)
    double truncated = (divided * 1000).truncateToDouble() / 1000.0;

    return truncated;
  }

  double floorTo2ndDecimal(double value) {
    if (value.isNaN || value.isInfinite) {
      // 원하는 기본값을 반환(예: 0, 혹은 null)
      return 0;
    }
    return (value * 100).floor() / 100;
  }
}

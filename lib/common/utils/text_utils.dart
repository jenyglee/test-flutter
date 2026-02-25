import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class TextUtils {
  static String removeCommas(String text) {
    return text.replaceAll(',', '');
  }

  static String extractTextFromHtml(String htmlString) {
    final document = html_parser.parse(htmlString);
    final paragraphs = document.getElementsByTagName('p');

    // Extract text from each <p> tag and separate with double line breaks
    return paragraphs.map((p) => p.text.trim()).join('\n\n');
  }

  //이메일 형식 채크
  static bool isEmail(String input) {
    // 기본적인 이메일 형식 검증을 위한 정규 표현식
    final RegExp emailRegExp =
        RegExp(r"^[\w.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z\d-]+(?:\.[a-zA-Z\d-]+)*\.[a-zA-Z]{2,6}$");

    if (!emailRegExp.hasMatch(input)) {
      return false;
    }

    // 도메인 부분의 연속적인 반복 방지 및 TLD 길이 확인
    final String domain = input.split('@').last;
    final List<String> domainParts = domain.split('.');
    if (domainParts.length < 2) {
      return false; // 적어도 두 부분이 있어야 함 (예: example.com)
    }

    // 최상위 도메인(TLD) 확인
    final String tld = domainParts.last;
    if (tld.length < 2 || tld.length > 6) {
      return false; // TLD 길이는 2에서 6 사이여야 함
    }

    // 도메인 부분의 반복된 문자열 확인
    for (int i = 0; i < domainParts.length - 1; i++) {
      if (domainParts[i] == domainParts[i + 1]) {
        return false;
      }
    }

    // 연속된 TLD 방지 로직 추가
    for (int i = 0; i < tld.length - 1; i++) {
      if (tld[i] == tld[i + 1]) {
        return false;
      }
    }

    return true;
  }

  // 이메일 형식 채크후 validation에 알려주기
  // 테스트 진행후 적용 예정 3.21
  static String? validateEmail(String? value) {
    const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
    final regex = RegExp(pattern);

    return value!.isNotEmpty && !regex.hasMatch(value) ? 'Enter a valid email address' : null;
  }

  //날짜 형변환
  static String convertDate(String dateString) {
    String formattedDate = '';

    if (dateString.length == 6) {
      int year = int.parse(dateString.substring(0, 2));
      int month = int.parse(dateString.substring(2, 4));
      int day = int.parse(dateString.substring(4, 6));

      // 두 자리 연도를 네 자리 연도로 변환
      if (year >= 0 && year <= 40) {
        year += 2000;
      } else {
        year += 1900;
      }

      formattedDate = DateFormat('yyyy-MM-dd').format(DateTime(year, month, day));
    }

    return formattedDate;
  }

  static TextEditingValue formatThousandSeparators(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = removeCommas(newValue.text); // 새로 입력된 텍스트에서 쉼표를 제거합니다.
    if (newText.isEmpty) return newValue.copyWith(text: '');

    // int.parse를 사용하여 숫자로 변환합니다. 입력이 유효하지 않은 경우 예외가 발생할 수 있으니 try-catch를 사용할 수 있습니다.
    int? value = int.tryParse(newText);
    if (value == null) {
      return oldValue; // 변환할 수 없는 경우 이전 값 반환
    }

    // 숫자를 천 단위 구분자 포맷으로 변환합니다.
    final formatter = NumberFormat('#,###');
    String formattedValue = formatter.format(value);

    return TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: formattedValue.length),
    );
  }

  static bool phoneNumberCheck(String number) {
    RegExp regex = RegExp(r'^01(?:0|1|[6-9])[.-]?(?:\d{3}|\d{4})[.-]?\d{4}$');
    // 먼저 정규식으로 형식 검증
    if (!regex.hasMatch(number)) {
      return false;
    }
    // 숫자만 추출하여 길이가 11개인지 확인
    String digitsOnly = number.replaceAll(RegExp(r'\D'), '');
    return digitsOnly.length == 11;
  }

  // 숫자값이 하나라도 있는지 없는지를 확인
  static bool hasNumber(String input) {
    RegExp regex = RegExp(r'\d');
    return regex.hasMatch(input);
  }

  // html 코드를 제거하고 내용만 가져오기
  static String removeHtmlTags(String htmlString) {
    final RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
    String result = htmlString.replaceAll(exp, '');
    result = result.replaceAll('&nbsp;', ' ');
    return result;
  }

  /// 댓글 시간 표현 방식
  static String commentTime(String time) {
    DateTime now = DateTime.now();
    DateTime commentTime = DateTime.parse(time);
    Duration diff = now.difference(commentTime);

    if (diff.inSeconds < 60) {
      // a. 초: 1초~59초
      return '${diff.inSeconds}초 전';
    } else if (diff.inMinutes < 60) {
      // b. 분: 1분~59분
      return '${diff.inMinutes}분 전';
    } else if (diff.inHours < 24) {
      // c. 시간: 1시간~23시간
      return '${diff.inHours}시간 전';
    } else if (diff.inDays < 7) {
      // d. 일: 1일~6일
      return '${diff.inDays}일 전';
    } else if (diff.inDays < 42) {
      // 6주 * 7일 = 42일
      // e. 주: 1주~6주 (1주 전, 2주 전, ..., 6주 전)
      int weeks = (diff.inDays / 7).floor();
      return '$weeks주 전';
    } else {
      // f. 개월 및 년
      int months = _calculateMonthsDifference(commentTime, now);
      if (months < 12) {
        return '$months개월 전';
      } else {
        int years = (now.year - commentTime.year);
        // 만약 현재 월이 댓글 작성 월보다 작다면, 한 해를 뺍니다.
        if (now.month < commentTime.month) {
          years -= 1;
        }
        return '$years년 전';
      }
    }
  }

  String signedNumberFormat(int number) {
    final format = NumberFormat('#,###');
    if (number > 0) {
      return '+${format.format(number)}';
    } else if (number < 0) {
      return '-${format.format(number.abs())}';
    } else {
      return '0';
    }
  }

  TextStyle getAmountTextStyle(int amount) {
    Color color;
    if (amount < 0) {
      color = indigoa200;
    } else if (amount > 0) {
      color = red400;
    } else {
      color = white;
    }
    return PlandarTextStyles.getTextStyle(PlandarTextStyle.body12, color);
  }

  /// 두 날짜 사이의 개월 수를 계산하는 도우미 함수
  static int _calculateMonthsDifference(DateTime from, DateTime to) {
    int yearsDifference = to.year - from.year;
    int monthsDifference = to.month - from.month;
    int totalMonths = yearsDifference * 12 + monthsDifference;

    // 현재 날짜가 댓글 작성일보다 이전인 경우, 한 달을 뺍니다.
    if (to.day < from.day) {
      totalMonths -= 1;
    }

    return totalMonths;
  }

  static String cleanInputText(String text) {
    // 양쪽 공백 제거
    String trimmedText = text.trim();

    // 줄 단위로 분리하고, 빈 줄 제거
    List<String> lines = trimmedText.split('\n');
    List<String> nonEmptyLines = lines.where((line) => line.trim().isNotEmpty).toList();

    // 다시 하나의 문자열로 합침
    return nonEmptyLines.join('\n');
  }

  String removeLeadingZero(String s) {
    return s.replaceFirst(RegExp(r'^0+'), '');
  }

  String formatCurrency(int amount) {
    final formatter = NumberFormat('#,###');
    return formatter.format(amount);
  }
}

class ThousandFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextUtils.formatThousandSeparators(oldValue, newValue);
  }
}

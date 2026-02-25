import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:plandar/common/components/popup/popup_toast.dart';

class TextTransformer {
  // 특정 조건에 따라 텍스트를 변경하는 메서드들

  // Helper method to truncate nickname
  static String truncateNickname(String nickname) {
    if (nickname.length > 4) {
      return nickname.substring(0, 4) + '..';
    } else {
      return nickname;
    }
  }

  static String getRankAmountSuffix(int categoryId) {
    switch (categoryId) {
      case 1:
        return "%";
      case 2:
        return "명";
      case 3:
        return "일";
      default:
        return "";
    }
  }

  static String getTitleForInfoType(String infoType) {
    switch (infoType) {
      case 'WELFARE_PARTNER':
        return '복지 제휴 업체';
      case 'ESSENTIAL':
        return '살롱 필수 품목';
      case 'DIVERSE_BUSINESS':
        return '다양한 업체 정보';
      case 'TRAINING_BUSINESS':
        return '아카데미 협약 업체 정보';
      default:
        return '알 수 없는 타입';
    }
  }

  static void onCopy(BuildContext context, String value) {
    // 복사 기능 완료 후
    Clipboard.setData(ClipboardData(text: value));
    if (Platform.isIOS) {
      showToast(context, "복사되었습니다.", PopupToastType.normal, 200);
    }
  }

  /// HTTP 헤더에서 Authorization: Bearer <token> 을 꺼내
  /// 토큰 문자열만 리턴합니다. 없거나 형식이 맞지 않으면 null.
  static String? extractBearerToken(Headers headers) {
    final raw = headers.value('authorization');
    if (raw == null) return null;
    const prefix = 'Bearer ';
    if (raw.startsWith(prefix)) {
      return raw.substring(prefix.length);
    }
    return raw;
  }

  // /// HttpResponse 사용 시
  // String? extractBearerFromResponse<T>(HttpResponse<T> httpResponse) {
  //   return extractBearerToken(httpResponse.response.headers);
  // }
}

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';

import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PopupLogout extends ConsumerWidget {
  const PopupLogout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // WebView 쿠키 삭제 함수
    Future<void> clearWebViewCookies() async {
      try {
        final cookieManager = CookieManager.instance();
        final zimusaUrl = WebUri('https://huuimcm73.godomall.com');

        // 지무사 도메인의 모든 쿠키 삭제
        await cookieManager.deleteCookies(
          url: zimusaUrl,
          domain: '.huuimcm73.godomall.com',
        );
        loggerNoStack.i("지무사 쇼핑몰 WebView 쿠키 삭제 완료");
      } catch (e) {
        loggerNoStack.e("WebView 쿠키 삭제 실패: $e");
      }
    }

    void onLogout() async {
      try {
        final response = await ref.read(memberRepositoryProvider).logout();
        if (response.code == "S200") {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.remove(LOGIN_COMPLETE_KEY);
          prefs.remove(AUTO_LOGIN_KEY);
          storage.deleteAll();

          // WebView 쿠키 삭제 (지무사 쇼핑몰 세션 동기화)
          await clearWebViewCookies();

          context.goNamed(loginRouteName);
        } else {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.remove(LOGIN_COMPLETE_KEY);
          prefs.remove(AUTO_LOGIN_KEY);
          storage.deleteAll();

          // WebView 쿠키 삭제 (지무사 쇼핑몰 세션 동기화)
          await clearWebViewCookies();

          context.goNamed(loginRouteName);
          return;
        }
      } catch (e) {
        loggerNoStack.e("로그아웃 에러: $e");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove(LOGIN_COMPLETE_KEY);
        prefs.remove(AUTO_LOGIN_KEY);
        storage.deleteAll();

        // WebView 쿠키 삭제 (지무사 쇼핑몰 세션 동기화)
        await clearWebViewCookies();

        context.goNamed(loginRouteName);
        return;
      }
    }

    return PopupBasic(
      content: "로그아웃 하시겠습니까?",
      buttonTextFirst: "예",
      onPressFirst: () {
        onLogout();
      },
      buttonTextSecond: "아니오",
      onPressSecond: () async {
        context.pop();
      },
    );
  }
}

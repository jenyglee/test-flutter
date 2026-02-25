import 'dart:ffi';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/config/baseurl.dart';
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';

class DataUtils {
  static String pathToUrl(String value) {
    return 'http://${BaseUrlConstants.baseUrl}$value';
  }

  static List<String> listPathsToUrls(List paths) {
    print("images!!!");
    print(paths);
    return paths.map((e) => pathToUrl(e)).toList();
  }

  // SharedPreferences에 URL 저장
  static void saveLastVisitedUrl(String url) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print("마지막 저장되는 url이 뭔데용" + url);
    prefs.setString('lastVisitedUrl', url);
  }

// SharedPreferences에서 URL 검색
  static getLastVisitedUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('lastVisitedUrl') ?? 'https://zimusa.cafe24.com/skin-mobile1';
  }

  static saveAutoLoginToggle(bool isAutoEnabled) async {
    print("saveAutoLoginToggle은 어떻게 되나 ${isAutoEnabled}");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setBool('isAutoEnabled', isAutoEnabled);
  }

  static getAutoLoginToggle() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isAutoEnabled') ?? false;
  }

  static Future<bool> getShowChangeStore() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('showChangeStore') ?? false;
  }

  // **New Function: Save Theme Mode**
  static Future<void> saveThemeMode(ThemeMode mode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String modeString;
    loggerNoStack.w("테마값이 뭐냐" + mode.toString());
    switch (mode) {
      case ThemeMode.dark:
        modeString = 'dark';
        break;
      case ThemeMode.light:
        modeString = 'light';
        break;
      default:
        modeString = 'dark';
    }
    await prefs.setString('theme_mode', modeString);
  }

  // **Optional: Get Theme Mode**
  static Future<String> getThemeMode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? modeString = prefs.getString('theme_mode');
    switch (modeString) {
      case 'dark':
        return 'dark';
      case 'light':
        return 'light';
      default:
        return 'dark';
    }
  }
}

Future<String> getMobileId() async {
  String id = '';
  try {
    if (Platform.isAndroid) {
      // Firebase Installation ID(FID)를 사용합니다.
      id = await FirebaseInstallations.instance.getId();
      loggerNoStack.d("안드로이드 FID: $id");
    } else if (Platform.isIOS) {
      final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
      final iosData = await deviceInfoPlugin.iosInfo;
      id = iosData.identifierForVendor ?? '';
      loggerNoStack.d("iOS identifierForVendor: $id");
    }
  } on PlatformException catch (e) {
    print('Failed to get device info: ${e.message}');
    id = '';
  }
  return id;
}

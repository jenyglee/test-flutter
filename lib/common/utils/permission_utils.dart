import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  static void permissionCheck() async {
    WidgetsFlutterBinding.ensureInitialized();
    // 알람 퍼미션을 요청합니다.
    // 알림 퍼미션의 현재 상태를 확인합니다.
    var notificationStatus = await Permission.notification.status;

    // 카메라 퍼미션의 현재 상태를 확인합니다.
    var cameraStatus = await Permission.camera.status;

    // 알림 퍼미션이나 카메라 퍼미션이 허용되지 않은 경우에만 권한을 요청합니다.
    if (notificationStatus != PermissionStatus.granted ||
        cameraStatus != PermissionStatus.granted) {
      // 알림 및 카메라 퍼미션을 요청합니다.
      Map<Permission, PermissionStatus> statuses = await [
        Permission.notification,
        Permission.camera,
      ].request();

      // 요청 결과를 확인합니다.
      print("Notification Permission Status: ${statuses[Permission.notification]}");
      print("Camera Permission Status: ${statuses[Permission.camera]}");
    } else {
      // 알림 및 카메라 퍼미션이 이미 허용된 상태입니다.
      // 이 경우에는 추가적인 작업을 수행할 수 있습니다.
      print('이미 권한이 허용된 상태입니다');
    }
  }

  static Future<bool> permissionNotificationCheck() async {
    WidgetsFlutterBinding.ensureInitialized();
    // 알람 퍼미션을 요청합니다.
    // 알림 퍼미션의 현재 상태를 확인합니다.
    var notificationStatus = await Permission.notification.status;
    print("Notification Permission Status: $notificationStatus");
    // 이부분인 iOS인 경우만 해당하는듯?
    if (notificationStatus.isDenied || notificationStatus.isPermanentlyDenied) {
      return false;
    } else if (notificationStatus.isGranted) {
      return true;
    }
    return true;

    // 알림 퍼미션이나 카메라 퍼미션이 허용되지 않은 경우에만 권한을 요청합니다.
    // if (notificationStatus != PermissionStatus.granted) {
    //   // 알림 및 카메라 퍼미션을 요청합니다.
    //   Map<Permission, PermissionStatus> statuses = await [
    //     Permission.notification,
    //   ].request();
    //
    //   // 요청 결과를 확인합니다.
    //   print("Notification Permission Status: ${statuses[Permission.notification]}");
    //   print("알림허용 상태 : ${statuses[Permission.notification] == PermissionStatus.granted}");
    // }
  }

  static Future<bool> permissionCameraCheck() async {
    WidgetsFlutterBinding.ensureInitialized();
    // 알람 퍼미션을 요청합니다.
    // 알림 퍼미션의 현재 상태를 확인합니다.
    var cameraStatus = await Permission.camera.status;
    print("Notification Permission Status: $cameraStatus");
    // 이부분인 iOS인 경우만 해당하는듯?
    if (cameraStatus.isDenied || cameraStatus.isPermanentlyDenied) {
      return false;
    } else if (cameraStatus.isGranted) {
      return true;
    }
    return true;

    // 알림 퍼미션이나 카메라 퍼미션이 허용되지 않은 경우에만 권한을 요청합니다.
    // if (notificationStatus != PermissionStatus.granted) {
    //   // 알림 및 카메라 퍼미션을 요청합니다.
    //   Map<Permission, PermissionStatus> statuses = await [
    //     Permission.notification,
    //   ].request();
    //
    //   // 요청 결과를 확인합니다.
    //   print("Notification Permission Status: ${statuses[Permission.notification]}");
    //   print("알림허용 상태 : ${statuses[Permission.notification] == PermissionStatus.granted}");
    // }
  }

  static void permissionRequestNotification() async {
    WidgetsFlutterBinding.ensureInitialized();
    // 알람 퍼미션을 요청합니다.
    // 알림 퍼미션의 현재 상태를 확인합니다.
    var notificationStatus = await Permission.notification.status;
    // 알림 퍼미션이나 카메라 퍼미션이 허용되지 않은 경우에만 권한을 요청합니다.

    if (notificationStatus != PermissionStatus.granted) {
      // 알림 및 카메라 퍼미션을 요청합니다.
      Map<Permission, PermissionStatus> statuses = await [
        Permission.notification,
      ].request();

      // 요청 결과를 확인합니다.
      print("Notification Permission Status: ${statuses[Permission.notification]}");
      print("알림허용 상태 : ${statuses[Permission.notification] == PermissionStatus.granted}");
    }
  }
}

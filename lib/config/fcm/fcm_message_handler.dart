import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/router.dart';
// ...필요한 import 추가

final initialMessageProvider = StateProvider<RemoteMessage?>((ref) => null);

class MessageHandler {
  static void handleInitialMessage({
    required BuildContext context,
    required WidgetRef ref,
  }) {
    final msg = ref.read(initialMessageProvider);

    if (msg == null) return; // null 방어

    final data = msg.data;
    final type = data['TYPE']?.toString() ?? '';
    final categoryName = data['categoryName']?.toString() ?? '';
    final noticeId = data['noticeId']?.toString() ?? '';
    final parentReplyId = data['parentReplyId']?.toString();
    final childReplyId = data['childReplyId']?.toString();
    final marketingOrderId = data['marketingOrderId']?.toString();

    // type이 비어있으면 early return
    if (type.isEmpty) {
      ref.read(initialMessageProvider.notifier).state = null;
      return;
    }

    switch (type) {
      case "POST":
      case "MANUAL":
        context.pushNamed(
          homeDetailRouteName,
          pathParameters: {
            "id": noticeId,
            "categoryName": categoryName,
          },
          extra: {
            "type": type,
          },
        );
        break;

      case "REPLY":
        context.pushNamed(
          homeDetailRouteName,
          pathParameters: {
            "id": noticeId,
            "categoryName": categoryName,
          },
          extra: {
            "noticeId": noticeId,
            "parentReplyId": parentReplyId,
            "childReplyId": childReplyId,
          },
        );
        break;

      case "MARKETING_ORDER_REPLY":
        context.pushNamed(
          marketingOrderDetail,
          pathParameters: {
            "id": marketingOrderId!,
          },
        );
        break;
      default:
        // 아무 동작 없이 종료 (예외처리 추가 가능)
        break;
    }

    // 마지막에 provider 값 초기화!
    ref.read(initialMessageProvider.notifier).state = null;
  }
}

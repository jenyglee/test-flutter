import 'package:flutter/material.dart';

// 사용법
// DialogManager.show(context, DialogType.authenticationFailure);

enum DialogType {
  authenticationFailure,
  // 다른 다이얼로그 유형을 추가할 수 있습니다.
}

class DialogManager {
  static void show(BuildContext context, DialogType type) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _buildDialog(context, type);
      },
    );
  }

  static Widget _buildDialog(BuildContext context, DialogType type) {
    switch (type) {
      case DialogType.authenticationFailure:
        return AlertDialog(
          title: Text("인증 실패"),
          content: Text("인증 요청 제한 횟수를 초과하였습니다. 본사로 문의 부탁드립니다."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("확인"),
            ),
          ],
        );
      // 다른 다이얼로그 유형을 여기에 추가할 수 있습니다.
      default:
        throw Exception('Undefined dialog type');
    }
  }
}

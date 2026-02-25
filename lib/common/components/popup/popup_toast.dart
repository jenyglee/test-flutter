import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/logging/logger.dart';

import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/keyboard_observer.dart';

enum PopupToastType { normal, warning }

class PopupToast extends StatefulWidget {
  final PopupToastType type;
  final String message;

  const PopupToast({
    super.key,
    required this.type,
    required this.message,
  });

  @override
  _PopupToastState createState() => _PopupToastState();
}

class _PopupToastState extends State<PopupToast> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      // 애니메이션을 위한 리소스를 사용
      vsync: this,
      // 애니메이션의 지속 시간을 설정
      duration: Duration(milliseconds: 500),
    );

    // 투명도를 조절 -> Tween(시작값과 종료값을 설정)
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // 애니메이션 시작
    _animationController.forward();

    // 2초 후에 애니메이션을 반대로 실행하여 사라지도록 설정
    Future.delayed(
      Duration(seconds: 2),
      () {
        // mounted 체크: 위젯이 아직 트리에 있는지 확인
        if (mounted) {
          _animationController.reverse();
        }
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Material(
          borderRadius: BorderRadius.circular(5),
          color: grey900,
          // color: Colors.red,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
            child: Text(
              widget.message,
              textAlign: TextAlign.center,
              style: PlandarTextStyles.getTextStyle(
                  PlandarTextStyle.body5, widget.type == PopupToastType.warning ? pink300 : white),
            ),
          ),
        ),
      ),
    );
  }
}

// void showToast(BuildContext context, String message, PopupToastType type, [double? bottom]) {
//   final overlay = Overlay.of(context);
//   final overlayEntry = OverlayEntry(
//     builder: (context) => KeyboardAwareToastOverlay(
//       message: message,
//       type: type,
//     ),
//   );
//   overlay.insert(overlayEntry);
//
//   // 2초 후에 토스트 제거
//   Future.delayed(Duration(seconds: 2), () {
//     overlayEntry.remove();
//   });
// }

// 토스트를 화면에 오버레이로 표시하는 헬퍼 함수
void showToast(
  BuildContext context,
  String message,
  PopupToastType type, [
  double? bottomOffset,
]) {
  final overlay = Overlay.of(context)!;
  final overlayEntry = OverlayEntry(
    builder: (_) => KeyboardAwareToastOverlay(
      message: message,
      type: type,
    ),
  );
  overlay.insert(overlayEntry);

  // 2초 후 오버레이 제거
  Future.delayed(const Duration(seconds: 2), () {
    overlayEntry.remove();
  });
}

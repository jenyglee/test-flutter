import 'package:flutter/material.dart';
import 'package:plandar/common/logging/logger.dart';

import '../components/popup/popup_toast.dart';

class KeyboardAwareToastOverlay extends StatefulWidget {
  final String message;
  final PopupToastType type;

  const KeyboardAwareToastOverlay({
    Key? key,
    required this.message,
    required this.type,
  }) : super(key: key);

  @override
  _KeyboardAwareToastOverlayState createState() => _KeyboardAwareToastOverlayState();
}

class _KeyboardAwareToastOverlayState extends State<KeyboardAwareToastOverlay>
    with WidgetsBindingObserver {
  double _keyboardHeight = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // 초기 키보드 높이 세팅
    _keyboardHeight = WidgetsBinding.instance.window.viewInsets.bottom;
  }

  @override
  void didChangeMetrics() {
    // 키보드 높이가 변경될 때마다 호출됨
    final newHeight = WidgetsBinding.instance.window.viewInsets.bottom;
    if (newHeight != _keyboardHeight) {
      setState(() {
        _keyboardHeight = newHeight;
      });
      debugPrint("Keyboard height updated: $_keyboardHeight");
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 키보드가 열려 있다면 키보드 높이 + 20, 닫혀 있으면 기본값 100 사용
    loggerNoStack.i("Keyboard height: $_keyboardHeight");
    final double toastBottom = _keyboardHeight > 0 ? _keyboardHeight - 550 : 80;
    return Positioned(
      bottom: toastBottom,
      width: MediaQuery.of(context).size.width,
      child: Center(
        child: PopupToast(message: widget.message, type: widget.type),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:plandar/common/components/info/text_not_found.dart';

class TextNotAccess extends StatelessWidget {
  final Duration delay;
  final String message;
  final Widget placeholder;

  const TextNotAccess({
    Key? key,
    this.delay = const Duration(milliseconds: 500),
    this.message = "",
    this.placeholder = const SizedBox.shrink(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(delay),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return TextNotFound(value: message);
        } else {
          return placeholder;
        }
      },
    );
  }
}

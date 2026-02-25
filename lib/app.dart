import 'package:flutter/material.dart';
import 'package:localization/localization.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Semantics(
          child: Text(
            'TEST'.i18n(),
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontWeight: FontWeight.w600,
            ),
          ),
          label: 'TEST'.i18n(),
        ),
      ),
      body: Container(),
    );
  }
}

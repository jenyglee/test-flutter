import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';

class DefaultLayout extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget child;
  final Widget? bottomNavigationBar;

  const DefaultLayout({
    super.key,
    this.appBar,
    required this.child,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: appBar,
      body: child,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';

class LoadingRotate extends StatelessWidget {
  const LoadingRotate({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(blue100),
      ),
    );
  }
}

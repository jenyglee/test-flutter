import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_area.dart';
import 'package:plandar/common/components/button/button_switch.dart';
import 'package:plandar/common/components/info/divide_title.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:shared_preferences/shared_preferences.dart';

final switchProvider = StateProvider<bool>((ref) => false);

class MoreSecurityScreen extends ConsumerWidget {
  const MoreSecurityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "암호 및 보안",
        onBack: () async {
          context.pop();
        },
      ),
      body: Column(
        children: [
          Gap(5.0),
          DivideTitle(content: "암호"),
          ButtonArea(
            title: "비밀번호 변경",
            onPress: () {
              context.pushNamed(moreSecurityPasswordRouteName);
            },
            showArrow: true,
          ),
        ],
      ),
    );
  }
}

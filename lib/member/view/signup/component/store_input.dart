import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/member/view/signup/component/singup_popup_address.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/member/view/signup/signup_second_info.dart';
import 'package:plandar/member/view/signup/signup_terms_info_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StoreInput extends StatefulWidget {
  final WidgetRef ref;
  const StoreInput({
    super.key,
    required this.ref,
  });

  @override
  State<StoreInput> createState() => _StoreInputState();
}

class _StoreInputState extends State<StoreInput> {
  @override
  Widget build(BuildContext context) {
    final storeName = widget.ref.watch(storeNameProvider);

    Future<void> navigateToSignupPopupAddress(BuildContext context) async {
      final result = await Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => SignupPopupAddress(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return child; // No animation
          },
        ),
      );

      if (result != null) {
        widget.ref.read(storeIdProvider.notifier).state = result['storeId'];
        widget.ref.read(storeNameProvider.notifier).state = result['name'];
        loggerNoStack.i(result['storeId']);
        loggerNoStack.i(result['name']);
      }
    }

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return GestureDetector(
          onTap: () async {
            navigateToSignupPopupAddress(context);
          },
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1.0, color: grey600),
                    ),
                  ),
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    storeName != null ? storeName : "운영중인 지점을 등록해주세요.",
                    style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body2, storeName == null ? grey600 : white),
                  ),
                ),
                // child: Input(
                //   hintText: "운영중인 지점을 등록해주세요.",
                //   value: storeName ?? '',
                //   onChange: (String value) {
                //     navigateToSignupPopupAddress(context);
                //     // ref.read(storeIdProvider.notifier).state = int.parse(value);
                //     // print("storeId ${storeId}");
                //   },
                // ),
              ),
              Semantics(
                label: "돋보기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_active.svg"),
              ),
            ],
          ),
        );
      },
    );
  }
}

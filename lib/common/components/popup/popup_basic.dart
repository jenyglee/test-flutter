import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PopupBasic extends StatelessWidget {
  final String? title;
  final SvgPicture? icon;
  final String? content;
  final Widget? widgetContent;
  final String buttonTextFirst;
  final String? buttonTextSecond;
  final void Function() onPressFirst;
  final void Function()? onPressSecond;

  const PopupBasic({
    super.key,
    this.title,
    this.icon,
    this.content,
    this.widgetContent,
    required this.buttonTextFirst,
    this.buttonTextSecond,
    required this.onPressFirst,
    this.onPressSecond,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dialogTheme: DialogThemeData(backgroundColor: backColor2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 33.0),
        child: AlertDialog(
          icon: icon,
          title: title != null ? Container(alignment: Alignment.center, child: Text(title!)) : null,
          content: content != null
              ? Text(
                  content!,
                  textAlign: TextAlign.center,
                )
              : widgetContent,
          titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1),
          contentTextStyle: PlandarTextStyles.getTextStyle(
              PlandarTextStyle.body1, title != null ? grey300 : white),
          titlePadding: EdgeInsets.only(
            top: icon == null ? 23.0 : 0.0,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 15.0),
          actionsPadding: EdgeInsets.all(0),
          insetPadding: EdgeInsets.symmetric(horizontal: 0.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          actions: [
            Column(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 1,
                  color: grey600,
                ),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        // 첫번째 버튼 기능
                        onTap: onPressFirst,
                        child: Container(
                          color: Colors.transparent,
                          height: 50.0,
                          alignment: Alignment.center,
                          child: Text(
                            buttonTextFirst,
                            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, blue100),
                          ),
                        ),
                      ),
                    ),
                    if (buttonTextSecond != null) ...[
                      Container(
                        width: 1,
                        height: 50.0,
                        color: grey600,
                      ),
                      Expanded(
                        child: GestureDetector(
                          // 두번째 버튼 기능
                          onTap: onPressSecond,
                          child: Container(
                            color: Colors.transparent,
                            height: 50.0,
                            alignment: Alignment.center,
                            child: Text(
                              buttonTextSecond!,
                              style:
                                  PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, blue100),
                            ),
                          ),
                        ),
                      )
                    ]
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

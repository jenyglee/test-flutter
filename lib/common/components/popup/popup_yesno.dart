import 'package:flutter/material.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/style/text_style.dart';

class PopupYesNo extends StatelessWidget {
  final String? title;
  final String? content;
  final Widget? widgetContent;
  final List<Widget> actions;

  const PopupYesNo({
    super.key,
    this.title,
    this.content,
    this.widgetContent,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dialogTheme: DialogThemeData(backgroundColor: backColor2),
      ),
      child: AlertDialog(
        // Remove default padding around the title
        titlePadding: EdgeInsets.only(top: 23.0, left: 24.0, right: 24.0),
        // Remove default padding around the content
        contentPadding: content != null
            ? const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0)
            : const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
        // Remove default padding around the actions
        actionsPadding: EdgeInsets.zero,
        title: title != null
            ? Container(
                alignment: Alignment.center,
                child: Text(title!),
                padding: EdgeInsets.zero, // Remove padding if no icon
              )
            : null,
        content: content != null
            ? Text(
                content!,
                textAlign: TextAlign.center,
              )
            : widgetContent,
        titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head1),
        contentTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1, grey300),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        // Use a custom layout for actions
        actions: [
          // Top horizontal divider with no horizontal padding
          Divider(
            color: grey600,
            height: 0.5,
            thickness: 0.5,
          ),
          // Buttons with a vertical divider between them
          IntrinsicHeight(
            child: Row(
              children: [
                // First button expands to fill available space
                Expanded(
                  child: actions[0],
                ),
                // Vertical divider with no horizontal padding
                VerticalDivider(
                  color: grey600,
                  width: 1.0, // Total width occupied by the divider
                  thickness: 0.5, // Actual thickness of the line
                ),
                // Second button expands to fill available space
                Expanded(
                  child: actions[1],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonYesOrNo extends StatelessWidget {
  final String title;
  final VoidCallback onPress;

  const ButtonYesOrNo({
    Key? key,
    required this.title,
    required this.onPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPress,
      style: TextButton.styleFrom(
        backgroundColor: Colors.transparent, // Transparent background
        padding: EdgeInsets.symmetric(vertical: 15.5), // Adjust padding
        // Remove default minimum size constraints
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        alignment: Alignment.center,
      ),
      child: Text(
        title,
        style: PlandarTextStyles.getTextStyle(
          PlandarTextStyle.body2,
          blue100,
        ),
      ),
    );
  }
}

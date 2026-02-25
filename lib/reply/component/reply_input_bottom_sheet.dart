// reply_input_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/reply/model/comment_model.dart';

class ReplyInputBottomSheet extends StatefulWidget {
  final void Function(String value, {int? commentId, int? parentReplyId}) onSubmit;
  final String writerNickname;
  final bool isEditing;
  final int? commentId;
  final Comment? sendMainComment;

  const ReplyInputBottomSheet({
    Key? key,
    required this.onSubmit,
    required this.writerNickname,
    this.isEditing = false,
    this.commentId,
    this.sendMainComment,
  }) : super(key: key);

  @override
  _ReplyInputBottomSheetState createState() => _ReplyInputBottomSheetState();
}

class _ReplyInputBottomSheetState extends State<ReplyInputBottomSheet> {
  late TextEditingController _bottomSheetController;

  @override
  void initState() {
    super.initState();
    _bottomSheetController = TextEditingController();
    // 초기값이 있다면 설정
    if (widget.isEditing && widget.commentId != null) {
      // 예: 초기값 설정 (데이터가 있다면)
      // _bottomSheetController.text = "기존 댓글 내용";
    }
  }

  @override
  void dispose() {
    _bottomSheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(width: 1.0, color: grey400),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: grey700,
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: TextFormField(
                          controller: _bottomSheetController,
                          autofocus: true,
                          maxLines: 5,
                          minLines: 1,
                          decoration: InputDecoration(
                            hintText: widget.isEditing ? "댓글 수정..." : "댓글 추가...",
                            hintStyle:
                                PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey400),
                            contentPadding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 10.0),
                            filled: true,
                            fillColor: Colors.transparent,
                            border: InputBorder.none,
                          ),
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
                          scrollPadding: EdgeInsets.all(20.0),
                          cursorColor: white,
                          onChanged: (text) {
                            setState(() {}); // 버튼 상태 업데이트
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 14.0),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          if (_bottomSheetController.text.isNotEmpty) {
                            String submittedText =
                                TextUtils.cleanInputText(_bottomSheetController.text);
                            // 필요 시 '@닉네임 ' 부분을 제거
                            if (submittedText.startsWith('@${widget.writerNickname} ')) {
                              submittedText =
                                  submittedText.substring('@${widget.writerNickname} '.length);
                            }
                            widget.onSubmit(
                              submittedText,
                              commentId: widget.isEditing ? widget.commentId : null,
                              parentReplyId: widget.sendMainComment?.replyId,
                            );
                            _bottomSheetController.clear();
                            Navigator.of(context).pop();
                          }
                        },
                        child: SvgPicture.asset(
                          'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/${_bottomSheetController.text.isEmpty ? "send_message_inactive" : "send_message_active"}.svg',
                          semanticsLabel: '댓글 등록',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}

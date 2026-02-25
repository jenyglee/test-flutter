// reply_input.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/common/utils/text_utils.dart';
import 'package:plandar/reply/model/comment_model.dart';
import 'package:plandar/reply/component/reply_input_bottom_sheet.dart'; // 새로 만든 위젯 임포트

class ReplyInput extends ConsumerStatefulWidget {
  final void Function(String value, {int? commentId, int? parentReplyId}) onSubmit;
  final BuildContext modalContext;
  final String? initialValue;
  final int? commentId;
  final int? writerId;
  final bool isEditing;
  final bool isTrigger;
  final String writerNickname;
  Comment? sendMainComment;

  ReplyInput({
    super.key,
    required this.onSubmit,
    required this.modalContext,
    this.initialValue,
    this.commentId,
    this.isEditing = false,
    this.isTrigger = true,
    this.sendMainComment,
    required this.writerNickname,
    this.writerId,
  });

  @override
  _ReplyInputState createState() => _ReplyInputState();
}

class _ReplyInputState extends ConsumerState<ReplyInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
    // 커서 위치를 초기값 끝으로 설정
    if (widget.initialValue != null) {
      _controller.selection = TextSelection.fromPosition(
        TextPosition(offset: widget.initialValue!.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (context, mode, child) {
          if (widget.isTrigger) {
            // 트리거 모드: 탭 시 Bottom Sheet 열기
            return GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: widget.modalContext,
                  isScrollControlled: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.zero,
                    ),
                  ),
                  backgroundColor: backColor2,
                  builder: (BuildContext context) {
                    return ReplyInputBottomSheet(
                      onSubmit: widget.onSubmit,
                      writerNickname: widget.writerNickname,
                      isEditing: widget.isEditing,
                      commentId: widget.commentId,
                      sendMainComment: widget.sendMainComment,
                    );
                  },
                ).whenComplete(() {
                  FocusScope.of(widget.modalContext).requestFocus(FocusNode());
                });
              },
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
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 14.0),
                          decoration: BoxDecoration(
                            color: grey700,
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          child: Text(
                            "댓글 추가...",
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body5,
                              grey400,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14.0),
                      SvgPicture.asset(
                        'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/send_message_inactive.svg',
                        semanticsLabel: '댓글 등록',
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else {
            // 수정 모드: 이미 열려 있는 Bottom Sheet 내에서 입력 필드 표시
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
                        child: _textareaComp(),
                      ),
                      const SizedBox(width: 14.0),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return GestureDetector(
                              onTap: () {
                                if (_controller.text.isNotEmpty) {
                                  String submittedText = TextUtils.cleanInputText(_controller.text);
                                  if (submittedText.startsWith('@${widget.writerNickname} ')) {
                                    submittedText = submittedText
                                        .substring('@${widget.writerNickname} '.length);
                                  }
                                  widget.onSubmit(
                                    submittedText,
                                    commentId: widget.isEditing ? widget.commentId : null,
                                  );
                                  _controller.clear();
                                  Navigator.of(context).pop();
                                }
                              },
                              child: SvgPicture.asset(
                                'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/${_controller.text.isEmpty ? "send_message_inactive" : "send_message_active"}.svg',
                                semanticsLabel: '댓글 등록',
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _textareaComp() {
    return Container(
      decoration: BoxDecoration(
        color: grey700,
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: TextFormField(
        controller: _controller,
        autofocus: true,
        maxLines: 5,
        minLines: 1,
        decoration: InputDecoration(
          hintText: widget.isEditing ? "댓글 수정..." : "댓글 추가...",
          hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey400),
          contentPadding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 10.0),
          filled: true,
          fillColor: Colors.transparent,
          border: InputBorder.none,
        ),
        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey300),
        scrollPadding: EdgeInsets.all(20.0),
        cursorColor: white,
        onChanged: (text) {
          setState(() {
            loggerNoStack.i('Text changed: $text');
          });
        },
      ),
    );
  }
}

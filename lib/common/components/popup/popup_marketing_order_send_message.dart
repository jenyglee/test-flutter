import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../view/more/marketing_order/model/marketing_order_send_message_model.dart';
import '../../view/more/marketing_order/provider/marketing_order_provider.dart';

class PopupMarketingOrderSendMessage extends ConsumerStatefulWidget {
  final ThemeMode mode;
  final String marketingOrderReplyId;

  const PopupMarketingOrderSendMessage({
    super.key,
    required this.mode,
    required this.marketingOrderReplyId,
  });

  @override
  ConsumerState<PopupMarketingOrderSendMessage> createState() =>
      _PopupMarketingOrderSendMessageState();
}

class _PopupMarketingOrderSendMessageState extends ConsumerState<PopupMarketingOrderSendMessage> {
  final TextEditingController _messageController = TextEditingController();
  static const int _maxLength = 500;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: backColor2,
              borderRadius: BorderRadius.circular(15.0),
            ),
            // 내부 레이아웃은 header, 스크롤 가능한 내용, 버튼 영역으로 구분
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Gap(15),
                _buildHeader(mode),
                const Gap(15),
                // TextField가 포함된 내용 부분을 Flexible + SingleChildScrollView로 감쌉니다.
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                      left: 0,
                      right: 0,
                    ),
                    child: _buildContent(mode),
                  ),
                ),
                const Gap(15),
                _buildButtons(context, mode),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 팝업 상단: 타이틀
  Widget _buildHeader(ThemeMode mode) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "추가적인 요청 사항이 있으신가요?",
          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
        ),
      ],
    );
  }

  /// 텍스트 필드와 글자수 표시 (이 부분만 스크롤 가능)
  Widget _buildContent(ThemeMode mode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: backColor2,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey600),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _messageController,
            maxLines: 10,
            maxLength: _maxLength,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white),
            decoration: InputDecoration(
              border: InputBorder.none,
              counterText: "",
              hintText: "2차 수정이 필요한 경우 여기에 상세히 작성하여주세요!",
              hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
            ),
            onChanged: (value) {
              setState(() {}); // 글자수 갱신
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${_messageController.text.length} / $_maxLength",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey600),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButtons(BuildContext context, ThemeMode mode) {
    final bool isEmpty = _messageController.text.trim().isEmpty;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(
          color: Colors.grey,
          height: 0.5,
          thickness: 0.5,
        ),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    alignment: Alignment.center,
                  ),
                  child: Text(
                    "취소",
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body2,
                      blue100,
                    ),
                  ),
                ),
              ),
              const VerticalDivider(
                color: Colors.grey,
                width: 1.0,
                thickness: 0.5,
              ),
              Expanded(
                child: TextButton(
                  onPressed: isEmpty
                      ? null
                      : () async {
                          final message = _messageController.text.trim();
                          loggerNoStack.d("보내기 클릭, message: $message");
                          final replyId = int.tryParse(widget.marketingOrderReplyId);
                          if (replyId != null) {
                            await ref
                                .read(marketingOrderNotifierProvider.notifier)
                                .sendMarketingOrderMessage(
                                  marketingOrderReplyId: replyId,
                                  body: MarketingOrderSendMessageModel(contents: message),
                                );
                            Navigator.of(context).pop('refresh');
                          } else {
                            loggerNoStack.e(
                                "Invalid marketingOrderReplyId: ${widget.marketingOrderReplyId}");
                          }
                        },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 15.5),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    alignment: Alignment.center,
                  ),
                  child: Text(
                    "보내기",
                    style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.body2,
                      isEmpty ? grey600 : blue100,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

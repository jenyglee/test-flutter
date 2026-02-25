import 'dart:math' as loggerNoStack;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/marketing_order/provider/marketing_order_provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PopupMarketingOrderHistorySendMessage extends ConsumerStatefulWidget {
  final ThemeMode mode;
  final String marketingOrderReplyId;

  const PopupMarketingOrderHistorySendMessage({
    super.key,
    required this.mode,
    required this.marketingOrderReplyId,
  });

  @override
  ConsumerState<PopupMarketingOrderHistorySendMessage> createState() =>
      _PopupMarketingOrderHistorySendMessageState();
}

class _PopupMarketingOrderHistorySendMessageState
    extends ConsumerState<PopupMarketingOrderHistorySendMessage> {
  final TextEditingController _messageController = TextEditingController();
  static const int _maxLength = 500;

  @override
  void initState() {
    super.initState();
    final int replyId = int.tryParse(widget.marketingOrderReplyId) ?? 0;
    if (replyId != 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(marketingOrderNotifierProvider.notifier)
            .fetchMarketingOrderSendMessageHistory(marketingOrderReplyId: replyId);
      });
    } else {
      // 유효하지 않은 경우 로그 출력
      // loggerNoStack.e("유효하지 않은 marketingOrderReplyId: ${widget.marketingOrderReplyId}");
    }
  }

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
            padding: const EdgeInsets.only(top: 16, bottom: 0, left: 0, right: 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildHeader(mode),
                const Gap(15),
                _buildContent(mode),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 팝업 상단: 타이틀 및 닫기 버튼
  Widget _buildHeader(ThemeMode mode) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 타이틀
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text(
            "나의 문의 내역",
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
          ),
        ),
        // 닫기 버튼
        IconButton(
          icon: SvgPicture.asset(
            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/comment_header_close.svg",
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ],
    );
  }

  /// 내가 작성한 글 표시
  Widget _buildContent(ThemeMode mode) {
    final marketingOrderState = ref.watch(marketingOrderNotifierProvider);
    // historySendMessage가 문자열 형태라고 가정 (필요시 변환)
    final message = marketingOrderState.historySendMessage?.contents ?? "";
    final writeDate = marketingOrderState.historySendMessage?.writeDate ?? "";
    if (_messageController.text != message) {
      _messageController.text = message;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: backColor2,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey600),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _messageController,
            readOnly: true, // 편집 불가능하도록 설정
            maxLines: 10,
            maxLength: _maxLength,
            style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, white),
            decoration: InputDecoration(
              border: InputBorder.none,
              // counterText를 제거하면 글자수가 보이지 않음
              counterText: "",
              hintStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5, grey600),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${writeDate}",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body7, grey600),
            ),
          ),
        ),
        const Gap(10.0),
      ],
    );
  }
}

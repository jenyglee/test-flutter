import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';

class MarketingOrderBannerDetail extends StatefulWidget {
  final String detailsUrl;

  const MarketingOrderBannerDetail({
    Key? key,
    required this.detailsUrl,
  }) : super(key: key);

  @override
  State<MarketingOrderBannerDetail> createState() => _MarketingOrderBannerDetailState();
}

class _MarketingOrderBannerDetailState extends State<MarketingOrderBannerDetail> {
  late TransformationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TransformationController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateHorizontalTranslation() {
    final matrix = _controller.value;
    // x축 이동을 0으로 고정하여 좌우로 이동하지 않도록 함.
    matrix.setEntry(0, 3, 0);
    _controller.value = matrix;
  }

  @override
  Widget build(BuildContext context) {
    loggerNoStack.i("MarketingOrderBannerDetail: detailsUrl = ${widget.detailsUrl}");
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "마케팅 오더 요청",
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        child: InteractiveViewer(
          transformationController: _controller,
          constrained: false,

          // 최소 스케일을 1.0으로 제한 => 줌아웃 시 이미지가 화면 너비를 항상 채움
          minScale: 1.0,
          maxScale: 4.0,

          child: Container(
            width: screenWidth,
            child: Image.network(
              widget.detailsUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text("이미지를 불러올 수 없습니다."));
              },
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/contractor/provider/contractor_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ContractorDetailScreen extends ConsumerStatefulWidget {
  final String brandId;
  final String representationImage;
  final String logoImage;
  final String representationColor;
  final String contents;
  final String infoType;

  const ContractorDetailScreen({
    super.key,
    required this.brandId,
    required this.representationImage,
    required this.logoImage,
    required this.representationColor,
    required this.contents,
    required this.infoType,
  });

  @override
  ConsumerState<ContractorDetailScreen> createState() => _ContractorDetailScreenState();
}

class _ContractorDetailScreenState extends ConsumerState<ContractorDetailScreen>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    loggerNoStack.f("컨텐츠 내용 => ${widget.contents}");

    Future.delayed(Duration.zero, () {
      ref.read(contractorNotifierProvider.notifier).fetchContractorDetail(
            salonId: int.parse(widget.brandId),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final contractorId = int.parse(widget.brandId);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: TextTransformer.getTitleForInfoType(widget.infoType),
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // 여백 설정
          child: Hero(
            tag: "contractor_${contractorId}_content",
            child: Material(
              color: Colors.transparent,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  color: Color(
                    int.parse(widget.representationColor.replaceFirst('#', '0xff')),
                  ),
                  width: MediaQuery.of(context).size.width, // 전체 너비 사용
                  child: CustomScrollView(
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Stack(
                            children: [
                              // 대표 이미지 영역
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.network(
                                    widget.representationImage,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        alignment: Alignment.center,
                                        color: Colors.black,
                                        child: const Text(
                                          "이미지가 없습니다",
                                          style: TextStyle(fontSize: 16, color: Colors.white),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              // 배경색 영역 (아래 1/13 높이)
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                height: MediaQuery.of(context).size.height / 13,
                                child: Container(
                                  color: Color(
                                    int.parse(widget.representationColor.replaceFirst('#', '0xff')),
                                  ),
                                ),
                              ),
                              // 로고 이미지 영역
                              Positioned(
                                bottom: 2, // 배경색 위에 약간의 패딩
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: SizedBox(
                                    height: 50,
                                    width: 160,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                                      child: Image.network(
                                        widget.logoImage,
                                        fit: BoxFit.fill,
                                        errorBuilder: (context, error, stackTrace) {
                                          // 이미지 로드 실패 시 fallback 텍스트 없이 빈 위젯 반환
                                          return const SizedBox.shrink();
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // HTML 콘텐츠 영역: 이미지 바로 아래에 배치
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 8.0, left: 16.0, right: 16.0, bottom: 16.0),
                          child: Html(
                            onLinkTap: (url, _, __) async {
                              _launchURL(url!);
                            },
                            data: widget.contents,
                            style: {
                              "body": Style(
                                color: Colors.white,
                                fontSize: FontSize(16),
                                fontFamily: 'Pretendard',
                                margin: Margins.zero,
                                padding: HtmlPaddings.zero,
                              ),
                              // 추가 스타일 설정 가능
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void _launchURL(String url) async {
  final resultUrl = url.startsWith("http") ? url : "http://$url";
  if (await canLaunch(resultUrl)) {
    await launch(resultUrl);
  } else {
    throw 'Could not launch $resultUrl';
  }
}

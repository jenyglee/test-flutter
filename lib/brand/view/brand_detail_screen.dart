import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:url_launcher/url_launcher.dart';

class BrandDetailScreen extends StatefulWidget {
  final String brandId;
  final String representationImage;
  final String logoImage;
  final String representationColor;
  final String contents;

  const BrandDetailScreen({
    super.key,
    required this.brandId,
    required this.representationImage,
    required this.logoImage,
    required this.representationColor,
    required this.contents,
  });

  @override
  State<BrandDetailScreen> createState() => _BrandDetailScreenState();
}

class _BrandDetailScreenState extends State<BrandDetailScreen> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    loggerNoStack.f("컨텐츠 내용 => ${widget.contents}");
  }

  @override
  Widget build(BuildContext context) {
    final brandInfoId = int.parse(widget.brandId);

    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "브랜드 정보",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0), // Add padding around the ClipRRect
          child: Hero(
            tag: "brand_${brandInfoId}_content",
            child: Material(
              color: Colors.transparent,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  color: Color(int.parse(widget.representationColor.replaceFirst('#', '0xff'))),
                  width: MediaQuery.of(context).size.width, // Ensure Container takes full width
                  child: CustomScrollView(
                    physics: ClampingScrollPhysics(), // Scroll physics to prevent overscroll
                    slivers: [
                      SliverToBoxAdapter(
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Stack(
                            children: [
                              // 대표 이미지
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
                                        child: Text(
                                          "이미지가 없습니다",
                                          style: TextStyle(fontSize: 16, color: Colors.white),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              // 배경색 (아래 1/3 영역)
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                height: MediaQuery.of(context).size.height / 13, // 높이를 1/13로 설정
                                child: Container(
                                  color: Color(int.parse(
                                      widget.representationColor.replaceFirst('#', '0xff'))),
                                ),
                              ),
                              // 로고 이미지
                              Positioned(
                                bottom: 2, // 배경색 위에 패딩
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: SizedBox(
                                    height: 50,
                                    width: 160, // 너비를 160으로 설정
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                                      child: Image.network(
                                        widget.logoImage,
                                        fit: BoxFit.fill,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            alignment: Alignment.center,
                                            color: Colors.black,
                                            child: Text(
                                              "로고 이미지가 없습니다",
                                              style: TextStyle(fontSize: 16, color: Colors.white),
                                            ),
                                          );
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
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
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
                                  "ol": Style(
                                    display: Display.block,
                                    padding: HtmlPaddings.only(left: 20),
                                    lineHeight: LineHeight.number(1.875),
                                    margin: Margins.zero,
                                  ),
                                  "ul": Style(
                                    display: Display.block,
                                    padding: HtmlPaddings.only(left: 20),
                                    lineHeight: LineHeight.number(1.875),
                                    margin: Margins.zero,
                                  ),
                                  "h1": Style(
                                    fontWeight: FontWeight.w500,
                                    fontSize: FontSize(32),
                                    lineHeight: LineHeight.number(0),
                                    margin: Margins.zero,
                                  ),
                                  "h2": Style(
                                    fontWeight: FontWeight.w500,
                                    fontSize: FontSize(27.2),
                                    lineHeight: LineHeight.number(0),
                                    margin: Margins.zero,
                                  ),
                                  "h3": Style(
                                    fontSize: FontSize(20.8),
                                    fontWeight: FontWeight.w500,
                                    lineHeight: LineHeight.number(0),
                                    margin: Margins.zero,
                                  ),
                                  "h4": Style(
                                    fontWeight: FontWeight.w500,
                                    fontSize: FontSize(13.6),
                                    lineHeight: LineHeight.number(0),
                                    margin: Margins.zero,
                                  ),
                                  "h5": Style(
                                    fontSize: FontSize(11.2),
                                    lineHeight: LineHeight.number(0),
                                    fontWeight: FontWeight.w500,
                                    margin: Margins.zero,
                                  ),
                                  "p": Style(
                                    fontSize: FontSize(16.0),
                                    margin: Margins.zero,
                                    padding: HtmlPaddings.zero,
                                    // backgroundColor: Colors.red,
                                  ),
                                  "div": Style(
                                      width: Width(0),
                                      height: Height(0),
                                      backgroundColor: Colors.red),
                                  "blockquote": Style(
                                    border: Border(left: BorderSide(color: Colors.white, width: 4)),
                                    padding: HtmlPaddings.symmetric(horizontal: 20),
                                    fontSize: FontSize(13),
                                    lineHeight: LineHeight.number(1.3),
                                    letterSpacing: -0.36,
                                    margin: Margins.zero,
                                  ),
                                  ".ql-align-right": Style(
                                      textAlign: TextAlign.right,
                                      margin: Margins.zero,
                                      padding: HtmlPaddings.zero),
                                  ".ql-align-center": Style(
                                      textAlign: TextAlign.center,
                                      margin: Margins.zero,
                                      padding: HtmlPaddings.zero),
                                  ".ql-align-justify": Style(
                                      textAlign: TextAlign.justify,
                                      margin: Margins.zero,
                                      padding: HtmlPaddings.zero),
                                  ".ql-indent-1": Style(
                                    padding: HtmlPaddings.only(left: 20),
                                    margin: Margins.zero,
                                  ),
                                  ".ql-indent-2": Style(
                                    padding: HtmlPaddings.only(left: 40),
                                    margin: Margins.zero,
                                  ),
                                  ".ql-indent-3": Style(
                                    padding: HtmlPaddings.only(left: 60),
                                    margin: Margins.zero,
                                  ),
                                },
                              ),
                            ),
                          ],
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

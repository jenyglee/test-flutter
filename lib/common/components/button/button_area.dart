import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/style/text_style.dart';

class ButtonArea extends StatelessWidget {
  final String title;
  final String? labelText;
  final void Function() onPress;
  final void Function()? btnClick;
  final bool? showArrow;
  final bool? btnUpdate;
  final bool? isLeftIcon;

  /// 로컬 자원 경로 or URL (하위호환)
  final String? iconAsset;

  /// 네트워크 아이콘 URL (선택)
  final String? iconUrl;

  /// 네트워크 여부 플래그 (하위호환)
  final bool? isIconUrl;

  final String? semanticLabel;

  /// 아이콘이 SVG인지 강제 지정 (null 이면 자동 추정/HEAD)
  final bool? iconIsSvg;

  /// 확장자/힌트 없으면 MIME 확인을 위해 HEAD 요청 사용할지 (기본 true)
  final bool detectSvgViaHead;

  final bool? upcomingReleaseText;

  const ButtonArea({
    super.key,
    required this.title,
    this.labelText = "",
    required this.onPress,
    this.btnClick,
    this.showArrow,
    this.btnUpdate,
    this.isLeftIcon,
    this.iconAsset,
    this.semanticLabel,
    this.isIconUrl,
    this.iconUrl,
    this.iconIsSvg,
    this.detectSvgViaHead = true,
    this.upcomingReleaseText,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        // 우선순위: iconUrl(명시) > iconAsset(하위호환)
        final resolved = (iconUrl != null && iconUrl!.isNotEmpty)
            ? iconUrl!
            : (iconAsset ?? '');

        final network = (isIconUrl == true) || _looksLikeUrl(resolved);

        return GestureDetector(
          onTap: onPress,
          child: Container(
            color: Colors.transparent,
            width: MediaQuery.of(context).size.width,
            height: 46.0,
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (isLeftIcon == true) ...[
                      Container(
                        width: 24.0,
                        height: 24.0,
                        decoration: BoxDecoration(
                          color: backColor2,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        padding: const EdgeInsets.all(5.0),
                        child: Semantics(
                          label: semanticLabel,
                          child: _buildIconSmart(
                            assetOrUrl: resolved,
                            isNetwork: network,
                            iconIsSvg: iconIsSvg,
                            detectSvgViaHead: detectSvgViaHead,
                            width: 22.0,
                            height: 22.0,
                          ),
                        ),
                      ),
                      const Gap(13.0),
                    ],
                    Text(
                      title,
                      style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body3),
                    ),
                  ],
                ),
                if (title == "엘바이 휴이엠")
                  MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      textScaler: const TextScaler.linear(0.9),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Text(
                        "보조금 최대500",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, amber600),
                      ),
                    ),
                  ),
                if (upcomingReleaseText == true)
                  MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      textScaler: const TextScaler.linear(0.9),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Text(
                        "⚠️ 출시 예정",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body11, grey300),
                      ),
                    ),
                  ),
                if (showArrow == true)
                  Semantics(
                    label: "화살표",
                    child: SvgPicture.asset(
                      'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg',
                    ),
                  ),
                if (btnUpdate == true)
                  ButtonContainer(
                    size: ButtonContainerSize.small,
                    title: '업데이트',
                    onPress: btnClick!,
                  ),
                if (btnUpdate == false)
                  MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      textScaler: const TextScaler.linear(0.9),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Text(
                        "최신버전",
                        style: PlandarTextStyles.getTextStyle(
                          PlandarTextStyle.body3,
                          blue500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ======================
  // 스마트 아이콘 로더
  // ======================
  Widget _buildIconSmart({
    required String assetOrUrl,
    required bool isNetwork,
    required bool detectSvgViaHead,
    bool? iconIsSvg,
    double? width,
    double? height,
  }) {
    if (assetOrUrl.isEmpty) return const SizedBox.shrink();

    // 1) 강제 힌트가 있으면 그대로 사용
    if (iconIsSvg != null) {
      return _buildIcon(
        isNetwork: isNetwork,
        assetOrUrl: assetOrUrl,
        isSvg: iconIsSvg,
        width: width,
        height: height,
      );
    }

    // 2) 문자열 패턴으로 1차 추정
    final guessSvg = _looksLikeSvg(assetOrUrl);

    // 로컬은 패턴으로 충분 / 네트워크도 SVG 패턴 뚜렷하면 바로
    if (!isNetwork || guessSvg) {
      return _buildIcon(
        isNetwork: isNetwork,
        assetOrUrl: assetOrUrl,
        isSvg: !isNetwork ? _looksLikeSvg(assetOrUrl) : guessSvg,
        width: width,
        height: height,
      );
    }

    // 3) 네트워크 & 확장자/힌트 애매 -> 필요 시 HEAD로 MIME 확인
    if (detectSvgViaHead) {
      return FutureBuilder<bool>(
        future: _isSvgByHead(assetOrUrl),
        builder: (context, snap) {
          final isSvg = snap.data ?? false;
          return _buildIcon(
            isNetwork: true,
            assetOrUrl: assetOrUrl,
            isSvg: isSvg,
            width: width,
            height: height,
          );
        },
      );
    }

    // 4) HEAD 사용 안하면 안전하게 래스터로 처리
    return _buildIcon(
      isNetwork: true,
      assetOrUrl: assetOrUrl,
      isSvg: false,
      width: width,
      height: height,
    );
  }

  /// 실제 렌더링 (SVG 여부 확정 상태)
  Widget _buildIcon({
    required bool isNetwork,
    required String assetOrUrl,
    required bool isSvg,
    double? width,
    double? height,
  }) {
    if (isNetwork) {
      if (isSvg) {
        return SvgPicture.network(
          assetOrUrl,
          width: width,
          height: height,
          fit: BoxFit.contain,
          placeholderBuilder: (_) => const SizedBox.shrink(),
        );
      } else {
        return Image.network(
          assetOrUrl,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        );
      }
    } else {
      if (isSvg) {
        return SvgPicture.asset(
          assetOrUrl,
          width: width,
          height: height,
          fit: BoxFit.contain,
        );
      } else {
        return Image.asset(
          assetOrUrl,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        );
      }
    }
  }

  // ======================
  // 유틸
  // ======================
  bool _looksLikeUrl(String s) {
    final lower = s.toLowerCase();
    return lower.startsWith('http://') ||
        lower.startsWith('https://') ||
        lower.startsWith('data:');
  }

  bool _looksLikeSvg(String s) {
    final lower = s.toLowerCase();
    return lower.endsWith('.svg') ||
        lower.contains('.svg') || // 경로 중간 포함
        lower.contains('format=svg') ||
        lower.contains('image/svg+xml') ||
        lower.startsWith('data:image/svg+xml');
  }

  Future<bool> _isSvgByHead(String url) async {
    try {
      final resp = await http.head(Uri.parse(url)).timeout(const Duration(milliseconds: 1500));
      final contentType = resp.headers['content-type'] ?? '';
      return contentType.toLowerCase().contains('image/svg+xml');
    } catch (_) {
      // 실패 시 안전하게 래스터 취급
      return false;
    }
  }
}
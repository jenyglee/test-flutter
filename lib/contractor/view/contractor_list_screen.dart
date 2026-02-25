import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/contractor/component/contractor_card.dart';
import 'package:plandar/contractor/component/contractor_link_card.dart';
import 'package:plandar/contractor/model/contractor_category_model.dart';
import 'package:plandar/contractor/model/contractor_model.dart';
import 'package:plandar/contractor/provider/contractor_category_provider.dart';
import 'package:plandar/contractor/provider/contractor_provider.dart';
import 'package:plandar/contractor/view/top_contractor_tab_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class ContractorListScreen extends ConsumerStatefulWidget {
  final String infoType;

  const ContractorListScreen({
    super.key,
    required this.infoType,
  });

  @override
  ConsumerState<ContractorListScreen> createState() => _ContractorListScreenState();
}

class _ContractorListScreenState extends ConsumerState<ContractorListScreen> {
  final _scrollController = ScrollController();
  int selectedCategoryId = 0;
  bool isLoadingContractors = false;

  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 3000),
    initialValue: null,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final firstCategoryId =
          await ref.read(contractorCategoryProvider.notifier).loadCategories(widget.infoType);
      if (firstCategoryId != null) {
        setState(() {
          selectedCategoryId = firstCategoryId;
          ref.read(contractorNotifierProvider.notifier).refresh(
                categoryId: selectedCategoryId,
                type: widget.infoType,
              );
        });
      }
      _scrollThrottle.values.listen((_) {
        ref.read(contractorNotifierProvider.notifier).loadMore(
              categoryId: selectedCategoryId,
              type: widget.infoType,
            );
      });
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      _scrollThrottle.notify(null);
    }
  }

  void onCategoryChanged(int id) {
    setState(() {
      selectedCategoryId = id;
      isLoadingContractors = true;
    });
    ref.read(contractorNotifierProvider.notifier).refresh(
          categoryId: selectedCategoryId,
          type: widget.infoType,
        );
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    loggerNoStack.i("정보 타입 : ${widget.infoType}");
    final categoryState = ref.watch(contractorCategoryProvider);
    final contractorState = ref.watch(contractorNotifierProvider);

    // 카테고리 로딩 중이면 전체 화면 중앙에 로딩 인디케이터 표시
    if (categoryState.isLoading) {
      return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (BuildContext context, ThemeMode mode, Widget? child) {
          return Scaffold(
            appBar: Header(
              type: HeaderType.back_with_center_title,
              title: TextTransformer.getTitleForInfoType(widget.infoType),
              onBack: () => context.pop(),
            ),
            body: SafeArea(
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        },
      );
    }
    // 카테고리 데이터가 없으면 전체 화면 중앙에 에러 메시지 표시
    if (categoryState.categories.isEmpty || contractorState.contractors.isEmpty) {
      return ValueListenableBuilder<ThemeMode>(
        valueListenable: CustomThemeMode.themeMode,
        builder: (BuildContext context, ThemeMode mode, Widget? child) {
          return Scaffold(
            appBar: Header(
              type: HeaderType.back_with_center_title,
              title: TextTransformer.getTitleForInfoType(widget.infoType),
              onBack: () => context.pop(),
            ),
            body: SafeArea(
              child: Center(
                child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."),
              ),
            ),
          );
        },
      );
    }

    // 카테고리 데이터가 있을 때의 화면 구성
    final selectedCategory = categoryState.categories.firstWhere(
      (category) => category.categoryId == selectedCategoryId,
      orElse: () => ContractorCategoryModel(
        categoryId: selectedCategoryId,
        name: '',
        salonExposureType: "Detail",
      ),
    );

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (BuildContext context, ThemeMode mode, Widget? child) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: TextTransformer.getTitleForInfoType(widget.infoType),
            onBack: () => context.pop(),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // 카테고리 탭바
                if (categoryState.categories.length != 1)
                  Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: _CategoryComp(
                          state: categoryState,
                          selectedCategoryId: selectedCategoryId,
                          onCategoryChanged: onCategoryChanged,
                        ),
                      ),
                    ],
                  ),
                const Gap(10),
                // 업체 리스트 영역
                Expanded(
                  child: contractorState.isLoadingInitial
                      ? Center(child: CircularProgressIndicator())
                      : contractorState.hasPermissionError
                          ? const Center(
                              child: TextNotAccess(
                                message: "페이지에 대한 접근 권한이 없습니다.",
                              ),
                            )
                          : Column(
                              children: [
                                if (selectedCategory.salonExposureType == "LINK")
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5.0),
                                        border: Border.all(color: grey600),
                                      ),
                                      child: Text(
                                        "쿠팡으로 연결되는 모든 상품에 대하여,\n쿠팡 파트너스 활동의 일환으로 일정액의 수수료를 제공받습니다.",
                                        style: PlandarTextStyles.getTextStyle(
                                            PlandarTextStyle.body7, grey400),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                Expanded(
                                  child: ListView.builder(
                                    controller: _scrollController,
                                    itemCount: contractorState.contractors.length +
                                        (contractorState.isLoadingMore ? 1 : 0),
                                    itemBuilder: (context, index) {
                                      if (index < contractorState.contractors.length) {
                                        final contractorInfo = contractorState.contractors[index];

                                        return selectedCategory.salonExposureType == "LINK"
                                            ? ContractorLinkCard(
                                                value: contractorInfo!,
                                                onPress: (int id) {
                                                  loggerNoStack.i('업체 링크 클릭');
                                                },
                                                onTap: () async {
                                                  loggerNoStack
                                                      .i('업체 링크 URL: ${contractorInfo.linkUrl}');
                                                  Future.delayed(Duration.zero, () {
                                                    ref
                                                        .read(contractorNotifierProvider.notifier)
                                                        .fetchContractorDetail(
                                                          salonId: contractorInfo.salonId,
                                                        );
                                                  });
                                                  if (contractorInfo.linkUrl != null) {
                                                    _launchURL(contractorInfo.linkUrl!);
                                                  }
                                                },
                                              )
                                            : ContractorCard(
                                                value: contractorInfo!,
                                                onPress: (int id) {
                                                  context.push(
                                                    context.namedLocation(
                                                      contractorDetailRouteName,
                                                      pathParameters: {
                                                        "infoType": widget.infoType,
                                                        'contractorId': id.toString(),
                                                      },
                                                      queryParameters: {
                                                        'representationImage':
                                                            contractorInfo.representationImage,
                                                        'logoImage': contractorInfo.logoImage,
                                                        'representationColor':
                                                            contractorInfo.representationColor,
                                                        'contents': contractorInfo.contents,
                                                        "infoType": widget.infoType,
                                                      },
                                                    ),
                                                  );
                                                },
                                              );
                                      } else {
                                        // 로딩 인디케이터를 리스트 하단에 추가
                                        return const Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Center(child: CircularProgressIndicator()),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _CategoryComp({
    required ContractorCategoryState state,
    required int selectedCategoryId,
    required Function(int) onCategoryChanged,
  }) {
    return TopContractorTabBar(
      tabList: state.categories,
      onPress: onCategoryChanged,
      id: selectedCategoryId,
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

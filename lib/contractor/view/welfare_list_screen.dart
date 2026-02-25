import 'package:debounce_throttle/debounce_throttle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/const/text_transformer.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/contractor/component/contractor_link_card.dart';
import 'package:plandar/contractor/provider/contractor_category_provider.dart';
import 'package:plandar/contractor/provider/contractor_provider.dart';
import 'package:plandar/contractor/view/top_contractor_tab_bar.dart';

class WelfareListScreen extends ConsumerStatefulWidget {
  final String infoType;
  final String? brandType;

  const WelfareListScreen({
    Key? key,
    required this.infoType,
    this.brandType,
  }) : super(key: key);

  @override
  ConsumerState<WelfareListScreen> createState() => _WelfareListScreenState();
}

class _WelfareListScreenState extends ConsumerState<WelfareListScreen> {
  final ScrollController _scrollController = ScrollController();
  final DraggableScrollableController _sheetCtrl = DraggableScrollableController();
  bool _draggingUp = false; // ← 드래그 방향 플래그
  int selectedCategoryId = 0;
  final Throttle<void> _scrollThrottle = Throttle<void>(
    Duration(milliseconds: 3000),
    initialValue: null,
  );

  @override
  void initState() {
    super.initState();
    loggerNoStack.w('WelfareListScreen initState brandType : ${widget.brandType}');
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
    final bool showSheet = widget.brandType?.isNotEmpty == true;
    final categoryState = ref.watch(contractorCategoryProvider);
    final contractorState = ref.watch(contractorNotifierProvider);

    // 로딩 / 권한 체크 UI 생략...

    // 데이터 준비
    final int itemCount =
        contractorState.contractors.length + (contractorState.isLoadingMore ? 1 : 0);

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            title: TextTransformer.getTitleForInfoType(widget.infoType),
            onBack: () => context.pop(),
          ),
          body: SafeArea(
            child: Stack(
              children: [
                // 1) 기존 리스트 화면
                Column(
                  children: [
                    if (categoryState.categories.length > 1)
                      Row(
                        children: [
                          Flexible(
                            flex: 1,
                            child: TopContractorTabBar(
                              tabList: categoryState.categories,
                              onPress: onCategoryChanged,
                              id: selectedCategoryId,
                            ),
                          ),
                        ],
                      ),
                    const Gap(10),
                    Expanded(
                      child: contractorState.isLoadingInitial
                          ? Center(child: CircularProgressIndicator())
                          : contractorState.hasPermissionError
                              ? const Center(
                                  child: TextNotAccess(
                                    message: "페이지에 대한 접근 권한이 없습니다.",
                                  ),
                                )
                              : (itemCount == 0
                                  ? Center(
                                      child: TextNotAccess(
                                        message: "페이지에 대한 접근 권한이 없습니다.",
                                      ),
                                    )
                                  : ListView.builder(
                                      controller: _scrollController,
                                      padding: const EdgeInsets.only(bottom: 0),
                                      itemCount: itemCount,
                                      itemBuilder: (context, index) {
                                        if (index < contractorState.contractors.length) {
                                          final contractorInfo =
                                              contractorState.contractors[index]!;
                                          return ContractorLinkCard(
                                              value: contractorInfo,
                                              onPress: (id) => loggerNoStack.i(' 클릭 아이디: $id'),
                                              onTap: () async {
                                                loggerNoStack
                                                    .d('아이템 아이디: ${contractorInfo.salonId}');
                                                await context.pushNamed(
                                                  welfareDetailRouteName,
                                                  pathParameters: {
                                                    'infoType': widget.infoType,
                                                  },
                                                  queryParameters: {
                                                    'id': '${contractorInfo.salonId}',
                                                    'categoryName': '복지 제휴 업체',
                                                  },
                                                );
                                              });
                                        } else {
                                          return const Padding(
                                            padding: EdgeInsets.all(16.0),
                                            child: Center(child: CircularProgressIndicator()),
                                          );
                                        }
                                      },
                                    )),
                    ),
                    SizedBox(
                      height: 70,
                    ),
                  ],
                ),

                // 2) 하단에서 살짝 보이고, 위로 드래그 가능한 카드
                if (showSheet)
                  DraggableScrollableSheet(
                    controller: _sheetCtrl,
                    initialChildSize: 0.1,
                    minChildSize: 0.1,
                    maxChildSize: 1.0,
                    snap: false,
                    expand: true,
                    builder: (context, scrollController) {
                      return NotificationListener<DraggableScrollableNotification>(
                        onNotification: (notif) {
                          // extent가 0.9 이상이면서 아직 1.0에는 도달 못했을 때만 호출
                          if (notif.extent > 0.83 && notif.extent < 1.0) {
                            _sheetCtrl.animateTo(
                              0.8,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                            return true;
                          }
                          return false;
                        },
                        child: GestureDetector(
                          onVerticalDragUpdate: (details) => _draggingUp = details.delta.dy < 0,
                          onVerticalDragEnd: (_) {
                            final target = _draggingUp ? 0.8 : 0.1;
                            _sheetCtrl.animateTo(
                              target,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.elasticOut,
                            );
                          },
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: ListView(
                              controller: scrollController,
                              physics: const BouncingScrollPhysics(),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 8),
                                  child: Semantics(
                                    label: "복지 인증서",
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      elevation: 4,
                                      clipBehavior: Clip.antiAlias,
                                      child: Image.asset(
                                        'assets/images/welfare_certification.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                // … 추가 콘텐츠 …
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

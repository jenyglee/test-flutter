import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/text_not_access.dart';
import 'package:plandar/common/components/popup/popup_yes.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/common/view/more/marketing_order/view/components/marketing_order_row.dart';
import '../provider/marketing_order_provider.dart';
import 'components/marketing_order_bottom_bar.dart';

class MarketingOrderScreen extends ConsumerStatefulWidget {
  const MarketingOrderScreen({super.key});

  @override
  ConsumerState<MarketingOrderScreen> createState() => _MarketingOrderScreenState();
}

class _MarketingOrderScreenState extends ConsumerState<MarketingOrderScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isInitialLoadComplete = false;
  bool _isMine = false;
  bool _showImage = true; // 이미지 영역 표시 여부

  @override
  void initState() {
    super.initState();

    // 최초 로드시 대표 이미지와 오더 목록을 불러옴
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(marketingOrderNotifierProvider.notifier).fetchMarketingOrderImage();
      await ref
          .read(marketingOrderNotifierProvider.notifier)
          .fetchMarketingOrders(page: 0, isMine: _isMine ? true : null);
      setState(() {
        _isInitialLoadComplete = true;
      });
    });

    // 스크롤 리스너 : 무한 스크롤 처리 + 이미지 표시 여부 제어 (주문 데이터가 15개 이상일 때)
    _scrollController.addListener(() {
      final state = ref.read(marketingOrderNotifierProvider);

      // 무한 스크롤 로직
      if (_isInitialLoadComplete &&
          _scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
          !state.isLoading &&
          !state.last) {
        ref.read(marketingOrderNotifierProvider.notifier).fetchMarketingOrders(
              page: state.currentPage + 1,
              isLoadMore: true,
              isMine: _isMine ? true : null,
            );
      }

      // 주문 데이터가 15개 이상이면 스크롤 오프셋에 따라 이미지 표시 토글
      if (state.orders.length >= 15) {
        if (_scrollController.offset > 50 && _showImage) {
          setState(() {
            _showImage = false;
          });
        } else if (_scrollController.offset <= 50 && !_showImage) {
          setState(() {
            _showImage = true;
          });
        }
      } else {
        // 주문 데이터가 15개 미만이면 항상 이미지 표시
        if (!_showImage) {
          setState(() {
            _showImage = true;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // 주문 목록 Sliver 위젯 생성
  List<Widget> _buildOrderSlivers(MarketingOrderState state) {
    if (state.isLoading && state.orders.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        )
      ];
    }

    if (state.errorCode == "S001" && state.orders.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(
            child: TextNotAccess(message: "페이지에 대한 접근 권한이 없습니다."),
          ),
        )
      ];
    }

    if (state.error != null && state.orders.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(
            child: Text(
              "등록된 요청 내역이 없습니다.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, grey600),
            ),
          ),
        )
      ];
    }

    if (state.orders.isEmpty) {
      return [
        SliverFillRemaining(
          child: Center(
            child: Text(
              "등록된 요청 내역이 없습니다.",
              style: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3, grey600),
            ),
          ),
        )
      ];
    }

    return [
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index < state.orders.length) {
              final order = state.orders[index];
              return Column(
                children: [
                  InkWell(
                    onTap: () async {
                      if (!order.isMine) {
                        showDialog(
                          context: context,
                          builder: (context) => PopupYes(
                            content: "접근 권한이 없습니다.",
                            actions: [
                              ButtonYes(
                                title: "확인",
                                onPress: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          ),
                        );
                      } else {
                        final result = await context.pushNamed(
                          marketingOrderDetail,
                          pathParameters: {"id": "${order.id}"},
                        );
                        loggerNoStack.f("마케팅 오더 상세화면 이동 결과: $result");
                        if (result == 'success') {
                          await ref
                              .read(marketingOrderNotifierProvider.notifier)
                              .fetchMarketingOrders(page: 0, isMine: _isMine ? true : null);
                        }
                      }
                    },
                    child: MarketingOrderRow(
                      date: order.writeDate,
                      title: order.title,
                      status: order.marketingOrderStatus,
                      isMine: order.isMine,
                      storeName: order.storeName,
                    ),
                  ),
                  if (index < state.orders.length - 1)
                    Divider(
                      color: grey600,
                      thickness: 0.3,
                      indent: 15,
                      endIndent: 15,
                    ),
                ],
              );
            } else {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: Center(child: CircularProgressIndicator()),
              );
            }
          },
          childCount: state.orders.length + (state.last ? 0 : 1),
        ),
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    final marketingOrderState = ref.watch(marketingOrderNotifierProvider);

    return Scaffold(
      // 기존 Header 앱바를 그대로 사용하여 SafeArea 보존
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "마케팅 오더 요청",
        onBack: () => context.pop('success'),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // 이미지 영역을 SliverToBoxAdapter로 래핑하여 스크롤에 포함
          SliverToBoxAdapter(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _showImage &&
                      marketingOrderState.image != null &&
                      marketingOrderState.image!.bannerUrl.isNotEmpty
                  ? GestureDetector(
                      key: const ValueKey('marketingImage'),
                      onTap: () {
                        loggerNoStack.i('대표 이미지 클릭됨');
                        context.pushNamed(
                          marketingOrderBannerDetail,
                          pathParameters: {"detailsUrl": marketingOrderState.image!.detailsUrl},
                        );
                      },
                      child: Image.network(
                        marketingOrderState.image!.bannerUrl,
                        fit: BoxFit.fill,
                        width: MediaQuery.of(context).size.width,
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('empty')),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(10)),
          ..._buildOrderSlivers(marketingOrderState),
        ],
      ),
      bottomNavigationBar:
          (marketingOrderState.isLoading || marketingOrderState.errorCode == "S001")
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 0.0),
                    child: MarketingOrderBottomBar(
                      isChecked: _isMine,
                      onCheckboxChanged: (bool? value) async {
                        loggerNoStack.f("내가 작성한 글만보기111: $_isMine");
                        setState(() {
                          _isMine = value ?? false;
                        });
                        if (_scrollController.hasClients) {
                          _scrollController.jumpTo(0);
                        }
                        loggerNoStack.f("내가 작성한 글만보기222: $_isMine");
                        await ref
                            .read(marketingOrderNotifierProvider.notifier)
                            .fetchMarketingOrders(page: 0, isMine: _isMine ? true : null);
                      },
                      onWritePress: () async {
                        loggerNoStack.i("글쓰기 버튼 클릭");
                        final result = await context.pushNamed(marketingOrderWrite);
                        loggerNoStack.f("글쓰기 결과: $result");
                        if (result == 'success') {
                          await ref
                              .read(marketingOrderNotifierProvider.notifier)
                              .fetchMarketingOrders(page: 0, isMine: _isMine ? true : null);
                        }
                      },
                    ),
                  ),
                ),
    );
  }
}

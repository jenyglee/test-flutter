import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/components/info/description_label.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/monthly_sales_info_v2.dart';
import 'package:plandar/plandar/model/plandar_monthly_sales.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/plandar/template/component/year_sales.dart';
import 'package:plandar/sales/model/designer_info.dart';
import 'package:plandar/sales/provider/target_saved_provider.dart';
import 'package:plandar/sales/repository/staff_detail_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:intl/intl.dart';

// 기존 파일 상단에서 주석 처리된 focusedDayProvider를 활성화
import 'package:plandar/plandar/template/plandar_template.dart'; // focusedDayProvider 포함

final toggleProvider = StateProvider<String>((ref) => "매출정보");
final currentYearProvider = StateProvider<int>((ref) => DateTime.now().year);
final salesToggleProvider = StateProvider<int>((ref) => 0);
var currentYear = DateTime.now().year;

Future<PlandarMonthlySales?> getDetailSalesInfo(DateTime date, String staffId) async {
  loggerNoStack.e("Monthly API 실행");
  final dio = Dio();
  dio.interceptors.add(CustomInterceptor(storage: storage));
  final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
  try {
    final response = await repository.getMonthlySales(
      designerId: staffId,
      date: DateFormat('yyyy-MM').format(date),
    );
    return response.data!;
  } on DioException catch (e) {
    loggerNoStack.w(e);
    return null;
  }
}

class StaffDetailScreen extends ConsumerStatefulWidget {
  final String staffId;
  final String toggleValue;
  final String role;
  final String userName;
  final String hasRequestResign;
  final String index;
  final String? memberStoreId;
  final String? memberStatus;

  const StaffDetailScreen({
    super.key,
    required this.staffId,
    required this.toggleValue,
    required this.role,
    required this.userName,
    required this.hasRequestResign,
    required this.index,
    this.memberStoreId,
    this.memberStatus,
  });

  @override
  ConsumerState<StaffDetailScreen> createState() => _StaffDetailScreen();
}

class _StaffDetailScreen extends ConsumerState<StaffDetailScreen> {
  final GlobalKey<PlandarTemplateState> plandarTemplateKey = GlobalKey<PlandarTemplateState>();

  late Future<PlandarMonthlySales?> salesInfoFuture;
  late Future<DesignerInfo?> designerInfoFuture;
  late Future<PlandarYearlySales?> yearPickerFuture;
  late PageController _pageController;
  late DateTime focusedDay;
  late final Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    // 항상 오늘 날짜로 초기화
    final now = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(focusedDayProvider.notifier).state = now;
    });

    loggerNoStack.t("ROLE:: ${widget.role}");
    loggerNoStack.t("STAFF:: ${widget.staffId}");
    focusedDay = DateTime.now();
    _initFuture = _loadInitialData();
    _pageController = PageController(initialPage: currentYear);
  }

  Future<void> _loadInitialData() async {
    // "근무중"인 경우 월간 매출 정보 로딩
    if (widget.toggleValue == "근무중") {
      salesInfoFuture = getDetailSalesInfo(focusedDay, widget.staffId);
    }
    // 디자이너 정보와 연간 매출 정보를 병렬 로딩
    final results = await Future.wait([
      getDesignerInfo(),
      getYearlySalesInfo(currentYear),
    ]);
    designerInfoFuture = Future.value(results[0] as DesignerInfo?);
    yearPickerFuture = Future.value(results[1] as PlandarYearlySales?);
  }

  Future<DesignerInfo?> getDesignerInfo() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StaffSalesDetailRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    if (widget.memberStoreId == null || widget.memberStoreId == "-1") return null;
    try {
      final resp = await repository.designerInfoMemberStoreId(
        memberStoreId: int.parse(widget.memberStoreId!),
      );
      return resp.data!;
    } on DioException catch (e) {
      loggerNoStack.w(e);
      return null;
    }
  }

  Future<PlandarYearlySales?> getYearlySalesInfo(int year) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = PlandarRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resp = await repository.getYearlySales(
        designerId: widget.staffId,
        year: year.toString(),
      );
      return resp.data!;
    } on DioException catch (e) {
      loggerNoStack.w(e);
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: black,
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        return _buildMainScreen();
      },
    );
  }

  Widget _buildMainScreen() {
    final toggleValue = ref.watch(toggleProvider);
    final selectedYear = ref.watch(currentYearProvider);
    final salesToggleValue = ref.watch(salesToggleProvider);
    final targetSaved = ref.watch(targetSavedProvider);

    List<ButtonToggleModel> buttonToggles = [
      ButtonToggleModel(0, "매출정보"),
      ButtonToggleModel(1, "기본정보"),
    ];

    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (mounted) {
          ref.read(toggleProvider.notifier).state = "매출정보";
          ref.read(currentYearProvider.notifier).state = currentYear;
          context.pop();
        }
      },
      child: Scaffold(
        appBar: Header(
          type: widget.memberStatus == "ME"
              ? HeaderType.back_with_target
              : HeaderType.back_with_center_title,
          onBack: () async {
            ref.read(toggleProvider.notifier).state = "매출정보";
            ref.read(currentYearProvider.notifier).state = currentYear;
            context.pop();
          },
          isTarget: targetSaved,
          onTap: () async {
            if (widget.role == "오너") {
              Future.delayed(const Duration(milliseconds: 100), () {
                plandarTemplateKey.currentState?.someFunction();
              });
            }
          },
        ),
        body: widget.toggleValue == "근무중"
            ? _buildWorkingBody(buttonToggles, toggleValue)
            : _buildInactiveBody(buttonToggles, toggleValue, selectedYear),
      ),
    );
  }

  Widget _buildWorkingBody(List<ButtonToggleModel> buttonToggles, String toggleValue) {
    return CustomScrollView(
      slivers: [
        if (widget.index != "0")
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              child: Container(
                color: black,
                child: ButtonToggle(
                  type: ButtonToggleType.line,
                  tabList: buttonToggles,
                  onPress: (value) => ref.read(toggleProvider.notifier).state = value,
                  value: toggleValue,
                ),
              ),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FutureBuilder(
              future: toggleValue == "매출정보" ? salesInfoFuture : designerInfoFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container();
                } else if (snapshot.hasError) {
                  return Text('Error: \${snapshot.error}');
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(
                    child: TextNotFound(value: '데이터가 없습니다.'),
                  );
                }
                DesignerInfo? designerInfo =
                    toggleValue == "기본정보" ? snapshot.data as DesignerInfo? : null;

                return Column(
                  children: [
                    if (toggleValue == "매출정보")
                      PlandarTemplate(
                        key: plandarTemplateKey,
                        staffId: widget.staffId,
                        index: widget.index,
                        role: widget.role,
                        memberStatus: widget.memberStatus ?? "",
                      ),
                    const Gap(24.0),
                    if (toggleValue == "기본정보")
                      Column(
                        children: [
                          DescriptionLabel(
                            content: designerInfo?.storeName ?? "",
                            labelText: "Join",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.name ?? "",
                            labelText: "Name",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.nickname ?? "",
                            labelText: "Stylist",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.mbti ?? "",
                            labelText: "MBTI",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.phoneNumber ?? "",
                            labelText: "Phone",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content:
                                '${designerInfo?.staffAddressResponse?.address ?? ''} ${designerInfo?.staffAddressResponse?.detailsAddress ?? ''}'
                                    .trim(),
                            labelText: "Address",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.joinDate ?? "",
                            labelText: "Start day",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.endDate ?? "",
                            labelText: "End day",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content:
                                '${designerInfo?.bankName ?? ''}\n${designerInfo?.accountNumber ?? ''}\n${designerInfo?.accountHolder ?? ''}',
                            labelText: "Account",
                            showArrow: false,
                          ),
                          const Gap(40.0),
                          if (widget.memberStatus != "ME" && widget.memberStatus != "MAIN_OWNER")
                            ButtonText(
                              title: '연동해지',
                              underline: false,
                              color: widget.hasRequestResign == "true" ? pink300 : grey300,
                              onPress: () => widget.hasRequestResign == "true"
                                  ? openDesignerRequestDisconnetPopup(userName: widget.userName)
                                  : openDisconnectionPopup(),
                            ),
                        ],
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInactiveBody(
      List<ButtonToggleModel> buttonToggles, String toggleValue, int selectedYear) {
    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _SliverAppBarDelegate(
            child: Container(
              color: black,
              child: ButtonToggle(
                type: ButtonToggleType.line,
                tabList: buttonToggles,
                onPress: (value) => ref.read(toggleProvider.notifier).state = value,
                value: toggleValue,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FutureBuilder(
              future: designerInfoFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container();
                } else if (snapshot.hasError) {
                  return Text('Error: \${snapshot.error}');
                }
                final designerInfo = snapshot.data as DesignerInfo?;
                return Column(
                  children: [
                    const Gap(24.0),
                    if (toggleValue == "매출정보")
                      YearSales(
                        yearPickerFuture: yearPickerFuture,
                        onPrev: onPrev,
                        onNext: onNext,
                        selectedYear: selectedYear,
                        isShowYearlySales: false,
                      ),
                    if (toggleValue == "기본정보")
                      Column(
                        children: [
                          DescriptionLabel(
                            content: designerInfo?.storeName ?? "",
                            labelText: "Join",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.name ?? "",
                            labelText: "Name",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.nickname ?? "",
                            labelText: "Stylist",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.mbti ?? "",
                            labelText: "MBTI",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.phoneNumber ?? "",
                            labelText: "Phone",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content:
                                '${designerInfo?.staffAddressResponse?.address ?? ''} ${designerInfo?.staffAddressResponse?.detailsAddress ?? ''}'
                                    .trim(),
                            labelText: "Address",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.joinDate ?? "",
                            labelText: "Start day",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content: designerInfo?.endDate ?? "",
                            labelText: "End day",
                          ),
                          const Gap(20.0),
                          DescriptionLabel(
                            content:
                                '${designerInfo?.bankName ?? ''}\n${designerInfo?.accountNumber ?? ''}\n${designerInfo?.accountHolder ?? ''}',
                            labelText: "Account",
                            showArrow: false,
                          ),
                        ],
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  void openDisconnectionPopup() {
    showDialog(
      context: context,
      builder: (_) => PopupBasic(
        content: "연동 해지하시겠습니까?",
        buttonTextFirst: "예",
        onPressFirst: onDisconnection,
        buttonTextSecond: "아니오",
        onPressSecond: () => context.pop(),
      ),
    );
  }

  void openDesignerRequestDisconnetPopup({required String userName}) {
    showDialog(
      context: context,
      builder: (_) => PopupBasic(
        content: "$userName님 연동을 해지하시겠습니까?",
        buttonTextFirst: "연동 해지",
        onPressFirst: () async {
          await StaffSalesDetailRepository(
                  Dio()..interceptors.add(CustomInterceptor(storage: storage)),
                  baseUrl: BaseUrlConstants.baseUrl)
              .designerRequestResignAccept(designerId: int.parse(widget.staffId));
          context.pop();
          context.pop('refresh');
        },
        buttonTextSecond: "요청 거절",
        onPressSecond: () async {
          await StaffSalesDetailRepository(
                  Dio()..interceptors.add(CustomInterceptor(storage: storage)),
                  baseUrl: BaseUrlConstants.baseUrl)
              .designerRequestResignRefusal(designerId: int.parse(widget.staffId));
          context.pop();
          context.pop('refresh');
        },
      ),
    );
  }

  void onPrev() => fetchAndSetMonthSales(ref.read(currentYearProvider.notifier).state - 1);
  void onNext() => fetchAndSetMonthSales(ref.read(currentYearProvider.notifier).state + 1);

  Future<void> fetchAndSetMonthSales(int year) async {
    final resp = await PlandarRepository(
            Dio()..interceptors.add(CustomInterceptor(storage: storage)),
            baseUrl: BaseUrlConstants.baseUrl)
        .getYearlySales(
      designerId: widget.staffId,
      year: year.toString(),
    );
    setState(() {
      yearPickerFuture = Future.value(resp.data);
    });
  }

  void onDisconnection() async {
    final resp = await StaffSalesDetailRepository(
            Dio()..interceptors.add(CustomInterceptor(storage: storage)),
            baseUrl: BaseUrlConstants.baseUrl)
        .designerResign(designerId: int.parse(widget.staffId));
    if (resp.code == "S200") {
      ref.read(toggleProvider.notifier).state = "매출정보";
      ref.read(currentYearProvider.notifier).state = currentYear;
      context.pop();
      context.pop();
      context.pushReplacementNamed(rootTabRouteName);
    }
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _SliverAppBarDelegate({required this.child});
  @override
  double get minExtent => _calculateHeight();
  @override
  double get maxExtent => _calculateHeight();
  double _calculateHeight() {
    final scale = WidgetsBinding.instance.window.textScaleFactor;
    return 28.0 * scale;
  }

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) =>
      SizedBox.expand(child: child);
  @override
  bool shouldRebuild(_SliverAppBarDelegate old) => child != old.child;
}

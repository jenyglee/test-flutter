import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_text.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/components/info/description_label.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/plandar/model/yearly_sales.dart';
import 'package:plandar/plandar/repository/plandar_repository.dart';
import 'package:plandar/plandar/template/component/year_sales.dart';
import 'package:plandar/plandar/template/plandar_template.dart'; // <-- 월별매출(캘린더) 컴포넌트
import 'package:plandar/plandar/template/plandar_template_v2.dart';
import 'package:plandar/sales/model/designer_info.dart';
import 'package:plandar/sales/repository/staff_detail_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:intl/intl.dart';

final toggleProviderOther = StateProvider<String>((ref) => "매출정보");
final currentYearProviderOther = StateProvider<int>((ref) => DateTime.now().year);

class StaffDetailOtherScreen extends ConsumerStatefulWidget {
  final String staffId;
  final String role;
  final String userName;
  final String hasRequestResign;
  final String index;
  final String? memberStoreId;
  final String? memberStatus;

  const StaffDetailOtherScreen({
    super.key,
    required this.staffId,
    required this.role,
    required this.userName,
    required this.hasRequestResign,
    required this.index,
    this.memberStoreId,
    this.memberStatus,
  });

  @override
  ConsumerState<StaffDetailOtherScreen> createState() => _StaffDetailOtherScreen();
}

class _StaffDetailOtherScreen extends ConsumerState<StaffDetailOtherScreen> {
  late Future<DesignerInfo?> designerInfoFuture;
  late Future<PlandarYearlySales?> yearPickerFuture;
  late final Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    _initFuture = _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    designerInfoFuture = getDesignerInfo();
    yearPickerFuture = getYearlySalesInfo(DateTime.now().year);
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
    final toggleValue = ref.watch(toggleProviderOther);
    final selectedYear = ref.watch(currentYearProviderOther);

    List<ButtonToggleModel> buttonToggles = [
      ButtonToggleModel(0, "매출정보"),
      ButtonToggleModel(1, "기본정보"),
    ];

    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: black,
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          appBar: Header(
            type: HeaderType.back_with_center_title,
            onBack: () async {
              ref.read(toggleProviderOther.notifier).state = "매출정보";
              ref.read(currentYearProviderOther.notifier).state = DateTime.now().year;
              context.pop();
            },
          ),
          body: CustomScrollView(
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                    child: Container(
                      color: black,
                      child: ButtonToggle(
                        type: ButtonToggleType.line,
                        tabList: buttonToggles,
                        onPress: (value) => ref.read(toggleProviderOther.notifier).state = value,
                        value: toggleValue,
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0.0),
                  child: FutureBuilder(
                    future: designerInfoFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Container();
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      }
                      final designerInfo = snapshot.data as DesignerInfo?;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (toggleValue == "매출정보") ...[
                            PlandarTemplateV2(
                              staffId: widget.staffId,
                              index: widget.index,
                              role: widget.role,
                              memberStatus: widget.memberStatus ?? "",
                            ),
                          ],
                          if (toggleValue == "기본정보")
                            Padding(
                              padding: const EdgeInsets.only(left: 20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Gap(60.0),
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
                                  if (widget.memberStatus != "ME" &&
                                      widget.memberStatus != "MAIN_OWNER")
                                    Center(
                                      child: ButtonText(
                                        title: '연동해지',
                                        underline: false,
                                        color:
                                            widget.hasRequestResign == "true" ? pink300 : grey300,
                                        onPress: () => widget.hasRequestResign == "true"
                                            ? openDesignerRequestDisconnetPopup(
                                                context, widget.userName)
                                            : openDisconnectionPopup(context),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void openDisconnectionPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => PopupBasic(
        content: "연동 해지하시겠습니까?",
        buttonTextFirst: "예",
        onPressFirst: () => onDisconnection(context),
        buttonTextSecond: "아니오",
        onPressSecond: () => context.pop(),
      ),
    );
  }

  void openDesignerRequestDisconnetPopup(BuildContext context, String userName) {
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

  void onPrev(BuildContext context) =>
      fetchAndSetMonthSales(context, ref.read(currentYearProviderOther.notifier).state - 1);
  void onNext(BuildContext context) =>
      fetchAndSetMonthSales(context, ref.read(currentYearProviderOther.notifier).state + 1);

  Future<void> fetchAndSetMonthSales(BuildContext context, int year) async {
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

  void onDisconnection(BuildContext context) async {
    final resp = await StaffSalesDetailRepository(
            Dio()..interceptors.add(CustomInterceptor(storage: storage)),
            baseUrl: BaseUrlConstants.baseUrl)
        .designerResign(designerId: int.parse(widget.staffId));
    if (resp.code == "S200") {
      ref.read(toggleProviderOther.notifier).state = "매출정보";
      ref.read(currentYearProviderOther.notifier).state = DateTime.now().year;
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

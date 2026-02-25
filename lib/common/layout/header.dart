import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/popup/popup_address.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plandar/notification/provider/notification_provider.dart';
import 'package:plandar/plandar/template/component/popup_guide.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginChangeNotifier extends StateNotifier<Map<String, dynamic>> {
  LoginChangeNotifier()
      : super({'showLoginChange': false, 'ilbanChecking': false, 'storeName': ''}) {
    _loadLoginChangeInfo();
  }

  Future<void> _loadLoginChangeInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? loginChange = prefs.getBool(LOGIN_CHANGE_KEY);
    String? storeName = prefs.getString(CURRENT_STORE);
    bool? ilbanChecking = prefs.getBool(ILBAN_CHECKING);
    state = {
      'showLoginChange': loginChange ?? false,
      'ilbanChecking': ilbanChecking ?? false,
      'storeName': storeName ?? '',
    };
  }

  // 매장 이름을 업데이트하는 메서드 추가
  Future<void> updateStoreName(String newStoreName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(CURRENT_STORE, newStoreName);
    state = {
      ...state,
      'storeName': newStoreName,
    };
    loggerNoStack.f("Store name updated to: $newStoreName");
  }

  // 필요에 따라 'showLoginChange'를 업데이트하는 메서드 추가
  Future<void> updateShowLoginChange(bool show) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(LOGIN_CHANGE_KEY, show);
    state = {
      ...state,
      'showLoginChange': show,
    };
    loggerNoStack.f("Show Login Change updated to: $show");
  }

  Future<void> updateIlban(bool show) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(LOGIN_CHANGE_KEY, show);
    state = {
      ...state,
      'ilbanChecking': show,
    };
    loggerNoStack.f("Show Login Change updated to: $show");
  }
}

// Provider 정의
final loginChangeProvider = StateNotifierProvider<LoginChangeNotifier, Map<String, dynamic>>((ref) {
  return LoginChangeNotifier();
});

enum SearchType {
  post,
  table,
  none,
}

enum HeaderType {
  center_title,
  back_center_title_edit_and_save,
  back_with_center_title,
  back_with_target,
  back_center_title_save,
  back_center_title_search,
  back_with_zimusa,
  back_with_cunsulting,
  back_center_title_download,
  quickscroll_with_notification_search,
  back_with_info,
  select_with_qr,
  cancel_center_title_save,
  calendar_target_setting,
  back_with_center_title_and_btn_edit,
  back_with_input_with_search,
  back_center_title_plus,
  back_center_title_change,
  back_center_title_read,
  back_center_title_headphone_font,
  only_sidebar,
  only_setting,
  none,
}

enum InfoType {
  qr_scan,
  zimusa_account,
  none,
}

class Header extends ConsumerStatefulWidget implements PreferredSizeWidget {
  final HeaderType type;
  final String? title;
  final VoidCallback? onConfirm;
  final VoidCallback? onSave;
  final VoidCallback? onEdit;
  final VoidCallback? onBackPlandarDailyDetail;
  final Function(int storeId)? onSelectStore;
  final Function()? onBack;
  final Function()? onTap;
  final Function()? onTapSecond;
  final Function()? onTapTranslator;
  final Function()? onTapHeadPhone;
  final String? value;
  final Function(String)? onChange;
  final bool? disabled;
  final bool? isTarget;
  final bool? editMode;
  final bool? showEditMode;
  final bool? storeLinked;
  final InfoType? infoType;
  final Function(String)? onLanguageSelected; // 💡 추가: 콜백

  final List<Widget>? actions;

  const Header({
    super.key,
    required this.type,
    this.title,
    this.onConfirm,
    this.onSave,
    this.onBack,
    this.onTap,
    this.onTapSecond,
    this.onBackPlandarDailyDetail,
    this.onEdit,
    this.onSelectStore,
    this.value,
    this.onChange,
    this.disabled,
    this.isTarget,
    this.editMode,
    this.showEditMode,
    this.storeLinked,
    this.infoType,
    this.onTapTranslator,
    this.onTapHeadPhone,
    this.onLanguageSelected, // 💡 추가: 콜백
    this.actions,
  });

  @override
  _Header createState() => _Header();

  @override
  Size get preferredSize => const Size.fromHeight(52);
}

class _Header extends ConsumerState<Header> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final loginChangeInfo = ref.watch(loginChangeProvider);
    final showLoginChange = loginChangeInfo['showLoginChange'] as bool;
    final ilbanChecking = loginChangeInfo['ilbanChecking'] as bool;
    final selectedStoreName = loginChangeInfo['storeName'] as String;

    if (widget.type == HeaderType.back_with_center_title)
      return BackWithCenterTitle(widget: widget);
    if (widget.type == HeaderType.back_with_target)
      return BackWithTarget(widget: widget, isTarget: widget.isTarget ?? false);
    if (widget.type == HeaderType.back_center_title_save)
      return BackWithCenterTitleAndSave(widget: widget, disabled: widget.disabled ?? false);
    if (widget.type == HeaderType.back_center_title_search)
      return BackWithCenterTitleAndSearch(widget: widget);
    if (widget.type == HeaderType.back_center_title_download)
      return BackWithCenterTitleAndDownload(widget: widget);
    if (widget.type == HeaderType.quickscroll_with_notification_search)
      return QuickscrollWithNotificationSearch(
          showLoginChange: showLoginChange, searchType: widget.value ?? "");
    if (widget.type == HeaderType.back_center_title_edit_and_save)
      return BackWithCenterTitleEditAndSave(widget: widget, disabled: widget.disabled ?? false);
    if (widget.type == HeaderType.back_with_info)
      return BackWithInfo(widget: widget, infoType: widget.infoType);
    if (widget.type == HeaderType.select_with_qr)
      return SelectWithQr(
          widget: widget,
          showLoginChange: showLoginChange,
          storeName: selectedStoreName,
          ilbanChecking: ilbanChecking);
    if (widget.type == HeaderType.cancel_center_title_save)
      return CancelCenterTitleSave(widget: widget, disabled: widget.disabled ?? false);
    if (widget.type == HeaderType.calendar_target_setting)
      return CalendarTargetSetting(widget: widget);
    if (widget.type == HeaderType.back_with_center_title_and_btn_edit)
      return BackWithCenterTitleAndBtnEdit(widget: widget);
    if (widget.type == HeaderType.back_with_input_with_search)
      return BackWithInputSearch(controller: controller, widget: widget);
    else if (widget.type == HeaderType.back_center_title_plus)
      return BackCenterTitlePlus(widget: widget);
    else if (widget.type == HeaderType.back_center_title_change)
      return BackCenterTitleChange(widget: widget);
    else if (widget.type == HeaderType.back_center_title_read)
      return BackCenterTitleRead(widget: widget);
    else if (widget.type == HeaderType.back_with_zimusa)
      return BackWithZimusa(widget: widget);
    else if (widget.type == HeaderType.back_with_cunsulting)
      return BackWithConsulting(
        widget: widget,
        disabled: widget.disabled ?? false,
        selectedLang: widget.value ?? "ko",
        onLanguageSelected: widget.onLanguageSelected,
        onTapHeadPhone: widget.onTapHeadPhone,
      );

    else if (widget.type == HeaderType.back_center_title_headphone_font)
      return BackCenterTitleHeadphoneFont(
        widget: widget,
        disabled: widget.disabled ?? false,
      );
    else if (widget.type == HeaderType.center_title)
      return CenterTitle(widget: widget);
    else if (widget.type == HeaderType.only_sidebar)
      return OnlySideBar(widget: widget);
    else if (widget.type == HeaderType.only_setting)
      return OnlySetting(widget: widget);
    else
      return Container();
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget child;
  final double height;

  const CustomAppBar({
    Key? key,
    required this.child,
    this.height = 47, // 기본 높이 47에 5px 추가
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: black,
      padding: const EdgeInsets.only(top: 5), // 5px 간격 추가
      child: child,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height + 5); // AppBar 높이에 5px 추가
}

class CenterTitle extends StatelessWidget {
  const CenterTitle({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            automaticallyImplyLeading: false,
          ),
        );
      },
    );
  }
}

class BackCenterTitleChange extends StatelessWidget {
  const BackCenterTitleChange({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: widget.onBack,
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(
                    loginStoreRouteName,
                    pathParameters: {"prevRoute": "more_my_store"},
                  );
                },
                child: Semantics(
                  label: "매장 변경",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/transition_default.svg"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BackCenterTitlePlus extends StatelessWidget {
  const BackCenterTitlePlus({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: Colors.black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                context.pop();
              },
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      barrierColor: Theme.of(context).colorScheme.surface.withOpacity(0),
                      builder: (_) {
                        return PopupAddress((id) {
                          widget.onSelectStore!.call(id);
                        });
                      });
                },
                child: Semantics(
                  label: "매장 추가하기",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/plus_default.svg"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BackCenterTitleRead extends StatelessWidget {
  const BackCenterTitleRead({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            // backgroundColor: black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  // context.pushNamed(loginStoreRouteName,
                  //     pathParameters: {"prevRoute": "more_my_store"});
                },
                child: Semantics(
                  label: "매장 변경",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/transition_default.svg"),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // context.pushNamed(loginStoreRouteName,
                  //     pathParameters: {"prevRoute": "more_my_store"});
                },
                child: Semantics(
                  label: "매장 변경",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/transition_default.svg"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BackWithInputSearch extends StatelessWidget {
  const BackWithInputSearch({
    super.key,
    required this.controller,
    required this.widget,
  });

  final TextEditingController controller;
  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Container(
                  width: MediaQuery.of(context).size.width - 72,
                  decoration: BoxDecoration(
                    color: grey800,
                    borderRadius: BorderRadius.circular(5.0), // 원하는 반지름 값으로 변경 가능
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Gap(5.0),
                            Semantics(
                              label: "검색",
                              child: SvgPicture.asset(
                                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_inactive.svg"),
                            ),
                            Gap(5.0),
                            Expanded(
                              child: TextField(
                                controller: controller,
                                autocorrect: false,
                                decoration: InputDecoration(
                                  hintText: "검색어를 입력해 주세요.",
                                  hintStyle: PlandarTextStyles.getTextStyle(
                                      PlandarTextStyle.body2, grey300),
                                  contentPadding: EdgeInsets.only(bottom: 5.0),
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                cursorColor: white,
                                style:
                                    PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, white),
                                onChanged: (value) {
                                  widget.onChange!.call(value);
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 5.0), // 오른쪽 패딩 5 추가
                        child: GestureDetector(
                          onTap: () {
                            controller.clear();
                            widget.onChange!.call(widget.value ?? "");
                          },
                          child: SvgPicture.asset(
                              "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_s_${controller.text == "" ? "inactive" : "active"}.svg"),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class BackWithCenterTitleAndBtnEdit extends StatelessWidget {
  const BackWithCenterTitleAndBtnEdit({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: Colors.black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              TextButton(
                onPressed: widget.onConfirm,
                child: Text(
                  '수정',
                  style: PlandarTextStyles.getTextStyle(PlandarTextStyle.button3, white),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class CalendarTargetSetting extends StatelessWidget {
  const CalendarTargetSetting({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: Colors.black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            actions: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Container(
                  margin: EdgeInsets.only(left: 10.0), // 아이콘의 위치 조정을 위한 마진 추가
                  width: 50.0, // 아이콘의 너비 지정
                  height: 50.0, // 아이콘의 높이 지정
                  child: IconButton(
                    iconSize: 30.0, // 아이콘의 크기 지정
                    icon: Semantics(
                      label: "닫기",
                      child: SvgPicture.asset(
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg"),
                    ),
                    onPressed: () {},
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 10.0),
                  width: 50.0,
                  height: 50.0,
                  child: IconButton(
                    iconSize: 30.0,
                    icon: Semantics(
                      label: "닫기",
                      child: SvgPicture.asset(
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/close_l_active.svg"),
                    ),
                    onPressed: () {},
                  ),
                ),
              ])
            ],
          ),
        );
      },
    );
  }
}

class CancelCenterTitleSave extends StatelessWidget {
  const CancelCenterTitleSave({
    super.key,
    required this.widget,
    required this.disabled,
  });

  final Header widget;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: Colors.black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: TextButton(
              onPressed: widget.onBack,
              child: Text(
                '취소',
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
              ),
            ),
            actions: [
              TextButton(
                onPressed: !disabled ? widget.onConfirm : null,
                child: Text(
                  '저장',
                  style: PlandarTextStyles.getTextStyle(
                      PlandarTextStyle.button3, disabled ? grey600 : blue100),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class SelectWithQr extends ConsumerStatefulWidget {
  const SelectWithQr({
    super.key,
    required this.widget,
    required this.showLoginChange,
    required this.ilbanChecking,
    required this.storeName,
  });

  final Header widget;
  final bool showLoginChange;
  final bool ilbanChecking;
  final String storeName;

  @override
  ConsumerState<SelectWithQr> createState() => _SelectWithQrState();
}

class _SelectWithQrState extends ConsumerState<SelectWithQr> {
  @override
  Widget build(BuildContext context) {
    // 불필요한 데이터 사용 부분 주석 처리 또는 제거
    // final data = ref.watch(storeProvider);
    // loggerNoStack.f("스토어 이름표시 : ${data.storeName}");

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // AppBar의 배경색을 설정하려면 주석을 해제하고 원하는 색상으로 변경하세요.
            // backgroundColor: Colors.black,
            title: Text(widget.widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: widget.ilbanChecking
                ? null // ilbanChecking이 true이면 leading을 숨깁니다.
                : Container(
                    padding: EdgeInsets.only(left: 12, top: 10), // 왼쪽 여백 추가
                    child: MediaQuery(
                      data:
                          MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
                      child: Text(
                        widget.storeName,
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body6, grey300),
                      ),
                    ),
                  ),
            leadingWidth: widget.ilbanChecking ? 0 : 180, // ilbanChecking에 따라 leadingWidth 조정
            actions: widget.ilbanChecking
                ? [] // ilbanChecking이 true이면 actions을 빈 리스트로 설정하여 숨깁니다.
                : [
                    if (widget.showLoginChange)
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(loginStoreRouteName, pathParameters: {
                            "prevRoute": "home"
                          }).then((value) => setState(() {}));
                        },
                        child: Semantics(
                            label: "매장 변경",
                            child: SvgPicture.asset(
                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/transition_default.svg")),
                      ),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(joinSelectRouteName);
                      },
                      child: Semantics(
                        label: "QR",
                        child: SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/qr_default.svg"),
                      ),
                    )
                  ],
          ),
        );
      },
    );
  }
}

class BackWithInfo extends StatelessWidget {
  const BackWithInfo({
    super.key,
    required this.widget,
    InfoType? infoType,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    String unLinkText = "지점 대표자에게 QR 코드를 공유해주세요. QR 스캔을 통해 지점 공동 관리가 가능합니다."
        "\n\n단, 대표자의 경우\n지점 등록 시 본사의 승인이 필요합니다.\n[더보기 > 내 매장] 에서 지점 등록을 진행해 주시기 바랍니다.";
    String linkText = "매장 스토어 등급은 전년도 1년 기준 월별 총매출 대비, 쇼핑몰 이용 금액으로 등급이 산정됩니다. "
        "매장 등급 및 이용 비율을 확인 후 등급별 혜택을 누려보세요!\n\n매장의 매출 현황을 확인할 수 있습니다. "
        "하단 그래프에서 월 선택 시, 해당 월의 상세 매출 확인이 가능합니다.";
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: Colors.black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () async {
                  loggerNoStack.f("도움말 클릭 :: ");
                  if (widget.infoType == InfoType.zimusa_account) {
                    await showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          final salesHelpContents = [
                            "플랜더와 연동된 지무사 계정 정보로 아이디 선택 시, 클립보드에 복사됩니다.",
                            "해당 아이디와 비밀번호로 PC환경에서의 로그인도 가능합니다.",
                            "보안을 위해 최초 비밀번호 설정이 필요합니다.",
                            "설정된 비밀번호를 잊어버렸을 경우, \n플랜더 가입 시 사용하신 이메일 계정으로 \n임시비밀번호가 발송됩니다.",
                          ];
                          return PopupGuide(
                            title: "지무사 계정 도움말",
                            contents: salesHelpContents,
                          );
                        });
                  } else {
                    await showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return PopupBasic(
                          title: "도움말",
                          content: widget.storeLinked == true ? linkText : unLinkText,
                          buttonTextFirst: "확인",
                          onPressFirst: () {
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  }
                },
                child: Semantics(
                  label: "도움말",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/help_default.svg"),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class QuickscrollWithNotificationSearch extends ConsumerStatefulWidget {
  final bool showLoginChange;
  final String searchType;

  const QuickscrollWithNotificationSearch({
    super.key,
    required this.searchType,
    required this.showLoginChange,
  });

  @override
  _QuickscrollWithNotificationSearchState createState() =>
      _QuickscrollWithNotificationSearchState();
}

class _QuickscrollWithNotificationSearchState
    extends ConsumerState<QuickscrollWithNotificationSearch> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: black,
            leading: GestureDetector(
              onTap: () {
                context.pushNamed(quickScrollRouteName);
              },
              child: Semantics(
                child: Semantics(
                  label: "퀵 스크롤",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/quick_default.svg"),
                ),
                // label: "퀵 스크롤 이미지",
                readOnly: true,
                enabled: true,
              ),
            ),
            actions: [
              if (widget.showLoginChange)
                GestureDetector(
                  onTap: () {
                    context.pushNamed(loginStoreRouteName, pathParameters: {"prevRoute": "home"});
                  },
                  child: Semantics(
                    label: "매장 변경",
                    child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/transition_default.svg"),
                  ),
                ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(notificationRouteName);
                },
                child: Semantics(
                  label: "알림",
                  child: SvgPicture.asset(
                    ref.watch(notificationStateProvider).isNotification
                        ? "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/notice_active.svg"
                        : "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/notice_inactive.svg",
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // 여기다 SEARCH TYPE을 넘겨줘야한다 searchRouteName에다
                  // widget.searchType
                  context.pushNamed(
                    searchRouteName,
                    queryParameters: {
                      "searchType": widget.searchType,
                    },
                  );
                },
                child: Semantics(
                  label: "검색",
                  child: Container(
                    width: 44,
                    height: 44,
                    child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_active.svg",
                      fit: BoxFit.none,
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class OnlySideBar extends StatelessWidget {
  final Header widget;

  const OnlySideBar({
    super.key,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            // backgroundColor: black,
            leading: GestureDetector(
              onTap: () {
                context.pushNamed(quickScrollRouteName);
              },
              child: Semantics(
                child: Semantics(
                  label: "퀵 스크롤",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/quick_default.svg"),
                ),
                // label: "퀵 스크롤 이미지",
                readOnly: true,
                enabled: true,
              ),
            ),
          ),
        );
      },
    );
  }
}


class OnlySetting extends StatelessWidget {
  final Header widget;

  const OnlySetting({
    super.key,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            actions: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(moreSettingRouteName);
                },
                child: Semantics(
                    label: "환경 설정",
                    child: SvgPicture.asset(
                        "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/ic_setting_white_44.svg")
                  ),
              )
            ],
          ),
        );
      },
    );
  }
}

class BackWithCenterTitle extends StatelessWidget {
  final Header widget;

  const BackWithCenterTitle({
    super.key,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: widget.onBack,
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: widget.actions ?? [],
          ),
        );
      },
    );
  }
}

class BackWithTarget extends StatelessWidget {
  final Header widget;
  final bool isTarget;

  const BackWithTarget({
    super.key,
    required this.isTarget,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: widget.onBack,
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: widget.onTap,
                child: Semantics(
                    label: "목표 설정",
                    child: isTarget
                        ? SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/target_inactive.svg")
                        : SvgPicture.asset(
                            "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/target_active.svg")),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BackWithCenterTitleAndSave extends StatelessWidget {
  const BackWithCenterTitleAndSave({
    super.key,
    required this.widget,
    required this.disabled,
  });

  final Header widget;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return AppBar(
          scrolledUnderElevation: 0,
          title: Text(widget.title ?? ""),
          titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Semantics(
              label: "뒤로가기",
              child: SvgPicture.asset(
                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
            ),
          ),
          actions: [
            TextButton(
              onPressed: disabled ? null : widget.onSave,
              child: Text(
                '저장',
                style: PlandarTextStyles.getTextStyle(
                    PlandarTextStyle.button3, disabled ? grey600 : blue500),
              ),
            )
          ],
        );
      },
    );
  }
}

class BackWithCenterTitleAndSearch extends StatelessWidget {
  const BackWithCenterTitleAndSearch({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return AppBar(
          scrolledUnderElevation: 0,
          title: Text(widget.title ?? ""),
          titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Semantics(
              label: "뒤로가기",
              child: SvgPicture.asset(
                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
            ),
          ),
          actions: [
            GestureDetector(
              onTap: widget.onTap,
              child: Semantics(
                label: "검색",
                child: Container(
                  width: 44,
                  height: 44,
                  child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_active.svg",
                    fit: BoxFit.none,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class BackWithCenterTitleAndDownload extends StatelessWidget {
  const BackWithCenterTitleAndDownload({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return AppBar(
          scrolledUnderElevation: 0,
          title: Text(widget.title ?? ""),
          titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Semantics(
              label: "뒤로가기",
              child: SvgPicture.asset(
                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
            ),
          ),
          actions: [
            GestureDetector(
              onTap: widget.onTap,
              child: Semantics(
                label: "다운로드",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/download_default.svg"),
              ),
            ),
          ],
        );
      },
    );
  }
}

class BackWithZimusa extends StatelessWidget {
  const BackWithZimusa({
    super.key,
    required this.widget,
  });

  final Header widget;

  @override
  Widget build(BuildContext context) {
    // 현재 테마 값을 직접 가져옴

    return CustomAppBar(
      child: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: GestureDetector(
          onTap: widget.onTap,
          child: Semantics(
            label: "지무사",
            child: SvgPicture.asset(
              "assets/icons/light/logo_zimusa.svg",
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () async {
              context.pop();
            },
            child: Semantics(
              label: "닫기",
              child: SvgPicture.asset(
                "assets/icons/light/btn_x_black.svg",
              ),
            ),
          ),
        ],
        titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
    );
  }
}

class BackWithConsulting extends StatelessWidget {
  final Header widget;
  final bool disabled;
  final String selectedLang;
  final Function(String)? onLanguageSelected;
  final VoidCallback? onTapHeadPhone;

  const BackWithConsulting({
    super.key,
    required this.widget,
    required this.disabled,
    required this.selectedLang,
    this.onLanguageSelected,
    this.onTapHeadPhone,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> languages = [
      {"code": "ko", "label": "한국어"},
      {"code": "ja", "label": "日本語"},
      {"code": "en", "label": "English"},
      {"code": "zh-CN", "label": "简体中文"},
      {"code": "zh-TW", "label": "繁體中文"},
    ];
    final isLight = Theme.of(context).brightness == Brightness.light;

    return CustomAppBar(
      child: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        // 아이콘 2개(44x2) + 간격(8+4+12) = 최소 112~120
        leadingWidth: 120,
        title: GestureDetector(
          onTap: widget.onTap,
          child: Semantics(
            label: "디투에이",
            child: SvgPicture.asset(
              "assets/icons/light/dtoa_logo.svg",
              width: 80,
              height: 30,
            ),
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        // Row를 SizedBox로 감싸면 overflow 100% 방지
        leading: SizedBox(
          width: 120,
          child: Row(
            children: [
              const SizedBox(width: 12),
              // 언어 선택 PopupMenuButton
              PopupMenuButton<String>(
                color: Colors.white,
                offset: const Offset(-6, 40),
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                onSelected: (value) {
                  if (onLanguageSelected != null) {
                    onLanguageSelected!(value);
                  }
                },
                itemBuilder: (context) => languages
                    .map(
                      (lang) => PopupMenuItem<String>(
                        value: lang['code']!,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                          child: Text(
                            lang['label']!,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    )
                    .toList(),
                child: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.translate, size: 20, color: Colors.black87),
                ),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onTapHeadPhone,
                child: Semantics(
                  label: disabled ? "듣기 비활성 버튼" : "듣기 활성화 버튼",
                  child: SvgPicture.asset(
                    "assets/icons/${isLight ? "light" : "dark"}/${disabled ? "headphone_default" : "headphone_cancel"}.svg",
                    width: 44,
                    height: 44,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
        actions: [
          SizedBox(width: 4),
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Semantics(
              label: "닫기",
              child: SvgPicture.asset(
                "assets/icons/light/btn_x_black.svg",
                width: 44,
                height: 44,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
      ),
    );
  }
}

class BackCenterTitleHeadphoneFont extends StatelessWidget {
  final Header widget;
  final bool disabled;

  const BackCenterTitleHeadphoneFont({
    super.key,
    required this.widget,
    required this.disabled,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return CustomAppBar(
          child: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: black,
            title: Text(widget.title ?? ""),
            // titleTextStyle: PlandarTextStyles.getTextStyle(PlandarTextStyle.head3),
            centerTitle: true,
            leading: GestureDetector(
              onTap: widget.onBack,
              child: Semantics(
                label: "뒤로가기",
                child: SvgPicture.asset(
                    "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
              ),
            ),
            actions: [
              GestureDetector(
                  onTap: widget.onTap,
                  child: widget.disabled!
                      ? Semantics(
                          label: "듣기 비활성 버튼",
                          child: SvgPicture.asset(
                              "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/headphone_cancel.svg"),
                        )
                      : Semantics(
                          label: "듣기 활성화 버튼",
                          child: SvgPicture.asset(
                              "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/headphone_default.svg"),
                        )),
              GestureDetector(
                onTap: widget.onTapSecond,
                child: Semantics(
                  label: "글씨 크기 조정",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/font_default.svg"),
                ),
              ),
              Gap(16.0),
            ],
          ),
        );
      },
    );
  }
}

class BackWithCenterTitleEditAndSave extends StatelessWidget {
  const BackWithCenterTitleEditAndSave({
    super.key,
    required this.widget,
    required this.disabled,
  });

  final Header widget;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return AppBar(
          scrolledUnderElevation: 0,
          title: Text(widget.title ?? ""),
          centerTitle: true,
          leading: GestureDetector(
            onTap: widget.onBackPlandarDailyDetail,
            child: Semantics(
              label: "뒤로가기",
              child: SvgPicture.asset(
                  "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
            ),
          ),
          actions: [
            widget.showEditMode == true
                ? TextButton(
                    onPressed: widget.editMode == false ? widget.onEdit : widget.onSave,
                    child: Text(
                      widget.editMode == false ? "수정" : "저장",
                      style: PlandarTextStyles.getTextStyle(
                        PlandarTextStyle.body3,
                        widget.editMode == false ? white : blue100,
                      ),
                    ),
                  )
                : Container(),
          ],
        );
      },
    );
  }
}

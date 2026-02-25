import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/popup/popup_wrap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/model/check_box_custom_model.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/terms/model/signup_terms_model.dart';
import 'package:plandar/terms/repository/terms_repository.dart';

import '../../common/style/text_style.dart';

final allRequiredCheckedProvider = Provider<bool>((ref) {
  final checkedList = ref.watch(checkboxStateManagerProvider);
  // requiredIds는 필수 약관 항목들의 ID 리스트
  return requiredIds.every((reqId) => checkedList.contains(reqId));
});

final allCheckedProvider = StateProvider<bool>((ref) => false);
final checkboxStateManagerProvider =
    StateNotifierProvider<CheckboxStateManager, List<int>>((ref) => CheckboxStateManager());
var isRequiredChecked = false;
List<int> requiredIds = [];

final dio = Dio();

Future<List<SignUpTermsModel>> fetchData() async {
  final dataList = await getTermsJoin();
  if (dataList != null) {
    List<SignUpTermsModel> checkList = dataList.map(
      (data) {
        return SignUpTermsModel(
          termsId: data['termsId'] as int,
          type: data['type'] as String,
          requireYn: data['requireYn'] as bool,
          orders: data['orders'] as int,
          title: data['title'] as String,
          contents: data['contents'] as String,
          isDetail: data['isDetail'] as bool,
        );
      },
    ).toList();

    requiredIds = checkList.where((item) => item.requireYn).map((item) => item.termsId).toList();

    return checkList;
  } else {
    return []; // 빈 리스트 반환
  }
}

final dataProvider = FutureProvider<List<SignUpTermsModel>>((ref) => fetchData());

Future<List?> getTermsJoin() async {
  final response = await dio.get(ApiEndpoints.terms_join.value);

  if (response.statusCode == 200) {
    final apiResponse = ApiResponse.fromJson(response.data, (json) {
      return json as List<dynamic>;
    });
    List<dynamic>? dataList = apiResponse.data;
    dataList?.sort((a, b) => a['orders'].compareTo(b['orders']));
    dataList?.remove('orders');
    return dataList;
  }
  return null;
}

class SignupTermsScreen extends ConsumerStatefulWidget {
  const SignupTermsScreen({Key? key}) : super(key: key);

  @override
  _SignupTermsScreenState createState() => _SignupTermsScreenState();
}

class _SignupTermsScreenState extends ConsumerState<SignupTermsScreen> {
  @override
  void initState() {
    super.initState();
    final repository = TermsRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    repository.gerTerms();
    ref.read(dataProvider);
  }

  @override
  Widget build(BuildContext context) {
    final allChecked = ref.watch(allCheckedProvider);
    final checkboxStateManager = ref.watch(checkboxStateManagerProvider);
    final AsyncValue<List<SignUpTermsModel>> dataProviderValue = ref.watch(dataProvider);

    if (dataProviderValue is AsyncLoading) {
      return const Center(child: LoadingRotate());
    } else if (dataProviderValue is AsyncError) {
      return Text('오류 발생: ${dataProviderValue.error}');
    } else if (dataProviderValue is AsyncData<List<SignUpTermsModel>>) {
      final List<SignUpTermsModel>? checkList = dataProviderValue.value;
      if (checkList == null) {
        return const LoadingRotate();
      }

      // "이용약관 전체 동의"
      CheckBoxCustomModel allCheck = CheckBoxCustomModel(
        1,
        "ALL",
        "이용약관 전체 동의",
        false,
        "",
      );

      // 전체 동의 토글
      void toggleCheckAll(bool isChecked) {
        if (isChecked) {
          ref.read(allCheckedProvider.notifier).state = true;
          final termsIds = checkList.map((e) => e.termsId).toList();
          ref.read(checkboxStateManagerProvider.notifier).addAll(termsIds);
        } else {
          ref.read(allCheckedProvider.notifier).state = false;
          ref.read(checkboxStateManagerProvider.notifier).clear();
        }
      }

      // 단일 동의 토글
      void toggleCheck(bool isChecked, int id) {
        final manager = ref.read(checkboxStateManagerProvider.notifier);
        if (isChecked) {
          manager.add(id);
        } else {
          manager.remove(id);
        }

        // 모든 항목 체크 시 전체동의 on
        if (manager.state.length == checkList.length) {
          ref.read(allCheckedProvider.notifier).state = true;
        } else {
          ref.read(allCheckedProvider.notifier).state = false;
        }
      }

      // 필수 항목 모두 체크되었는지
      bool? allCheckRequire() {
        final mandatoryIds =
            checkList.where((item) => item.requireYn).map((item) => item.termsId).toList();
        return mandatoryIds.every((id) => checkboxStateManager.contains(id));
      }

      return Scaffold(
        // 배경을 흰색으로 (스크린샷과 동일)
        backgroundColor: Colors.white,
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "회원가입",
          onBack: () async {
            ref.read(allCheckedProvider.notifier).state = false;
            ref.read(checkboxStateManagerProvider.notifier).clear();
            context.pop();
          },
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              decoration: const BoxDecoration(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 전체 항목(테두리 컨테이너로 감싸기)
                  Container(
                    // 원하는 여백(마진) 추가 가능
                    margin: const EdgeInsets.only(top: 16.0),
                    decoration: BoxDecoration(
                      // 전체 테두리
                      border: Border.all(color: Colors.black12, width: 1.0),
                      // 모서리를 둥글게 처리 (원하면 4.0~8.0 등으로 조정)
                      borderRadius: BorderRadius.circular(5.0),
                      color: Colors.white, // 흰색 배경
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // "이용약관 전체 동의" + 구분선
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.black12, width: 1.0),
                            ),
                          ),
                          child: CheckBoxRowItem(
                            style: PlandarTextStyles.getTextStyle(
                              PlandarTextStyle.body5,
                              white,
                            ),
                            label: allCheck.title,
                            isChecked: allChecked,
                            isLarge: true,
                            onTap: (value) => toggleCheckAll(value),
                          ),
                        ),
                        // 개별 항목
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                          child: Column(
                            children: checkList.map((e) {
                              bool isChecked = checkboxStateManager.contains(e.termsId);
                              return Column(
                                children: [
                                  const Gap(10.0),
                                  CheckBoxRowItem(
                                    style: PlandarTextStyles.getTextStyle(
                                      PlandarTextStyle.body5,
                                      white,
                                    ),
                                    label: e.requireYn ? "[필수] ${e.title}" : "[선택] ${e.title}",
                                    isChecked: isChecked,
                                    isLarge: false,
                                    isDetail: e.isDetail,
                                    onTap: (value) => toggleCheck(value, e.termsId),
                                    onArrowTap: e.isDetail
                                        ? () {
                                            showDialog(
                                              barrierColor: Theme.of(context)
                                                  .colorScheme
                                                  .surface
                                                  .withOpacity(0),
                                              context: context,
                                              builder: (BuildContext context) {
                                                return PopupWrap(
                                                  title: e.title,
                                                  content: e.contents,
                                                );
                                              },
                                            );
                                          }
                                        : null,
                                  ),
                                  const Gap(8.0),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 하단 버튼
                  ButtonContainer(
                    title: "다음",
                    onPress: () {
                      print("여기 찍히나");
                      print(checkboxStateManager);
                      context.pushNamed(
                        signupInfoRouteName,
                        extra: checkboxStateManager,
                      );
                    },
                    disabled: allCheckRequire() == true ? false : true,
                    bottomPadding: 0.0,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return const Text('데이터 없음');
    }
  }
}

// 로직 동일
class CheckboxStateManager extends StateNotifier<List<int>> {
  CheckboxStateManager() : super([]);

  void add(int id) {
    if (!state.contains(id)) {
      state = [...state, id];
    }
  }

  void remove(int id) {
    state = state.where((item) => item != id).toList();
  }

  void addAll(List<int> ids) {
    final Set<int> uniqueIds = {...state, ...ids}; // 중복 제거
    state = uniqueIds.toList();
  }

  void clear() {
    state = [];
  }
}

///
/// 스크린샷처럼 각 항목을 흰 배경/검정 텍스트/원형 체크로 구성한 커스텀 Row
///
class CheckBoxRowItem extends StatelessWidget {
  final String label;
  final bool isChecked;
  final bool isLarge; // 전체동의(true) or 개별 항목(false)
  final bool? isDetail; // 우측 화살표 표시 여부
  final ValueChanged<bool> onTap;
  final VoidCallback? onArrowTap;
  final TextStyle style;

  const CheckBoxRowItem({
    Key? key,
    required this.label,
    required this.isChecked,
    required this.onTap,
    this.isLarge = false,
    this.isDetail,
    this.onArrowTap,
    required this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double iconSize = isLarge ? 24.0 : 20.0;
    final double fontSize = isLarge ? 16.0 : 14.0;

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        // 다크/라이트 모드에 따른 체크박스 아이콘 경로
        final String assetPath = isChecked
            ? 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_circle_active.svg'
            : 'assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/checkbox_circle_inactive.svg';

        // 텍스트 색상도 다크/라이트 모드에 맞게 적용 (예시)

        return InkWell(
          onTap: () => onTap(!isChecked),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 왼쪽: 체크박스 아이콘과 라벨
              Row(
                children: [
                  Semantics(
                    label: isChecked ? "체크박스 활성" : "체크박스 비활성",
                    child: SvgPicture.asset(
                      assetPath,
                      width: iconSize,
                      height: iconSize,
                    ),
                  ),
                  const Gap(10),
                  Text(
                    label,
                    style: style,
                  ),
                ],
              ),
              // 오른쪽: 화살표 (필요시)
              if (isDetail == true && onArrowTap != null)
                GestureDetector(
                  onTap: onArrowTap,
                  child: SvgPicture.asset(
                    mode == ThemeMode.light
                        ? 'assets/icons/light/arrow_s_right.svg'
                        : 'assets/icons/dark/arrow_s_right.svg',
                    width: 20,
                    height: 20,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

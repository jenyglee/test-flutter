import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/popup/popup_wrap.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/terms/repository/terms_repository.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/terms/model/signup_terms_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

late final List<int> requiredIds;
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
  final response = await dio.get(
    ApiEndpoints.terms_join.value,
  );

  if (response.statusCode == 200) {
    final apiResponse = ApiResponse.fromJson(response.data, (json) {
      return json as List<dynamic>;
    });
    List<dynamic>? dataList = apiResponse.data;
    dataList?.sort((a, b) => a['orders'].compareTo(b['orders']));
    // dataList?.remove('orders'); // 이 라인은 삭제하거나 수정해야 할 수도 있습니다.

    return dataList;
  }
  return null;
}

class MoreTermsScreen extends ConsumerStatefulWidget {
  const MoreTermsScreen({Key? key}) : super(key: key);

  @override
  _MoreTermsScreenState createState() => _MoreTermsScreenState();
}

class _MoreTermsScreenState extends ConsumerState<MoreTermsScreen> {
  @override
  void initState() {
    super.initState();
    // FutureProvider는 자동으로 fetchData를 호출하므로 별도의 호출이 필요 없습니다.
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<SignUpTermsModel>> dataProviderValue = ref.watch(dataProvider);

    return dataProviderValue.when(
      loading: () => Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "이용약관 보기",
          onBack: () async {
            context.pop();
          },
        ),
        body: Center(
          child: LoadingRotate(), // 데이터 로딩 중일 때 로딩 인디케이터 표시
        ),
      ),
      error: (err, stack) => Scaffold(
        appBar: Header(
          type: HeaderType.back_with_center_title,
          title: "이용약관 보기",
          onBack: () async {
            context.pop();
          },
        ),
        body: Center(
          child: Text('오류 발생: $err'), // 데이터 로드 중 오류 발생 시 오류 메시지 표시
        ),
      ),
      data: (checkList) {
        if (checkList.isEmpty) {
          return Scaffold(
            appBar: Header(
              type: HeaderType.back_with_center_title,
              title: "이용약관 보기",
              onBack: () async {
                context.pop();
              },
            ),
            body: Center(
              child: LoadingRotate(),
            ),
          );
        } else {
          return ValueListenableBuilder<ThemeMode>(
            valueListenable: CustomThemeMode.themeMode,
            builder: (context, mode, child) {
              return Scaffold(
                appBar: Header(
                  type: HeaderType.back_with_center_title,
                  title: "이용약관 보기",
                  onBack: () async {
                    context.pop();
                  },
                ),
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Gap(30.0),
                            Column(
                              children: checkList.map((e) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 13.0),
                                        child: Text(
                                          e.requireYn == true
                                              ? "(필수) " + e.title
                                              : "(선택) " + e.title,
                                          style: PlandarTextStyles.getTextStyle(
                                              PlandarTextStyle.body4, white),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                          barrierColor: Theme.of(context)
                                              .colorScheme
                                              .surface
                                              .withOpacity(0.0),
                                          context: context,
                                          builder: (BuildContext context) {
                                            return PopupWrap(
                                              title: e.title,
                                              content: e.contents,
                                            );
                                          },
                                        );
                                      },
                                      child: e.isDetail
                                          ? Semantics(
                                              label: "화살표",
                                              child: SvgPicture.asset(
                                                "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_s_right.svg",
                                              ),
                                            )
                                          : SizedBox.shrink(),
                                    ),
                                  ],
                                );
                              }).toList(),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
      },
    );
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/info/card_address.dart';
import 'package:plandar/common/components/info/text_complete.dart';
import 'package:plandar/common/const/colors.dart';

import 'package:plandar/common/const/custom_theme.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/common/style/text_style.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/stores/model/stores_search_model.dart';
import 'package:plandar/stores/repository/stores_repository.dart';

final searchProvider = StateProvider<String>((ref) => "");
final isDataProvider = StateProvider<bool>((ref) => false);
final selectedStoreProvider = StateProvider<int?>((ref) => null);
final selectedStoreNameProvider = StateProvider<String?>((ref) => null);

class SignupPopupAddress extends ConsumerWidget {
  const SignupPopupAddress({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchKeyword = ref.watch(searchProvider);
    final isData = ref.watch(isDataProvider);
    final selectedStore = ref.watch(selectedStoreProvider);
    final selectedStoreName = ref.watch(selectedStoreNameProvider);

    Future<List<StoresSearchModel>> searchStores() async {
      final dio = Dio();
      dio.interceptors.add(CustomInterceptor(storage: storage));
      final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
      try {
        final response = await repository.searchStores2(name: searchKeyword);
        ref.read(isDataProvider.notifier).state = response.data!.isNotEmpty;
        return response.data!;
      } catch (e) {
        print("매장 조회 에러: $e");
        return [];
      }
    }

    void onSelectStore() {
      if (selectedStore == null) {
        return;
      }
      print("selectedStore ${selectedStore}");
      print("selectedStoreName ${selectedStoreName}");

      Navigator.of(context).pop({
        'storeId': selectedStore,
        'name': selectedStoreName,
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchHeader(
                    value: searchKeyword,
                    onChange: (value) {
                      ref.read(searchProvider.notifier).state = value;
                    },
                  ),
                  Gap(20.0),
                  if (searchKeyword.isNotEmpty && isData)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "지점을 선택해 주세요.",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                      ),
                    ),
                  if (searchKeyword.isNotEmpty)
                    Expanded(
                      child: AddressList(
                        future: searchStores(),
                        onSelect: (int id, String name) {
                          ref.read(selectedStoreProvider.notifier).state = id;
                          ref.read(selectedStoreNameProvider.notifier).state = name;
                        },
                      ),
                    ),
                  if (searchKeyword.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "",
                        style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
              child: ButtonContainer(
                title: "선택하기",
                onPress: onSelectStore,
                disabled: selectedStore == null, // 지점이 선택되지 않았을 때 비활성화
              ),
            )
          ],
        ),
      ),
    );
  }
}

class AddressList extends StatefulWidget {
  const AddressList({
    super.key,
    required this.future,
    required this.onSelect,
  });

  final Future<List<StoresSearchModel>> future;
  final void Function(int id, String name) onSelect;

  @override
  State<AddressList> createState() => _AddressList();
}

class _AddressList extends State<AddressList> {
  int? addressValue;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: widget.future,
      builder: (_, AsyncSnapshot<List<StoresSearchModel>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(blue100),
            ),
          );
        }

        if (snapshot.data!.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "검색 결과가 없습니다.\n찾고 있는 결과가 없다면 본사로 문의해 주세요.",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body5),
                textAlign: TextAlign.center,
              ),
              Gap(26.0),
              Text(
                "휴이엠 헤어 : 010-5329-2524",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
                textAlign: TextAlign.center,
              ),
              Gap(9.0),
              Text(
                "로이드밤 헤어 : 010-4946-2523 ",
                style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body1),
                textAlign: TextAlign.center,
              ),
            ],
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView.separated(
            itemBuilder: (_, index) {
              final item = snapshot.data![index];
              bool isSelected = item.storeId == addressValue;
              return CardAddress(
                value: item,
                onSelect: (int id) {
                  setState(() {
                    addressValue = id;
                  });
                  widget.onSelect(id, item.name);
                },
                selected: isSelected,
                disabled: item.registerYn,
              );
            },
            separatorBuilder: (_, index) {
              return Gap(14.0);
            },
            itemCount: snapshot.data!.length,
          ),
        );
      },
    );
  }
}

class SearchHeader extends ConsumerStatefulWidget {
  final void Function(String value) onChange;
  final String value;

  SearchHeader({
    super.key,
    required this.onChange,
    required this.value,
  });

  @override
  ConsumerState<SearchHeader> createState() => _SearchHeader();
}

class _SearchHeader extends ConsumerState<SearchHeader> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref.read(selectedStoreProvider.notifier).state = null);
    Future.microtask(() => ref.read(searchProvider.notifier).state = "");

    controller = TextEditingController(text: "");
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CustomThemeMode.themeMode,
      builder: (context, mode, child) {
        return Padding(
          padding: const EdgeInsets.only(top: 5.0),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 0.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Semantics(
                    label: "뒤로가기",
                    child: Container(
                      width: 56,
                      height: 47,
                      child: SvgPicture.asset(
                          "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/arrow_l_left.svg"),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(width: 1, color: grey600),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          autocorrect: false,
                          decoration: InputDecoration(
                            hintText: "지점명 검색 (지역명 : 부평, 인천 등)",
                            hintStyle:
                                PlandarTextStyles.getTextStyle(PlandarTextStyle.body2, grey600),
                            contentPadding: EdgeInsets.only(bottom: 10.0),
                            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(width: 0)),
                          ),
                          cursorColor: white,
                          style: PlandarTextStyles.getTextStyle(PlandarTextStyle.body2),
                          onChanged: (value) {
                            widget.onChange(value);
                          },
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          controller.clear();
                          widget.onChange("");
                        },
                        child: Semantics(
                          label: "닫기",
                          child: SvgPicture.asset(
                            "assets/icons/dark/close_s_${widget.value.isEmpty ? "inactive" : "active"}.svg",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (controller.text.isNotEmpty) {
                    widget.onChange(controller.text);
                  }
                },
                child: Semantics(
                  label: "검색",
                  child: SvgPicture.asset(
                      "assets/icons/${mode == ThemeMode.light ? "light" : "dark"}/search_s_active.svg"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

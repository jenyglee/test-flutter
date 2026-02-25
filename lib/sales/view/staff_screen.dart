import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:plandar/common/components/button/button_container.dart';
import 'package:plandar/common/components/button/button_toggle.dart';
import 'package:plandar/common/components/popup/popup_basic.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/member/repository/member_repository.dart';
import 'package:plandar/sales/component/card_staff_working.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/config/baseurl.dart';
import 'package:plandar/sales/component/card_staff_resign.dart';
import 'package:plandar/sales/model/sales_list_model.dart';
import 'package:plandar/sales/repository/staff_detail_repository.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/model/button_toggle_model.dart';
import 'package:plandar/store/repository/store_repository.dart';
import 'package:plandar/stores/repository/stores_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/components/info/text_not_access.dart';

final StaffScreenProvider = Provider<StaffScreen>((ref) {
  throw UnimplementedError();
});

final toggleProvider = StateProvider<String>((ref) => "근무중");
var switchValue = false;
final ScrollController controller = ScrollController();

class StaffScreen extends ConsumerStatefulWidget {
  StaffScreen({super.key, pageReload});

  final _StaffScreen _someSfWState = _StaffScreen();

  @override
  ConsumerState<StaffScreen> createState() => _StaffScreen();
  Future<void> pageReload() => _someSfWState.pageReload();

  void didPopNext() {
    loggerNoStack.i("페이지로 돌아옴: 데이터를 갱신합니다.");
    // loadInitialData();
  }
}

class _StaffScreen extends ConsumerState<StaffScreen> {
  String toggleValue = "근무중";
  bool _loadingMore = false;
  final _scrollController = ScrollController();
  int _workerPage = 0;
  int _resignedPage = 0;
  List<SalesItemModel> designerList = [];
  List<SalesItemModel> designerResignList = [];
  bool _isLoading = true;
  bool _hasMoreWorker = true;
  bool _hasMoreResigned = true;

  // 에러 코드 저장 변수 (각 리스트 별)
  String? _designerListErrorCode;
  String? _designerResignListErrorCode;
  bool? isLink; // 상태 추가 (null: 로딩중, true/false: 응답완료)

  Future<void> _getZimusaLink() async {
    try {
      final response = await ref.read(memberRepositoryProvider).zimusaCheck();
      setState(() {
        isLink = response.data!.isLink; // 상태 업데이트
      });
    } on DioException catch (e) {
      print("내 정보 조회 에러 ${e.response!.data["message"]}");
      setState(() {
        isLink = false; // 에러 발생 시 기본값 false 처리
      });
    }
  }

  Future<void> pageReload() async {
    loggerNoStack.i("pageReload 호출됨");
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _getZimusaLink();
    _scrollController.addListener(_onScroll);
    loadInitialData();
    getStoreName();
    getIlbanCheck();
  }

  Future<void> getStoreName() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StoresRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resp = await repository.getMyStoreName();
      loggerNoStack.f("스토어 이름 조회 성공: ${resp.data?.name}");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(CURRENT_STORE, resp.data?.name ?? "");
      final test = prefs.getString(CURRENT_STORE);
      loggerNoStack.f("저장된 이름은??: $test");
      await ref.read(loginChangeProvider.notifier).updateStoreName(resp.data?.name ?? "");
    } on DioException catch (e) {
      print("스토어 이름 조회 에러: ${e.response!.data["message"]}");
    }
  }

  Future<void> getIlbanCheck() async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = MemberRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resp = await repository.isLinkedOwnerStore();
      loggerNoStack.f("일반권한 여부 확인: ${resp.data?.isLink}");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool(ILBAN_CHECKING, resp.data?.isLink ?? false);
      final test = prefs.getBool(ILBAN_CHECKING);
      loggerNoStack.f("일반권한여부 확인 $test");
      await ref.read(loginChangeProvider.notifier).updateIlban(resp.data?.isLink ?? false);
    } on DioException catch (e) {
      print("스토어 이름 조회 에러: ${e.response!.data["message"]}");
    }
  }

  Future<void> loadInitialData() async {
    setState(() {
      _isLoading = true;
      // 초기 에러 코드 초기화
      _designerListErrorCode = null;
      _designerResignListErrorCode = null;
    });
    final initialData = await getDesignerList();
    final initialResignData = await getDesignerResignList();
    setState(() {
      designerList = initialData;
      designerResignList = initialResignData;
      _isLoading = false;
    });
  }

  Future<void> toggleValueChange(String value) async {
    setState(() {
      toggleValue = value;
    });
  }

  void _showResignRequestPopup(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return PopupBasic(
          title: "연동 해지 요청",
          content: "스태프 회원의 상태를 확인해주세요.",
          buttonTextFirst: "확인",
          onPressFirst: () {
            context.pop();
          },
        );
      },
    );
  }

  Future<List<SalesItemModel>> getDesignerList({int page = 0}) async {
    loggerNoStack.w("탭 변경시 호출되나요?");
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StaffSalesDetailRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.designerList(page: page);
      bool hasResignRequest = false;
      response.data?.contents.forEach((item) {
        if (item.hasRequestResign == true) {
          hasResignRequest = true;
        }
      });
      if (hasResignRequest) {
        _showResignRequestPopup(context);
      }
      return response.data?.contents ?? [];
    } on DioException catch (e) {
      String errorCode = e.response!.data["code"];
      loggerNoStack.e("게시글 조회 에러: ${e.response!.data["message"]}");
      loggerNoStack.e("에러코드: $errorCode");
      setState(() {
        _designerListErrorCode = errorCode;
      });
      return [];
    }
  }

  Future<List<SalesItemModel>> getDesignerResignList({int page = 0}) async {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = StaffSalesDetailRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final response = await repository.designerResignList(page: page);
      return response.data?.contents ?? [];
    } on DioException catch (e) {
      String errorCode = e.response!.data["code"];
      loggerNoStack.e("게시글 조회 에러: ${e.response!.data["message"]}");
      loggerNoStack.e("에러코드: $errorCode");
      setState(() {
        _designerResignListErrorCode = errorCode;
      });
      return [];
    }
  }

  void _onScroll() {
    if (!_loadingMore &&
        _scrollController.offset > _scrollController.position.maxScrollExtent - 400) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    // 무한 로딩 방지
    if (_loadingMore) return;
    if (toggleValue == "근무중" && !_hasMoreWorker) return;
    if (toggleValue == "퇴사자" && !_hasMoreResigned) return;

    setState(() {
      _loadingMore = true;
    });

    try {
      if (toggleValue == "근무중") {
        final newPage = _workerPage + 1;
        final moreData = await getDesignerList(page: newPage);
        if (moreData.isEmpty) {
          setState(() {
            _hasMoreWorker = false; // 더 이상 데이터 없음
          });
        } else {
          setState(() {
            _workerPage = newPage;
            designerList.addAll(moreData);
          });
        }
      } else {
        final newPage = _resignedPage + 1;
        final moreData = await getDesignerResignList(page: newPage);
        if (moreData.isEmpty) {
          setState(() {
            _hasMoreResigned = false; // 더 이상 데이터 없음
          });
        } else {
          setState(() {
            _resignedPage = newPage;
            designerResignList.addAll(moreData);
          });
        }
      }
    } catch (e) {
      print("Error loading more data: $e");
    } finally {
      setState(() {
        _loadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<ButtonToggleModel> buttonToggles = [
      ButtonToggleModel(0, "근무중"),
      ButtonToggleModel(1, "퇴사자"),
    ];

    void moveDetail(
      int id,
      String role,
      String userName,
      String hasRequestResign,
      int index,
      int? memberStoreId,
      String? memberStatus,
    ) async {
      // 여기가 핵심
      if (memberStatus == "ME") {
        // 본인 상세
        final result = await context.pushNamed(
          staffDetailMeRouteName, // "본인 상세"에 대응되는 라우트 이름
          queryParameters: {
            "id": id.toString(),
            "role": role,
            "userName": userName,
            "hasRequestResign": hasRequestResign,
            "index": index.toString(),
            "memberStoreId": memberStoreId.toString(),
            // memberStatus 안 넘겨도 됨(어차피 ME 화면)
          },
        );
        if (result == 'refresh') {
          await loadInitialData();
        }
      } else {
        // 타인 상세
        final result = await context.pushNamed(
          staffDetailOtherRouteName, // "타인 상세"에 대응되는 라우트 이름
          queryParameters: {
            "id": id.toString(),
            "role": role,
            "userName": userName,
            "hasRequestResign": hasRequestResign,
            "index": index.toString(),
            "memberStoreId": memberStoreId.toString(),
            "memberStatus": memberStatus ?? "",
          },
        );
        if (result == 'refresh') {
          await loadInitialData();
        }
      }
    }

    return Scaffold(
      body: Stack(
        children: [
          if (_isLoading) Container(),
          Column(
            children: [
              Gap(10.0),
              _TopComp(list: buttonToggles),
              Gap(20.0),
              if (!_isLoading && toggleValue == "근무중")
                Expanded(child: _WorkComp(detail: moveDetail)),
              if (!_isLoading && toggleValue == "퇴사자")
                Expanded(child: _ResignComp(detail: moveDetail)),
            ],
          ),
          if (_loadingMore) LoadingRotate(),
        ],
      ),
      floatingActionButton: isLink == true
          ? Semantics(
              child: FloatingActionButton(
                onPressed: () async {
                  context.pushNamed(zimusaRouteName, queryParameters: {
                    "zimusaLoginType": "normal",
                  });
                },
                shape: const CircleBorder(),
                backgroundColor: Colors.transparent,
                child: Semantics(
                  label: "지무사",
                  child: Lottie.asset(
                    width: 70,
                    height: 70,
                    'assets/animations/btn_zimusa_third.json',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            )
          : null, // false 또는 null이면 버튼을 표시하지 않음
    );
  }

  Widget _TopComp({required list}) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0),
      child: ButtonToggle(
        type: ButtonToggleType.contain,
        tabList: list,
        onPress: (String value) async {
          setState(() {
            toggleValue = value;
            _isLoading = true;
          });
          if (toggleValue == "근무중") {
            final data = await getDesignerList();
            setState(() {
              designerList = data;
              _isLoading = false;
            });
          } else {
            final data = await getDesignerResignList();
            setState(() {
              designerResignList = data;
              _isLoading = false;
            });
          }
        },
        value: toggleValue,
      ),
    );
  }

  // _WorkComp Expanded 제거한 버전
  // 여기서 근무중인 사람들 상세로 들어감
  Widget _WorkComp({required Function(int, String, String, String, int, int?, String?) detail}) {
    if (designerList.isEmpty) {
      // 에러 코드가 M034이면 특정 메시지, 아니면 기본 메시지 표시
      String message = (_designerListErrorCode == "M034")
          ? "페이지에 대한 접근 권한이 없습니다.\n지점 연동 후 서비스 이용이 가능합니다."
          : "등록된 정보가 없습니다.";
      return Center(child: TextNotAccess(message: message));
    }
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      controller: _scrollController,
      itemCount: designerList.length,
      itemBuilder: (context, index) {
        final model = designerList[index];
        return GestureDetector(
          onTap: () {
            detail(
              model.memberId,
              model.role,
              model.name,
              model.hasRequestResign.toString(),
              index,
              model.memberStoreId,
              model.memberStatus,
            );
          },
          child: CardStaffWorking(
            onPress: detail,
            value: model,
            index: index,
            type: CardStaffWorkingType.subOwner,
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const Gap(5.0);
      },
    );
  }

  // _ResignComp Expanded 제거한 버전
  Widget _ResignComp({required Function(int, String, String, String, int, int?, String?) detail}) {
    if (designerResignList.isEmpty) {
      String message = (_designerResignListErrorCode == "M034")
          ? "페이지에 대한 접근 권한이 없습니다.\n지점 연동 후 서비스 이용이 가능합니다."
          : "등록된 정보가 없습니다.";
      return TextNotAccess(message: message);
    }
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      controller: _scrollController,
      itemCount: designerResignList.length,
      itemBuilder: (context, index) {
        final model = designerResignList[index];
        return GestureDetector(
          onTap: () {
            detail(
              model.memberId,
              model.role,
              model.name,
              model.hasRequestResign.toString(),
              index,
              model.memberStoreId,
              model.memberStatus,
            );
          },
          child: CardStaffResign(
            onPress: detail,
            value: model,
            index: index,
            type: CardStaffResignType.subOwner,
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const Gap(5.0);
      },
    );
  }
}

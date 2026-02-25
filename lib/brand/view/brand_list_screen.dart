import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:plandar/brand/component/brand_card.dart';
import 'package:plandar/brand/model/brand_model.dart';
import 'package:plandar/brand/repository/brand_repository.dart';
import 'package:plandar/common/components/info/loading_rotate.dart';
import 'package:plandar/common/components/info/text_not_found.dart';
import 'package:plandar/common/const/colors.dart';
import 'package:plandar/common/const/data.dart';
import 'package:plandar/common/const/router.dart';
import 'package:plandar/common/dio/dio.dart';
import 'package:plandar/common/layout/header.dart';
import 'package:plandar/common/logging/logger.dart';
import 'package:plandar/common/network/api_router.dart';
import 'package:plandar/config/baseurl.dart';

class BrandListScreen extends ConsumerStatefulWidget {
  const BrandListScreen({super.key});

  @override
  ConsumerState<BrandListScreen> createState() => _BrandListScreenState();
}

class _BrandListScreenState extends ConsumerState<BrandListScreen> {
  late Future<BrandModel?> _brandFuture;

  @override
  void initState() {
    super.initState();
    loggerNoStack.f("BrandListScreen initState 실행");
    _brandFuture = getBrandInfo();
  }

  Future<BrandModel?> getBrandInfo() async {
    loggerNoStack.f("getBrandInfo api 실행");
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor(storage: storage));
    final repository = BrandRepository(dio, baseUrl: BaseUrlConstants.baseUrl);
    try {
      final resBrandInfo = await repository.getBrandInfo(page: 0);
      final brandInfo = resBrandInfo.data;
      loggerNoStack.i(brandInfo);
      loggerNoStack.w(brandInfo);
      return brandInfo;
    } on DioException catch (e) {
      print("브랜드 조회 에러: ${e.response!.data["message"]}");
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        type: HeaderType.back_with_center_title,
        title: "브랜드 정보",
        onBack: () async {
          context.pop();
        },
      ),
      body: SafeArea(
        child: FutureBuilder<BrandModel?>(
          future: _brandFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Container();
              // return LoadingRotate();
            }
            if (snapshot.hasError) {
              return Center(child: TextNotFound(value: '에러가 발생했습니다. 관리자에 문의 부탁드립니다.'));
            }

            if (snapshot.hasData) {
              final brandList = snapshot.data!.contents;
              return ListView.builder(
                itemCount: brandList.length,
                itemBuilder: (context, index) {
                  final brandInfo = brandList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5.0),
                    child: BrandCard(
                      value: brandInfo!,
                      onPress: (int id) {
                        loggerNoStack.i("클릭시의 아이디 : $id");
                        context.push(
                          context.namedLocation(
                            brandDetailRouteName,
                            pathParameters: {
                              'brandId': id.toString(),
                            },
                            queryParameters: {
                              'representationImage': brandInfo.representationImage,
                              'logoImage': brandInfo.logoImage,
                              'representationColor': brandInfo.representationColor,
                              'contents': brandInfo.contents,
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            } else {
              return Center(child: Text("브랜드 정보가 없습니다."));
            }
          },
        ),
      ),
    );
  }
}

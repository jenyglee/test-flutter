import 'package:dio/dio.dart';
import 'package:plandar/terms/model/terms_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'terms_repository.g.dart';

@RestApi()
abstract class TermsRepository {
  factory TermsRepository(Dio dio, {String baseUrl}) = _TermsRepository;

  /*
   * 회원가입 약관 내용 조회
   **/
  @GET("/api/v1/terms/join")
  Future<ApiResponse<List<TermsModel>>> gerTerms();
}

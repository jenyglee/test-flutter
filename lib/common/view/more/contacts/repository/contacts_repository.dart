import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/common/network/api_response_paging.dart';
import 'package:plandar/common/view/more/contacts/model/contacts_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'contacts_repository.g.dart';

@RestApi()
abstract class ContactsRepository {
  factory ContactsRepository(Dio dio, {String baseUrl}) = _ContactsRepository;

  /*
   * 연락처 데이터
   **/
  @GET("/api/v1/department-contact")
  @Headers({'accessToken': "true"})
  Future<ApiResponsePaging<ContactsModel>> getContacts({
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });
}

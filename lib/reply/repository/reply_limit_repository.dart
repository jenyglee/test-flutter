import 'package:dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:plandar/reply/model/reply_limit_model.dart';
import 'package:retrofit/retrofit.dart';

part 'reply_limit_repository.g.dart';

@RestApi()
abstract class ReplyLimitRepository {
  factory ReplyLimitRepository(Dio dio, {String baseUrl}) = _ReplyLimitRepository;

  /*
   * 댓글 신고 누적 갯수 서비스 이용 제한 팝업
   **/
  @GET("/api/v1/reply/popup/limit")
  Future<ApiResponse<ReplyLimitModel>> getReplyPopupLimit();
}

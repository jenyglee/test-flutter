import 'package:dio/dio.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:plandar/qr_code/model/qr_designer.dart';
import 'package:plandar/reply/model/accusation_contents.dart';
import 'package:plandar/reply/model/comment_replies_model.dart';
import 'package:plandar/reply/model/comment_submit_model.dart';
import 'package:plandar/reply/model/reply_model.dart';
import 'package:plandar/reply/model/submit_comment.dart';
import 'package:retrofit/retrofit.dart';

part 'reply_repository.g.dart';

enum COMMENT_TYPE { NEW, POPULARITY }

extension CommentTypeExtension on COMMENT_TYPE {
  String get value {
    switch (this) {
      case COMMENT_TYPE.NEW:
        return 'NEW';
      case COMMENT_TYPE.POPULARITY:
        return 'POPULARITY';
    }
  }
}

@RestApi()
abstract class ReplyRepository {
  factory ReplyRepository(Dio dio, {String baseUrl}) = _ReplyRepository;

  /*
   * 대댓글 조회
   **/
  @GET("/api/v1/{noticeId}/reply/{replyId}")
  Future<ApiResponse<QrDesigner>> fetchReply({
    @Query("encryptDesignerId") required String encryptDesignerId,
  });

  /*
   * 댓글/대댓글 수정
   **/
  @PUT("/api/v1/{noticeId}/reply/{replyId}")
  Future<ApiResponse> modifyReply({
    @Path("noticeId") required int noticeId,
    @Path("replyId") required int replyId,
    @Body() required SubmitComment body,
  });

  /*
   * 댓글/대댓글 삭제
   **/
  @DELETE("/api/v1/{noticeId}/reply/{replyId}")
  Future<ApiResponse> deleteReply({
    @Path("noticeId") required int noticeId,
    @Path("replyId") required int replyId,
  });

  /*
   * 댓글/대댓글 신고 하기
   **/
  @PUT("/api/v1/{noticeId}/reply/{replyId}/accusation")
  Future<ApiResponse> reportReply({
    @Path("noticeId") required int noticeId,
    @Path("replyId") required int replyId,
    @Body() required AccusationContents body,
  });

  /*
   * 댓글 조회
   **/
  @GET("/api/v1/{noticeId}/reply")
  Future<ApiResponse<ReplyModel>> fetchReplyList({
    @Path("noticeId") required String noticeId,
    @Query("type") required String type,
    @Query("page") required String page,
  });

  /*
   * 대댓글 리스트 조회
   **/
  @GET("/api/v1/{noticeId}/reply/{replyId}")
  Future<CommentRepliesModel> fetchCommentRepliesList({
    @Path("noticeId") required String noticeId,
    @Path("replyId") required String replyId,
    @Query("page") required String page,
  });

  @POST("/api/v2/{noticeId}/reply")
  Future<ApiResponse<CommentSubmitModel>> submitComment({
    @Path("noticeId") required String noticeId,
    @Body() required SubmitComment body,
  });

  /*
   * 댓글/대댓글 등록
   **/
  // @POST("/api/v1/{noticeId}/reply")
  // Future<ApiResponse<CommentSubmitModel>> submitComment({
  //   @Path("noticeId") required String noticeId,
  //   @Body() required SubmitComment body,
  // });

  /*
   * 댓글/대댓글 신고 내용 조회
   **/
  @GET("/api/v1/reply/accusation/contents")
  Future<ApiResponse<QrDesigner>> fetchReplyAccusation({
    @Query("encryptDesignerId") required String encryptDesignerId,
  });
}

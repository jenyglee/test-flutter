import 'package:dio/dio.dart' hide Headers;
import 'package:plandar/notification/model/notification_check_model.dart';
import 'package:plandar/notification/model/notification_model.dart';
import 'package:plandar/common/network/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'notification_repository.g.dart';

@RestApi()
abstract class NotificationRepository {
  factory NotificationRepository(Dio dio, {String baseUrl}) = _NotificationRepository;

  /*
   * 알림 전체 조회
   **/
  @GET("/api/v1/notifications")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NotificationModel>> getNotifications({
    @Query("page") required int page, // 페이지 넘버 (0부터)
  });

  /*
   * 알림 조회 여부변경
   **/
  @PUT("/api/v1/notifications/{id}")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NotificationModel>> putReadNotifications({
    @Path("id") required int memberPushNotificationId, // 페이지 넘버 (0부터)
  });

  /*
   * 안 읽은 알림 존재 여부 조회
   **/
  @GET("/api/v1/notifications/check")
  @Headers({'accessToken': "true"})
  Future<ApiResponse<NotificationCheckModel>> getCheckNotifications();
}

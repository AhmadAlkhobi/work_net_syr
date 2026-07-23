
import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/data/models/common_response.dart';
import 'package:e_commerce/core/data/models/notification_model.dart';
import 'package:e_commerce/core/data/network/network_config.dart';
import 'package:e_commerce/core/utils/network_util.dart';

import '../../enums/request_type.dart';

class NotificationRepository {

  Future<Either<String, String>> toggleNotifications(
      {required bool enabled}) async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/user/notifications',
        body: {"enabled": enabled},
        headers:
            NetworkConfig.getHeaders(type: RequestType.POST, needAuth: true),
      );
      if (response['statusCode'].toString().startsWith('2')) {
        return Right(response['message'] ?? 'تم تحديث الحالة بنجاح');
      } else {
        return Left(response['message'] ?? 'حدث خطأ ما');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<NotificationModel>>> getAllNotifications() async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/v1/notifications',
        headers:
            NetworkConfig.getHeaders(type: RequestType.GET, needAuth: true),
      );
      CommonResponse<List<dynamic>> commonResponse =
          CommonResponse.fromJson(response);
      if (commonResponse.getStatus) {
        List<NotificationModel> notifications = [];
        if (commonResponse.data != null) {
          notifications = commonResponse.data!
              .map((item) => NotificationModel.fromJson(item))
              .toList();
        }
        return Right(notifications);
      } else {
        return Left(commonResponse.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> markAllAsRead() async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/v1/notifications/mark-all-read',
        headers:
            NetworkConfig.getHeaders(type: RequestType.POST, needAuth: true),
      );
      if (response['statusCode'].toString().startsWith('2')) {
        return Right(response['message'] ?? 'تم تحديد الكل كمقروء');
      } else {
        return Left(response['message'] ?? 'حدث خطأ ما');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, String>> deleteAllNotifications() async {
    try {
      final response = await NetworkUtil.sendRequest(
        type: RequestType.DELETE,
        route: 'api/v1/notifications',
        headers:
            NetworkConfig.getHeaders(type: RequestType.DELETE, needAuth: true),
      );
      if (response['statusCode'].toString().startsWith('2')) {
        return Right(response['message'] ?? 'تم الحذف بنجاح');
      } else {
        return Left(response['message'] ?? 'حدث خطأ ما');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}

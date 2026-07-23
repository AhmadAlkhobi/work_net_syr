
import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart';

import '../../../core/data/models/notification_model.dart';
import '../../../core/data/repository/notification_repository.dart';

class NotificationsController extends GetxController {
  final NotificationRepository _notificationRepository =
      NotificationRepository();

  RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  RxBool isLoading = true.obs;
  RxBool hasError = false.obs;

  RxBool isActionInProgress = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {

    if (notifications.isEmpty) {
      isLoading.value = true;
    }
    hasError.value = false;

    final result = await _notificationRepository.getAllNotifications();

    isLoading.value = false;

    result.fold((errorMessage) {
      BotToast.showText(text: "فشل: $errorMessage");
      hasError.value = true;
    }, (notificationList) {

      notificationList.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      notifications.assignAll(notificationList);
    });
  }

  Future<void> markAllAsRead() async {
    if (isActionInProgress.value) return;

    isActionInProgress.value = true;
    final result = await _notificationRepository.markAllAsRead();
    isActionInProgress.value = false;

    result.fold((l) => BotToast.showText(text: "فشل: $l"), (r) {
      BotToast.showText(text: r);

      fetchNotifications();
    });
  }

  Future<void> deleteAll() async {
    if (isActionInProgress.value) return;

    isActionInProgress.value = true;
    final result = await _notificationRepository.deleteAllNotifications();
    isActionInProgress.value = false;

    result.fold((l) => BotToast.showText(text: "فشل: $l"), (r) {
      BotToast.showText(text: r);
      notifications.clear();
    });
  }
}

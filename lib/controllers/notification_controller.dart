// ignore_for_file: unused_local_variable, unnecessary_null_comparison, unnecessary_overrides

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/models/notification_history_model.dart';
import 'package:scott_graphql_package/src/services/notification_history_service.dart';

class NotificationController extends GetxController {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  NotificationHistoryService? notificationHistoryRepo;
  var notificationCount = 0.obs;

  @override
  void onInit() {
    notificationHistoryRepo = NotificationHistoryService();
    getNotificationCount();
    super.onInit();
  }

  Future<String?> checkPermissionAndGetToken() async {
    NotificationSettings settings = await _firebaseMessaging
        .getNotificationSettings();
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      var token = await _firebaseMessaging.getToken();
      return token;
    } else {
      return null;
    }
  }

  Future updateNotificationHistoryStatus(notifcaitonId, status) async {
    var result = await notificationHistoryRepo!.updateNotificationHistoryStatus(
      notifcaitonId,
      status,
    );
    getNotificationCount();
  }

  Future updateRecentNotificationStatus(status) async {
    var result = await notificationHistoryRepo!.updateRecentNotificationStatus(
      status,
    );
    getNotificationCount();
  }

  Future getNotificationCount() async {
    var userId = GetStorage().read('utoken');
    if (userId != null) {
      var apiResult = await notificationHistoryRepo!
          .getUnreadNotificationCount();
      var result = apiResult.data;
      if (result != null) {
        var response = notificationCountVMFromJson(result);
        notificationCount.value = response.count!;
      }
    } else {
      notificationCount.value = 0;
    }
  }

  onLogout() {
    notificationCount.value = 0;
  }

  @override
  void onClose() {
    super.onClose();
  }
}

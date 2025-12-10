import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/cart_count_controller.dart';
import 'package:scott_mobile_app/controllers/notification_controller.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';

class CommonController extends GetxController {
  var imageSliderCurrentPageIndex = 0.obs;
  var imageCarouselCurrentPageIndex = 0.obs;
  var pageIndex = 0.obs;
  var previousPage = 0.obs;
  final _countController = Get.find<CartCountController>();
  final _notificationController = Get.find<NotificationController>();
  UserService? userService;

  @override
  void onInit() {
    userService = UserService();
    super.onInit();
  }

  imageSliderPageChanges(pageIndex) {
    imageSliderCurrentPageIndex.value = pageIndex;
  }

  imageCarouselPageChanges(pageIndex) {
    imageCarouselCurrentPageIndex.value = pageIndex;
  }

  Future logOut({page = 'home', message = 'Logged out successfully.'}) async {
    GetStorage().remove('utoken');
    GetStorage().remove('cartId');
    GetStorage().remove('customerId');
    GetStorage().remove('wishlist');
    _countController.onLogout();
    _notificationController.onLogout();
    userService!.updateNotificationTokenForMobile(null);
    if (page == 'login') {
      Get.offAndToNamed('/login', arguments: {"path": "/home"});
    } else {
      Get.offAndToNamed('/home');
    }
  }

  @override
  void onClose() {
    imageSliderCurrentPageIndex.close();
    imageCarouselCurrentPageIndex.close();
    pageIndex.close();
    previousPage.close();
    super.onClose();
  }
}

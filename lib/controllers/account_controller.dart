// ignore_for_file: invalid_use_of_protected_member, prefer_typing_uninitialized_variables

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/common_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/user_model.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';

class AccountController extends GetxController with BaseController {
  UserService? userService;
  var userId;
  var isLoading = false.obs;
  var cartBagCount = 0.obs;
  var isLoggedIn = false.obs;
  var pageIndex = 0.obs;
  var phoneNumber;
  var userProfile = UserDetailsVM(
    sId: "",
    altIsdCode: 0,
    altMobileNumber: "",
    companyName: "",
    userTypeName: "",
    userType: "",
    contactName: "",
    numberOfAddresses: 0,
    numberOfOrders: 0,
    emailId: "",
    firstName: "",
    gstNumber: "",
    metafields: null,
    isdCode: 0,
    lastName: "",
    mobileNumber: "",
  ).obs;
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  final themeController = Get.find<ThemeController>();
  var isRewards = false.obs;
  final commonController = Get.find<CommonController>();

  @override
  void onInit() {
    userId = GetStorage().read('utoken');
    userService = UserService();
    getTemplate();
    if (userId != null) {
      getProfile(userId);
    }
    super.onInit();
  }

  void onTabTapped(int index) {
    pageIndex.value = index;
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'my-account',
    );
    isTemplateLoading.value = false;
  }

  Future logOut() async {
    commonController.logOut();
    // GetStorage().remove('utoken');
    // GetStorage().remove('customerId');
    // GetStorage().remove('wishlist');
    // CommonHelper.showSnackBarAddToBag("Logged out successfully. ");
    // _countController.onLogout();
    // _notificationController.onLogout();
    // commonWishlistController.clearAllWishlist();
    // Get.offAndToNamed('/home');
  }

  Future getProfile(String id) async {
    isLoading.value = true;
    var apiResult = await userService!.getUserDetail();
    var result = apiResult.data;
    if (result != null) {
      userProfile.value = userDetailsVMFromJson(result);
      var mobile = userProfile.value.mobileNumber;
      if (mobile != null) {
        if (mobile.startsWith("+91")) {
          mobile = mobile.substring(3);
        }
        if (mobile.length == 10 && int.tryParse(mobile) != null) {
          phoneNumber = mobile;
        } else {}
      }
    }
    isLoading.value = false;
    // print("phoneNumber: -->>>! $phoneNumber");
  }

  Future updateProfilePage(type) async {
    var result = await Get.toNamed(
      '/updateProfile',
      arguments: [userProfile.value, type],
    );
    if (result != null && result == true) {
      getProfile(userId);
    }
  }

  getCustomerId() {
    var customerId = GetStorage().read('customerId');
    if (customerId != null) {
      var splittedData = customerId.split('/');
      return splittedData.last;
    } else {
      return null;
    }
  }

  @override
  void onClose() {
    isLoading.close();
    cartBagCount.close();
    isLoggedIn.close();
    pageIndex.close();
    userProfile.close();
    template.close();
    isTemplateLoading.close();
    isRewards.close();
    super.onClose();
  }
}

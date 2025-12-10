// ignore_for_file: invalid_use_of_protected_member, sdk_version_since, unnecessary_new, unnecessary_overrides

import 'dart:async';

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_graphql_package/src/services/order_setting_service.dart';
import 'package:scott_mobile_app/models/order_setting.model.dart';

class OrderSettingController extends GetxController with BaseController {
  OrderSettingService? orderSettingRepo;
  var orderSetting = new OrderSettingVM(
    orderType: null,
    userType: null,
    isProposal: null,
  ).obs;
  var accountButtons = [
    {'label': 'Your Booking', 'action': '/bookingList'},
    {'label': 'Your Orders', 'action': '/orderList'},
    {'label': 'Your Address', 'action': '/myAddress'},
    {'label': 'Your Profile', 'action': '/myProfile'},
    {'label': 'Your Wish List', 'action': '/myWishlist'},
  ].obs;
  @override
  void onInit() {
    orderSettingRepo = OrderSettingService();
    getSingleOrderDetail();
    super.onInit();
  }

  Future getSingleOrderDetail() async {
    var apiResult = await orderSettingRepo!.getOrderSetting();
    var result = apiResult.data;
    print('final result ${result} ${apiResult.isSuccess}');
    if (result != null) {
      orderSetting.value = orderSettingVMFromJson(result);
      if (orderSetting.value.orderType == 'booking') {
        accountButtons.value = [
          {'label': 'Your Booking', 'action': '/bookingList'},
          {'label': 'Your Address', 'action': '/myAddress'},
          {'label': 'Your Profile', 'action': '/myProfile'},
          {'label': 'Your Wish List', 'action': '/myWishlist'},
        ];
      } else if (orderSetting.value.orderType == 'booking-and-order') {
        accountButtons.value = [
          {'label': 'Your Booking', 'action': '/bookingList'},
          {'label': 'Your Orders', 'action': '/orderList'},
          {'label': 'Your Address', 'action': '/myAddress'},
          {'label': 'Your Profile', 'action': '/myProfile'},
          {'label': 'Your Wish List', 'action': '/myWishlist'},
        ];
      } else if (orderSetting.value.orderType == 'order') {
        accountButtons.value = [
          {'label': 'Your Orders', 'action': '/orderList'},
          {'label': 'Your Address', 'action': '/myAddress'},
          {'label': 'Your Profile', 'action': '/myProfile'},
          {'label': 'Your Wish List', 'action': '/myWishlist'},
        ];
      }
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}

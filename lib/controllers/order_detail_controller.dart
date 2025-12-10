// ignore_for_file: invalid_use_of_protected_member, sdk_version_since, unnecessary_null_comparison, unnecessary_new, unnecessary_overrides

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/order_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:scott_graphql_package/src/services/order_service.dart';

class OrderDetailController extends GetxController with BaseController {
  OrderService? orderService;
  bool allLoaded = false;
  var isLoading = false.obs;
  var isProgress = false.obs;
  var orderId = '';
  var orderDetail = new MyOrderDetailVM(
    sId: null,
    billingAddress: null,
    shippingAddress: null,
    user: null,
    price: null,
    status: null,
    statusUrl: null,
    orderNumber: null,
    orderNo: null,
    creationDate: null,
    products: [],
  ).obs;
  var pageLimit = 20;
  var pageIndex = 1;
  var template = {}.obs;
  TextEditingController? reasonController;

  var isTemplateLoading = false.obs;
  final themeController = Get.find<ThemeController>();
  @override
  void onInit() {
    orderService = OrderService();
    reasonController = TextEditingController(text: '');
    getTemplate();
    var arguments = Get.arguments;
    if (arguments != null) {
      orderId = arguments['id'];
      getSingleOrderDetail();
    }
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'order-detail',
    );
    isTemplateLoading.value = false;
  }

  Future getSingleOrderDetail() async {
    isLoading.value = true;
    var apiResult = await orderService!.getSingleOrderDetail(orderId);
    var result = apiResult.data;
    isLoading.value = false;
    if (result != null) {
      orderDetail.value = myOrderDetailVMFromJson(result);
    }
  }

  Future<Null> refreshPage() async {
    isLoading.value = true;
    allLoaded = false;
    // orderDetail.value = '';
    pageIndex = 1;
    await Future.wait([getSingleOrderDetail()]);
    if (orderDetail != null) {
      // orderDetail.addAll(newData);
      orderDetail.refresh();
      pageIndex += 1;
    }
    isLoading.value = false;
  }

  Future downloadInvoice() async {}

  Future downloadPDF(String url, String filename) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  Future cancelOrder() async {
    showLoading("Loading...");
    var apiResult = await orderService!.cancelOrder(
      orderId,
      reasonController!.text,
    );
    var result = apiResult.data;
    if (result != null) {
      var message = result['message'];
      if (message != null) {
        getSingleOrderDetail();
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
        );
      }
    }
    hideLoading();
  }

  @override
  void onClose() {
    super.onClose();
  }
}

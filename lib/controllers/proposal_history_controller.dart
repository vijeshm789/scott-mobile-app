// ignore_for_file: invalid_use_of_protected_member, unnecessary_this, unnecessary_overrides

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/order_model.dart';
import 'package:scott_graphql_package/src/services/proposal_service.dart';
import 'package:scott_mobile_app/models/proposal_model.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class ProposalHistoryController extends GetxController with BaseController {
  ProposalService? proposalService;
  var orderList = [].obs;
  var pageIndex = 1;
  var pageLimit = 20;
  var isLoading = false.obs;
  bool allLoaded = false;
  var newData = [];
  var loading = false.obs;
  var order = MyOrdersVM(orderData: [], count: 0, totalPages: 0).obs;
  final ScrollController scrollController = ScrollController();
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  final themeController = Get.find<ThemeController>();
  @override
  void onInit() {
    proposalService = ProposalService();
    getTemplate();
    initialLoad();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent &&
          !loading.value) {
        paginationFetch();
      }
    });
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'proposal-history',
    );
    isTemplateLoading.value = false;
  }

  paginationFetch() async {
    if (allLoaded) {
      return;
    }

    loading.value = true;

    await Future.wait([getProposalList(pageIndex, pageLimit)]);

    if (newData.isNotEmpty) {
      orderList.addAll(newData);
      orderList.refresh();
      pageIndex += 1;
    }
    loading.value = false;
    allLoaded = newData.isEmpty;
  }

  Future initialLoad() async {
    this.isLoading.value = true;
    await Future.wait([getProposalList(pageIndex, pageLimit)]);
    if (newData.isNotEmpty) {
      orderList.addAll(newData);
      orderList.refresh();
      pageIndex += 1;
    }
    this.isLoading.value = false;
  }

  Future<Null> refreshPage() async {
    isLoading.value = true;
    allLoaded = false;
    orderList.value = [];
    pageIndex = 1;
    await Future.wait([getProposalList(pageIndex, pageLimit)]);
    if (newData.isNotEmpty) {
      orderList.addAll(newData);
      orderList.refresh();
      pageIndex += 1;
    }
    isLoading.value = false;
  }

  snackMessage(String message) {
    Get.snackbar(
      "",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: Colors.white,
      maxWidth: SizeConfig.screenWidth,
      borderRadius: 0,
      titleText: Container(),
      snackStyle: SnackStyle.FLOATING,
      // padding: EdgeInsets.all(kDefaultPadding / 2),
      // margin: EdgeInsets.all(0)
      padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
    );
  }

  Future<Null> refreshOrderList() async {}

  Future getProposalList(pageNo, limit) async {
    var apiResult = await proposalService!.getProposalListByUser(pageNo, limit);
    var result = apiResult.data;
    if (result != null) {
      var orderData = myProposalVMFromJson(result);
      newData = orderData.bookingData;
    } else {
      newData = [];
    }
    // refreshPage();
  }

  Future navigateToOrderDetails(orderItem) async {
    await Get.toNamed('/proposalDetail', arguments: {"id": orderItem.sId});
  }

  getOrderStatus(String orderStatus) {
    return orderStatus.toUpperCase();
  }

  @override
  void onClose() {
    super.onClose();
  }
}

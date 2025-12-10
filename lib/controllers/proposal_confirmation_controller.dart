// ignore_for_file: invalid_use_of_protected_member, sdk_version_since, unnecessary_null_comparison, prefer_typing_uninitialized_variables, unnecessary_overrides

import 'dart:async';

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_graphql_package/src/services/proposal_service.dart';

class ProposalConfirmationController extends GetxController
    with BaseController {
  ProposalService? proposalService;
  bool allLoaded = false;
  var isLoading = false.obs;
  var orderId;
  var isOrder = false.obs;
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  final themeController = Get.find<ThemeController>();
  @override
  void onInit() {
    proposalService = ProposalService();
    var arguments = Get.arguments;
    if (arguments != null) {
      orderId = arguments['id'];
      if (orderId != null) {
        getSingleOrder();
      }
    }
    getTemplate();
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'order-confirmed',
    );
    isTemplateLoading.value = false;
  }

  Future getSingleOrder() async {
    isLoading.value = true;
    var apiResult = await proposalService!.getSingleProposalById(orderId);
    isLoading.value = false;
    var result = apiResult.data;
    if (result['error'] == false) {
      isOrder.value = true;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}

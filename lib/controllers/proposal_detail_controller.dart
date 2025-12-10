// ignore_for_file: invalid_use_of_protected_member, sdk_version_since, unnecessary_null_comparison, unnecessary_new, unnecessary_overrides

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/proposal_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:scott_graphql_package/src/services/proposal_service.dart';

class ProposalDetailController extends GetxController with BaseController {
  ProposalService? proposalService;
  bool allLoaded = false;
  var isLoading = false.obs;
  var isProgress = false.obs;
  var orderId = '';
  var proposalDetail = new ProposalDetailVM(
    sId: null,
    billingAddress: null,
    shippingAddress: null,
    user: null,
    price: null,
    status: null,
    bookingNo: null,
    file: null,
    paymentStatus: null,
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
    proposalService = ProposalService();
    reasonController = TextEditingController(text: '');
    getTemplate();
    var arguments = Get.arguments;
    if (arguments != null) {
      orderId = arguments['id'];
      getSingleProposalDetail();
    }
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'proposal-detail',
    );
    isTemplateLoading.value = false;
  }

  Future getSingleProposalDetail() async {
    isLoading.value = true;
    var apiResult = await proposalService!.getSingleProposalDetail(orderId);
    var result = apiResult.data;
    isLoading.value = false;
    if (result != null) {
      proposalDetail.value = proposalDetailVMFromJson(result);
    }
  }

  Future<Null> refreshPage() async {
    isLoading.value = true;
    allLoaded = false;
    // proposalDetail.value = '';
    pageIndex = 1;
    await Future.wait([getSingleProposalDetail()]);
    if (proposalDetail != null) {
      // proposalDetail.addAll(newData);
      proposalDetail.refresh();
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

  @override
  void onClose() {
    super.onClose();
  }
}

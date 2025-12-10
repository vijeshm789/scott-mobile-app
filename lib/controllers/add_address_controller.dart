// ignore_for_file: unnecessary_null_comparison, invalid_use_of_protected_member, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/services/keyboard.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';

class AddAddressController extends GetxController with BaseController {
  TextEditingController? contactNameController,
      landmarkController,
      emailIdController,
      mobileNumberController,
      addressController,
      pincodeController,
      cityController,
      stateController,
      countryController;
  UserService? userService;
  var btnText = 'Submit'.obs;
  var isEdit = false;
  var userId;
  var editAddress;
  var billingAddress = false.obs;
  var isLoading = false.obs;
  var shippingAddress = false.obs;
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  final themeController = Get.find<ThemeController>();

  @override
  void onInit() {
    contactNameController = TextEditingController();
    mobileNumberController = TextEditingController();
    addressController = TextEditingController();
    landmarkController = TextEditingController();
    pincodeController = TextEditingController();
    emailIdController = TextEditingController();
    cityController = TextEditingController();
    stateController = TextEditingController();
    countryController = TextEditingController();
    userService = UserService();
    var arguments = Get.arguments;
    getTemplate();
    if (arguments['type'] == 'edit') {
      editAddress = arguments['address'];
      contactNameController!.text = editAddress.contactName;
      landmarkController!.text = editAddress.landmark;
      emailIdController!.text = editAddress.emailId;
      mobileNumberController!.text = editAddress.mobileNumber;
      addressController!.text = editAddress.address;
      pincodeController!.text = editAddress.pinCode;
      cityController!.text = editAddress.city;
      stateController!.text = editAddress.state;
      countryController!.text = editAddress.country;
      shippingAddress.value = editAddress.shippingAddress;
      billingAddress.value = editAddress.billingAddress;
      btnText.value = 'Update';
      isEdit = true;
    }
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'manage-address',
    );
    isTemplateLoading.value = false;
  }

  Future onPinCodeChange(value, context) async {
    if (value != null && value.length > 5) {
      showLoading('Loading..');
      var apiResult = await userService!.getPinCodeFormService(value);
      var result = apiResult.data;
      if (result != null) {
        stateController!.text = result['state'] ?? '';
        countryController!.text = result['country'] ?? '';
      }
      KeyboardUtil.hideKeyboard(context);
      hideLoading();
    }
  }

  Future addAddress() async {
    if (isLoading.value == true) return;
    var response;
    isLoading.value = true;
    var data = {
      "contactName": contactNameController!.text,
      "address": addressController!.text,
      "emailId": emailIdController!.text,
      "mobileNumber": mobileNumberController!.text,
      "landmark": landmarkController!.text,
      "pinCode": pincodeController!.text,
      "city": cityController!.text,
      "state": stateController!.text,
      "country": countryController!.text,
      "billingAddress": billingAddress.value,
      "shippingAddress": shippingAddress.value,
    };
    if (isEdit) {
      var editInput = {"addressInput": data, "addressId": editAddress.sId};
      var apiResult = await userService!.updateAddressDetail(editInput);
      response = apiResult.data;
    } else {
      var apiResult = await userService!.addAddressDetails(data);
      response = apiResult.data;
    }
    isLoading.value = true;
    if (response != null) {
      Get.back(result: response);
    }
  }

  @override
  void onClose() {
    contactNameController!.dispose();
    mobileNumberController!.dispose();
    addressController!.dispose();
    landmarkController!.dispose();
    pincodeController!.dispose();
    emailIdController!.dispose();
    cityController!.dispose();
    stateController!.dispose();
    countryController!.dispose();
    btnText.close();
    billingAddress.close();
    isLoading.close();
    shippingAddress.close();
    template.close();
    isTemplateLoading.close();
    super.onClose();
  }
}

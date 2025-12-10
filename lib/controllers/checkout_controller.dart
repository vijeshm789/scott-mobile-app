// ignore_for_file: invalid_use_of_protected_member, sdk_version_since, prefer_typing_uninitialized_variables, curly_braces_in_flow_control_structures

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/models/checkout_model.dart';
import 'package:scott_graphql_package/src/services/checkout_service.dart';
import 'package:scott_graphql_package/src/services/trigger_service.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';
import 'package:scott_graphql_package/src/services/booking_service.dart';
import 'package:scott_graphql_package/src/services/secondary_detail_service.dart';
import 'package:scott_mobile_app/models/secondary_detail_model.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:blaze_sdk_flutter/blaze_sdk_flutter.dart';

import '../models/user_model.dart';

class CheckoutController extends GetxController with BaseController {
  CheckoutService? checkoutService;
  BookingService? bookingService;
  UserService? userService;
  SecondaryDetailService? secondaryFormService;
  bool allLoaded = false;
  var isLoading = false.obs;
  var checkoutData = CheckoutDataVM(
    products: [],
    orderSummary: null,
    shipping: null,
  ).obs;
  var address = [].obs;
  var state;
  var paymentMode = 'online'.obs;
  var newQuantityIncrease;
  var selectedAddress = CheckoutAddressVM(
    sId: null,
    city: null,
    country: null,
    contactName: null,
    emailId: null,
    mobileNumber: null,
    address: null,
    landmark: null,
    pinCode: null,
    state: null,
    shippingAddress: null,
    billingAddress: null,
  ).obs;
  var currentStage = 'address'.obs;
  Timer? _timer;
  var duration = 60.obs;
  late Razorpay _razorpay;
  var bookingToken;
  var isReload = false.obs;
  var secondaryDetails = SecondaryRegistrationDetailsVM(
    error: null,
    message: null,
    formDetails: null,
  ).obs;
  var shippingRateId = ''.obs;
  var template = {}.obs;
  final themeController = Get.find<ThemeController>();
  var tempOrderId;
  var tempTransactionId;
  var isTemplateLoading = false.obs;
  TriggerService? triggerService;
  var userProfile = UserDetailsVM(
    sId: "",
    altIsdCode: 0,
    altMobileNumber: "",
    companyName: "",
    userTypeName: "",
    contactName: "",
    userType: "",
    numberOfAddresses: 0,
    numberOfOrders: 0,
    emailId: "",
    firstName: "",
    gstNumber: "",
    isdCode: 0,
    metafields: null,
    lastName: "",
    mobileNumber: "",
  ).obs;
  var unavailableProducts = [].obs;
  var shippingErrorMessage = ''.obs;
  @override
  void onInit() {
    triggerService = TriggerService();
    checkoutService = CheckoutService();
    userService = UserService();
    bookingService = BookingService();
    secondaryFormService = SecondaryDetailService();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    var arguments = Get.arguments;
    if (arguments != null) {
      currentStage.value = arguments['currentStage'];
      state = arguments['state'];
    }
    initialLoad();
    getTemplate();
    super.onInit();
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'checkout',
    );
    isTemplateLoading.value = false;
  }

  Future initialLoad() async {
    isLoading.value = true;
    await Future.wait([getCheckoutProducts(), getAddress(), getUserById()]);
    isLoading.value = false;
  }

  Future getUserById() async {
    var apiResult = await userService!.getUserDetail();
    var result = apiResult.data;
    if (result != null) {
      userProfile.value = userDetailsVMFromJson(result);
    }
  }

  Future getCheckoutProducts() async {
    var apiResult = await checkoutService!.getCheckoutDetailByUser(
      state,
      shippingRateId.value,
    );
    var result = apiResult.data;
    if (result != null) {
      checkoutData.value = checkoutDataVMFromJson(result);
    }
  }

  Future getAddress() async {
    var apiResult = await checkoutService!.getAllAddressByUser();
    var result = apiResult.data;
    if (result != null) {
      address.value = checkoutAddressVMFromJson(result);
      if (address.value.isNotEmpty) {
        selectedAddress.value = address.value.firstWhereOrNull(
          (element) => element.shippingAddress == true,
        );
      }
    }
  }

  Future changeBillingAddress(addressId) async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.changeBillingAddress(addressId);
    var result = apiResult.data;
    if (result != null) {
      await getAddress();
    }
    hideLoading();
  }

  Future changeShippingAddress(addressId) async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.changeShippingAddress(addressId);
    var result = apiResult.data;
    if (result != null) {
      await getAddress();
    }
    hideLoading();
  }

  Future openAddAddress() async {
    var result = await Get.toNamed('/addAddress', arguments: {'type': 'new'});
    if (result != null) getAddress();
  }

  Future openEditAddress(address) async {
    var result = await Get.toNamed(
      '/addAddress',
      arguments: {'type': 'edit', 'address': address},
    );
    if (result != null) getAddress();
  }

  Future createBooking() async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.initiateBookingByUser();
    var result = apiResult.data;
    if (result['error'] == false) {
      bookingToken = result['token'];
      fetchBookingStatus();
    } else {
      hideLoading();
    }
  }

  void fetchBookingStatus() {
    _timer = Timer.periodic(
      Duration(seconds: 1),
      (Timer t) => reloadBookingStatus(),
    );
  }

  void reloadBookingStatus() async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var apiResult = await checkoutService!.checkBookingIsConfirmed(
          bookingToken,
        );
        var result = apiResult.data;
        if (result != null) {
          if (result['error'] == false) {
            _timer?.cancel();
            hideLoading();
            await triggerService!.cancelTriggerNotification('abandoned-cart');
            Get.offAndToNamed(
              '/bookingConfirmed',
              arguments: {"id": result['_id']},
            );
            isReload.value = false;
          } else {
            isReload.value = false;
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  Future getSecondaryForm() async {
    var result = await secondaryFormService!
        .getSecondaryRegistrationFormByUser();
    if (result != null) {
      secondaryDetails.value = secondaryRegistrationFormVMFromJson(result);
    }
  }

  Future openSummaryPage() async {
    showLoading("Loading...");
    var shResult = await checkoutService!.checkShippingUnavailableProducts(
      selectedAddress.value.state,
    );
    var shippingCheckResult = shResult.data;
    if (shippingCheckResult != null && shippingCheckResult['error'] == true) {
      hideLoading();
      unavailableProducts.value =
          shippingCheckResult['unavailableProducts'] ?? [];
      shippingErrorMessage.value =
          shippingCheckResult['message'] ??
          "Some products are not available for shipping to this location";
      _showShippingUnavailableDialog();
      return;
    }

    // Continue with checkout flow - refresh checkout data
    await getCheckoutProducts();
    var apiResult = await secondaryFormService!
        .getSecondaryRegistrationFormByUser();
    hideLoading();
    var result = apiResult.data;
    var arguments = {
      "currentStage": 'summary',
      "state": selectedAddress.value.state,
    };

    if (result != null) {
      secondaryDetails.value = secondaryRegistrationFormVMFromJson(result);
      if (secondaryDetails.value.error == false) {
        Get.toNamed('/secondaryDetails', arguments: arguments);
      } else {
        Get.toNamed('/checkoutSummary', arguments: arguments);
      }
    } else {
      Get.toNamed('/checkoutSummary', arguments: arguments);
    }
  }

  void _showShippingUnavailableDialog() {
    Get.dialog(
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(24),
          constraints: BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with error icon and close button
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Color(0xFFDC2626),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.error_outline,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        shippingErrorMessage.value,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => _closeShippingError(),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              ),

              // Product list
              if (unavailableProducts.value.isNotEmpty) ...[
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: unavailableProducts.value.map((product) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('• ', style: TextStyle(fontSize: 16)),
                            Expanded(
                              child: Text(
                                product['productName'] ?? product.toString(),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],

              SizedBox(height: 20),

              // Action message
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                  children: [
                    TextSpan(text: 'Change shipping address or '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () => _redirectToCart(),
                        child: Text(
                          'remove unavailable items',
                          style: TextStyle(
                            color: Color(0xFF2563EB),
                            decoration: TextDecoration.underline,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    TextSpan(text: '.'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  void _closeShippingError() {
    unavailableProducts.value = [];
    shippingErrorMessage.value = '';
    Get.back();
  }

  void _redirectToCart() {
    _closeShippingError();
    Get.offAllNamed('/cart');
  }

  changePaymentMode(mode) {
    paymentMode.value = mode;
  }

  placeOrder() {
    if (paymentMode.value == 'online') {
      initiatePayment();
    } else if (paymentMode.value == 'cash-on-delivery')
      initiateCODOrder();
  }

  Future initiateCODOrder() async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.initiateCODOrder();
    var result = apiResult.data;
    if (result != null) {
      if (result['error'] == false) {
        tempOrderId = result['tempOrderId'];
        fetchCODOrderStatus(result['tempOrderId']);
      } else {
        hideLoading();
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void fetchCODOrderStatus(tempOrderId) {
    duration.value = 60;
    _timer = Timer.periodic(
      Duration(seconds: 1),
      (Timer t) => checkCODOrderIsCompleted(tempOrderId),
    );
  }

  void checkCODOrderIsCompleted(tempOrderId) async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var apiResult = await checkoutService!.checkCODOrderIsConfirmed(
          tempOrderId,
        );
        var result = apiResult.data;
        if (result != null) {
          if (result['error'] == false) {
            _timer?.cancel();
            hideLoading();
            await triggerService!.cancelTriggerNotification('abandoned-cart');
            Get.offAndToNamed(
              '/orderConfirmation',
              arguments: {"id": result['orderId']},
            );
            isReload.value = false;
          } else {
            isReload.value = false;
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  Future initiatePayment() async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.initiateOrderByUser();
    var result = apiResult.data;
    if (result != null) {
      if (result['error'] == false) {
        tempOrderId = result['tempOrderId'];
        fetchPaymentInitiateStatus(result['tempOrderId']);
      } else {
        hideLoading();
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future changeShippingRate(String rateId) async {
    showLoading("Loading...");
    shippingRateId.value = rateId;
    await getCheckoutProducts();
    hideLoading();
  }

  void fetchPaymentInitiateStatus(tempOrderId) {
    duration.value = 60;
    _timer = Timer.periodic(
      Duration(seconds: 1),
      (Timer t) => checkPaymentIsInitiated(tempOrderId),
    );
  }

  void checkPaymentIsInitiated(tempOrderId) async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var apiResult = await checkoutService!.initiatePaymentByTransaction(
          tempOrderId,
          origin,
        );
        var result = apiResult.data;
        if (result != null) {
          if (result['error'] == false) {
            tempTransactionId = result['tempTransactionId'];
            hideLoading();
            _timer?.cancel();
            isReload.value = false;
            if (result['type'] == 'razorpay') {
              openPaymentGateway(result);
            } else if (result['type'] == 'phonepe')
              Get.toNamed(
                '/paymentWebView',
                arguments: {"url": result['link'], "type": "order"},
              );
            else if (result['type'] == 'hdfc')
              Get.toNamed(
                '/paymentWebView',
                arguments: {"url": result['link'], "type": "order"},
              );
            else if (result['type'] == 'juspay') {
              initiateJuspay(result);
            }
          } else {
            isReload.value = false;
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  Future initiateJuspay(response) async {
    // final _blaze = BlazeSdkFlutter();
    // var initiatePayload = {
    //   "merchantId": response['userId'],
    //   "shopUrl": response['storeUrl'],
    //   "environment": response['environment'],
    // };
    // var initSDKPayload = {
    //   "requestId": tempOrderId,
    //   "service": 'in.breeze.onecco',
    //   "payload": initiatePayload,
    // };
    // // print('init payload ${initSDKPayload}');
    // await _blaze.initiate(initSDKPayload, handleCallbackEvent);
    // var processPaylod = {
    //   "action": "startCheckout",
    //   "skipOTP": true,
    //   "customer": {
    //     "name": userProfile.value.contactName,
    //     "phoneNumber": userProfile.value.mobileNumber,
    //     // "phoneNumber": "9876543210",
    //     "countryCode": "+91",
    //     "email": userProfile.value.emailId,
    //     // "email": "john.doe@gmail.com"
    //   },
    //   // "shippingAddress": {
    //   //   "name": "John Doe",
    //   //   "phoneNumber": "9876543210",
    //   //   "postalCode": "560095",
    //   //   "state": "Karnataka",
    //   //   "city": "Bangalore",
    //   //   "fullAddress": "123, ABC Street, XYZ Area",
    //   //   "country": "India",
    //   //   "countryPhoneCode": "+91"
    //   // },
    //   "shippingAddress": {
    //     "name": selectedAddress.value.contactName,
    //     "phoneNumber": selectedAddress.value.mobileNumber,
    //     "postalCode": selectedAddress.value.pinCode,
    //     "state": selectedAddress.value.state,
    //     "city": selectedAddress.value.city,
    //     "fullAddress": selectedAddress.value.address,
    //     "country": "India",
    //     "countryPhoneCode": "+91",
    //   },
    //   "cart": response['payload'],
    //   "signature": response['signature'],
    // };
    // var processSDKPayload = {
    //   "requestId": tempOrderId,
    //   "service": "in.breeze.onecco",
    //   "payload": processPaylod,
    // };
    // // print('process payload ${processSDKPayload}');
    // await _blaze.process(processSDKPayload);
  }

  void handleCallbackEvent(Map<String, dynamic> callbackEvent) {}

  void openPaymentGateway(response) async {
    var prefill = {};

    var options = {
      "key": response['key'],
      'order_id': response['paymentId'],
      "amount": "50000",
      "currency": "INR",
      "name": "To Automation",
      "description": "Transaction",
      "prefill": prefill,
      "notes": {"address": "Razorpay Corporate Office"},
      "theme": {"color": "#3399cc"},
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    fetchPaymentStatus();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    hideLoading();
    if (response.code == Razorpay.PAYMENT_CANCELLED) {
      checkoutService!.updateDiscountByClosePayment(tempOrderId);
    }
    // updatePaymentByResponse();
  }

  void fetchPaymentStatus() async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.checkPaymentAndCreateOrder(
      tempTransactionId,
    );
    var result = apiResult.data;
    if (result['error'] == false) {
      duration.value = 60;
      _timer = Timer.periodic(
        Duration(seconds: 1),
        (Timer t) => checkPaymentIsCompleted(),
      );
    } else {
      hideLoading();
      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          content: Text(result['message']),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void checkPaymentIsCompleted() async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var apiResult = await bookingService!.checkOrderIsConfirmed(
          tempTransactionId,
        );
        var result = apiResult.data;
        if (result != null) {
          if (result['error'] == false) {
            _timer?.cancel();
            hideLoading();
            await triggerService!.cancelTriggerNotification('abandoned-cart');
            Get.offAndToNamed(
              '/orderConfirmation',
              arguments: {"id": result['orderId']},
            );
            isReload.value = false;
          } else {
            isReload.value = false;
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  @override
  void onClose() {
    isLoading.close();
    checkoutData.close();
    address.close();
    paymentMode.close();
    selectedAddress.close();
    currentStage.close();
    duration.close();
    isReload.close();
    secondaryDetails.close();
    template.close();
    isTemplateLoading.close();
    _timer!.cancel();
    _razorpay.clear();
    super.onClose();
  }
}

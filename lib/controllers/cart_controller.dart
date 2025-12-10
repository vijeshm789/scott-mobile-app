// ignore_for_file: invalid_use_of_protected_member, unused_local_variable, unnecessary_null_comparison, prefer_typing_uninitialized_variables, curly_braces_in_flow_control_structures, no_leading_underscores_for_local_identifiers

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/controllers/cart_count_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_graphql_package/src/services/cart_service.dart';
import 'package:scott_graphql_package/src/services/proposal_service.dart';
import 'package:scott_graphql_package/src/services/checkout_service.dart';
import 'package:scott_graphql_package/src/services/trigger_service.dart';
import 'package:scott_mobile_app/models/cart_model.dart';
import 'package:scott_mobile_app/models/checkout_model.dart';
import 'package:scott_mobile_app/models/user_model.dart';
import 'package:scott_mobile_app/services/common_service.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/enquiry_popup.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/wishlist_popup.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';

class CartController extends GetxController with BaseController {
  final ScrollController scrollController = ScrollController();
  final _orderSettingController = Get.find<OrderSettingController>();
  ProposalService? proposalService;
  CheckoutService? checkoutService;
  CartService? cartService;
  TriggerService? triggerService;
  var newData = [];
  bool allLoaded = false;
  var loading = false.obs;
  var productListPopup = [].obs;
  var relatedProducts = [].obs;
  var productList = [].obs;
  var pageIndex = 1;
  var isLoading = false.obs;
  var isProgress = false.obs;
  var totlSummary = CartProductPriceSummary(
    discount: null,
    subTotal: null,
    total: null,
    totalCartQuantity: null,
    currencySymbol: null,
  ).obs;
  var newQuantityIncrease;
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
  Timer? _timer;
  var template = {}.obs;
  var isTemplateLoading = false.obs;
  var isDownloadQuotation = false.obs;
  var isInvoiceDownload = false.obs;
  var summary = "".obs;
  var quotationDownloadText = "".obs;
  var invoiceDownloadText = "".obs;
  TextEditingController? summaryController;
  UserService? userService;
  var duration = 60.obs;
  var isReload = false.obs;
  final _cController = Get.find<CartCountController>();
  var address = [].obs;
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
  final themeController = Get.find<ThemeController>();
  @override
  void onInit() {
    summaryController = TextEditingController(text: '');
    cartService = CartService();
    proposalService = ProposalService();
    userService = UserService();
    checkoutService = CheckoutService();
    triggerService = TriggerService();
    // filterId = Get.arguments;
    // print("Hello--->>>1111 ${filterId}");
    // catProducts();
    initialLoad();
    // scrollController.addListener(() {
    //   if (scrollController.position.pixels >=
    //           scrollController.position.maxScrollExtent &&
    //       !loading.value) {
    //     paginationFetch();
    //   }
    // });
    getTemplate();
    super.onInit();
  }

  Future initialLoad() async {
    isLoading.value = true;
    await Future.wait([catProducts(), getUserById()]);

    isLoading.value = false;
  }

  getTemplate() async {
    isTemplateLoading.value = true;
    List<dynamic> allTemplates = themeController.allTemplate.value;
    template.value = allTemplates.firstWhereOrNull(
      (value) => value['id'] == 'cart',
    );
    checkQuotationIsExists();
    isTemplateLoading.value = false;
  }

  Future getUserById() async {
    var apiResult = await userService!.getUserDetail();
    var result = apiResult.data;
    if (result != null) {
      userProfile.value = userDetailsVMFromJson(result);
    }
  }

  checkQuotationIsExists() {
    if (template.value != null && template.value.isNotEmpty) {
      if (template.value['layout'] != null &&
          template.value['layout']['blocks'] != null &&
          template.value['layout']['blocks'].isNotEmpty) {
        for (var item in template.value['layout']['blocks']) {
          if (item['componentId'] == "price-details") {
            if (item['source'] != null && item['source'] != null) {
              isDownloadQuotation.value =
                  item['source']['quotationDownload'] == true;
              quotationDownloadText.value =
                  item['source']['quotationDownloadText'] ??
                  'Download Quotation';
              isInvoiceDownload.value =
                  item['source']['invoiceDownload'] == true;
              invoiceDownloadText.value =
                  item['source']['invoiceDownloadText'] ?? 'Download Invoice';
            }
          }
        }
      }
    }
  }

  Future<Null> refreshPage() async {
    isLoading.value = true;
    allLoaded = false;
    productList.value = [];
    pageIndex = 1;
    await Future.wait([catProducts()]);
    if (newData.isNotEmpty) {
      productList.addAll(newData);
      productList.refresh();
      pageIndex += 1;
    }
    isLoading.value = false;
  }

  Future reloadData() async {
    isProgress.value = true;
    await Future.wait([catProducts()]);
    isProgress.value = false;
  }

  paginationFetch() async {
    // print("allLoaded -->>> ${allLoaded}");
    if (allLoaded == false) {
      return;
    }
    loading.value = true;
    await Future.wait([catProducts()]);

    if (newData.isNotEmpty) {
      productList.addAll(newData);
      productList.refresh();
      pageIndex += 1;
    }
    loading.value = false;
    allLoaded = newData.isEmpty;

    // if (allLoaded) {
    //   snackMessage('No data found');
    // }
  }

  Future catProducts() async {
    var userId = "";
    var apiResult = await cartService!.getCart();
    var result = apiResult.data;
    if (result != null) {
      // await categoryPackWithSetRepo!.getProduct(id, isDefault, variants);
      var response = cartFromJson(result);
      productList.value = response.products;
      relatedProducts.value = response.relatedProducts;
      totlSummary.value = response.orderSummary!;
    } else {
      newData = [];
      totlSummary.value = CartProductPriceSummary(
        discount: null,
        subTotal: null,
        total: null,
        totalCartQuantity: null,
        currencySymbol: null,
      );
    }
  }

  snackMessage(String message) {
    Get.snackbar(
      "",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textPrimary,
      colorText: Colors.white,
      // duration: Duration(milliseconds: 10000),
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

  void updateProductQuantityReduce(productId, variantId, newQuantity, product) {
    // print("quantity quantityAdd $newQuantity");

    if (newQuantity != null) {
      newQuantityIncrease = newQuantity - 1;
      newQuantityIncrease = newQuantityIncrease;
      // this.newQuantityIncrease.refresh();
      // print("newQuantityIncrease newQuantityIncrease $newQuantityIncrease");
      var data =
          (product.sTypename == "pack" &&
              product.isCustomizable == true &&
              product.setIsCustomizable == false)
          ? {
              "cartId": productId,
              "setId": product.setId,
              "quantity": newQuantityIncrease,
            }
          : {
              "cartId": productId,
              "variantId": variantId,
              "quantity": newQuantityIncrease,
            };
      updateProductVariantQuantity(data);
      // reloadData();
    }
  }

  void updateProductQuantityAdd(productId, variantId, newQuantity, product) {
    if (newQuantity != null) {
      newQuantityIncrease = newQuantity + 1;
      newQuantityIncrease = newQuantityIncrease;
      // this.newQuantityIncrease.refresh();
      var data =
          (product.sTypename == "pack" &&
              product.isCustomizable == true &&
              product.setIsCustomizable == false)
          ? {
              "cartId": productId,
              "setId": product.setId,
              "quantity": newQuantityIncrease,
            }
          : {
              "cartId": productId,
              "variantId": variantId,
              "quantity": newQuantityIncrease,
            };
      updateProductVariantQuantity(data);
      // reloadData();
    }
  }

  quantityMinus(quantity, productId) {
    // if (quantity != null && quantity > this.productList.value.moq) {
    //   this.product.value.quantity = quantity - 1;
    //   this.product.refresh();
    // }
    // updateNewQuantity();
    // return this.product.value.quantity;
  }

  quantityAdd(quantity, productId) {
    // if (quantity != null) {
    //   this.product.value.quantity = quantity + 1;
    //   this.product.refresh();
    // }
    // updateNewQuantity();
    // return this.product.value.quantity;
  }

  void updateNewQuantity() {
    // newQuantity.value = {
    //   "quantityValue": product.value.quantity!,
    //   "id": product.value.sId,
    // };
    // print("New Quantity: $newQuantity");
  }
  void updateProductQuantityWithInput(productId, varientId, variantqty, setId) {
    var data = {
      "cartId": productId,
      "quantity": variantqty,
      "variantId": varientId,
      "setId": setId,
    };
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 500), () {
      // print('quantity $variantqty');
      updateProductVariantQuantity(data);
    });
  }

  Future updateProductVariantQuantity(data) async {
    // if (data['variantId'] != null) {
    // showLoading("Loading...");
    isProgress.value = true;
    var apiResult = await cartService!.updateCartQuantity(data);
    var result = apiResult.data;
    if (result != null) {
      // var data = jsonDecode(result['response']);
      // print("result submitRegistration data $data");
      await reloadData();
      isProgress.value = false;
      // hideLoading();
      snackMessage(result['message']);
    }
    // refreshPage();
    // } else if (result['error'] == true) {
    //   // hideLoading();
    //   snackMessage(result['message']);
    // }
    // }
  }

  void moveToWishlist(productId, setId, product) async {
    var result = await Get.bottomSheet(
      SizedBox(
        height: MediaQuery.of(Get.context!).size.height / 0.1,
        child: WishlistPopup(product: product, productId: product.productId),
      ),
      enterBottomSheetDuration: Duration(milliseconds: 200),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );
    if (result != null) {
      removeProduct(product.sId, product.setId);
    }
    // _controller.openWishListPopup(productId, product);
    // catProducts();
    // refreshPage();
  }

  Future removeProduct(productId, setId) async {
    // void removeProduct(productId, setId) {
    var data;
    // if (setId != null) {
    //   data = {
    //     "productId": productId,
    //     "setId": setId,
    //   };
    // } else {
    //   data = {
    //     data = {
    //       "productId": productId,
    //       "setId": null,
    //     },
    //   };
    // }
    data = {"productId": productId, "setId": setId};
    var apiResult = await cartService!.deleteCartQuantity(data);
    var result = apiResult.data;
    if (result['error'] == false) {
      _cController.getCartCount();
      // var data = jsonDecode(result['response']);
      // print("result submitRegistration data $data");
      snackMessage(result['message']);
      await refreshPage();
      if (productList.value.isEmpty)
        await triggerService!.cancelTriggerNotification('abandoned-cart');
    } else if (result['error'] == true) {
      snackMessage(result['message']);
    }
  }

  Future addToWishList(productId, product) async {
    var isLoggedIn = GetStorage().read('utoken');
    if (isLoggedIn != null)
      openWishListPopup(productId, product);
    else
      Get.toNamed('/login', arguments: {"path": "/cart"});
  }

  Future<void> openWishListPopup(productId, product) async {
    var result = await Get.bottomSheet(
      SizedBox(
        height: MediaQuery.of(Get.context!).size.height / 0.1,
        child: WishlistPopup(product: product, productId: product.sId),
      ),
      enterBottomSheetDuration: Duration(milliseconds: 200),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
    );
    if (result != null) reloadData();
  }

  openCheckoutPage(_controller) {
    var orderType = _orderSettingController.orderSetting.value.orderType;
    // if (orderType == 'booking' || orderType == 'booking-and-order')
    if (orderType == 'enquiry') {
      // =================
      // Get.toNamed('/enquityNowPopup');
      Get.dialog(EnquiryNowPopup(type: "cartEnquiry", controller: _controller));
    } else {
      Get.toNamed('/checkout');
    }
  }

  // Future updateSummary() async {
  //   summary.value = summaryController!.text;
  //   print("Summary Updated: ${summary.value}");
  //   var result = await cartService!.initiateCartEnquiryByUser(summary.value);
  //   print("updateSummary result-------->>>>> $result");
  //   if (result != null) {
  //     await reloadData();
  //     isProgress.value = false;
  //     snackMessage(result['message']);
  //   }
  // }

  void updateSummary() async {
    showLoading("Loading...");
    var apiResult = await cartService!.initiateCartEnquiryByUser(
      summaryController!.text,
    );
    var result = apiResult.data;
    // print("updateSummary result-------->>>>> $result");
    if (result != null) {
      if (result['error'] == false) {
        summary.value = result['token'];
        fetchOrderStatus();
      } else {
        isReload.value = false;
        summary.value = result['message'];
        hideLoading();
      }
    }
  }

  void initiateProposal() async {
    showLoading("Loading...");
    var apiResult = await proposalService!.initiateProposalByUser();
    var result = apiResult.data;
    // print("updateSummary result-------->>>>> $result");
    if (result != null) {
      if (result['error'] == false) {
        summary.value = result['token'];
        fetchProposalStatus();
      } else {
        isReload.value = false;
        summary.value = result['message'];
        hideLoading();
      }
    }
  }

  void fetchProposalStatus() {
    _timer = Timer.periodic(
      Duration(seconds: 1),
      (Timer t) => proposalConfirmation(),
    );
  }

  void proposalConfirmation() async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var apiResult = await proposalService!.checkProposalIsConfirmed(
          summary.value,
        );
        var result = apiResult.data;
        // print("updateSummary result-------->>>>> $result");
        if (result != null) {
          if (result['error'] == false) {
            _timer?.cancel();
            hideLoading();
            // snackMessage(result['message']);
            Get.offAndToNamed(
              '/proposalConfirmation',
              arguments: {"id": result['_id']},
            );
            isReload.value = false;
          } else {
            isReload.value = false;
            // snackMessage(result['message']);
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  void fetchOrderStatus() {
    _timer = Timer.periodic(
      Duration(seconds: 1),
      (Timer t) => addConfirmation(),
    );
  }

  void addConfirmation() async {
    if (duration.value > 0) {
      duration.value--;
      if (isReload.value == false) {
        isReload.value = true;
        var result = await cartService!.checkEnquiryIsConfirmed(summary.value);
        // print("updateSummary result-------->>>>> $result");
        if (result != null) {
          if (result['error'] == false) {
            _timer?.cancel();
            hideLoading();
            // snackMessage(result['message']);
            Get.offAndToNamed(
              '/enquiryConfirmation',
              arguments: {"id": result['_id']},
            );
            isReload.value = false;
          } else {
            isReload.value = false;
            // snackMessage(result['message']);
          }
        }
      }
    } else {
      hideLoading();
      _timer?.cancel();
    }
  }

  Future downloadQuotation() async {
    showLoading("Loading...");
    var apiResult = await cartService!.quotationDownloadCart();
    var result = apiResult.data;
    if (result != null) {
      var template = result['template'];
      if (template != null && template.isNotEmpty) {
        var fileName = template.split('/').last;
        await CommonService().downloadFile(fileName, template);
      }
    }
    hideLoading();
  }

  //   void openCheckoutPage() {
  //   var orderType = Get.find<SummaryController>().summary.value;
  //   print("orderType: $orderType");
  //   if (orderType == 'enquiry' || orderType == 'booking' || orderType == 'booking-and-order') {
  //     Get.dialog(EnquiryNowPopup());
  //   }
  // }
  Future getAddress() async {
    showLoading("Loading...");
    await getAddressDetails();
    hideLoading();
  }

  Future getAddressDetails() async {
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

  Future openAddAddress() async {
    var result = await Get.toNamed('/addAddress', arguments: {'type': 'new'});
    if (result != null) {
      showLoading("Loading...");
      await getAddressDetails();
      hideLoading();
    }
  }

  Future changeShippingAddress(addressId) async {
    showLoading("Loading...");
    var apiResult = await checkoutService!.changeShippingAddress(addressId);
    var result = apiResult.data;
    if (result != null) {
      await getAddressDetails();
    }
    hideLoading();
  }

  Future openEditAddress(address) async {
    var result = await Get.toNamed(
      '/addAddress',
      arguments: {'type': 'edit', 'address': address},
    );
    if (result != null) {
      showLoading("Loading...");
      await getAddress();
      hideLoading();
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

  Future invoiceDownloadCart() async {
    showLoading("Loading...");
    var apiResult = await cartService!.invoiceDownloadCart(
      jsonEncode(selectedAddress.value),
    );
    var result = apiResult.data;
    hideLoading();
    Get.back();
    if (result != null) {
      await CommonService().downloadFile(
        'cart_invoice.pdf',
        result['template'],
      );
    }
  }

  String? getQuantityMetaValues(
    metafields,
    int quantity,
    Map<String, dynamic>? source,
  ) {
    if (quantity == 0 || source == null || source["metaId"] == null) {
      return quantity.toString();
    }

    final metaValues = metafields.firstWhere(
      (e) => e.customDataId == source['metaId'],
      orElse: () => CartMetafieldVM(),
    );
    if (metaValues != null &&
        metaValues.reference != null &&
        metaValues.reference['value'] != null) {
      String value = metaValues.reference['value'];

      // Replace # and expressions like #*10, #+5, etc.
      final regex = RegExp(r'#([*/+\-]\d+)?');
      value = value.replaceAllMapped(regex, (match) {
        final matchedText = match.group(0) ?? "#";

        if (matchedText == "#") return quantity.toString();

        final operator = matchedText[1];
        final number = int.tryParse(matchedText.substring(2)) ?? 0;

        switch (operator) {
          case '*':
            return (quantity * number).toString();
          case '+':
            return (quantity + number).toString();
          case '-':
            return (quantity - number).toString();
          case '/':
            return number != 0 ? (quantity / number).toString() : "0";
          default:
            return quantity.toString();
        }
      });
      return value;
    } else {
      return quantity.toString();
    }
  }

  @override
  void onClose() {
    loading.close();
    productListPopup.close();
    relatedProducts.close();
    productList.close();
    isLoading.close();
    isProgress.close();
    totlSummary.close();
    template.close();
    isTemplateLoading.close();
    summary.close();
    duration.close();
    isReload.close();
    super.onClose();
  }
}

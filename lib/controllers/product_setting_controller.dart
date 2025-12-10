// ignore_for_file: unused_local_variable, unnecessary_overrides

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/base_controller.dart';
import 'package:scott_mobile_app/models/product_setting_model.dart';
import 'package:scott_graphql_package/src/services/product_setting_service.dart';

class ProductSettingController extends GetxController with BaseController {
  ProductSettingService? productSettingService;
  var productSetting = ProductSettingVM(
    showAvailableSize: null,
    sTypename: null,
    productPolicy: null,
    showAddToCart: null,
    showSimilarStyles: null,
    showRecentlyViewed: null,
    cartSummaryType: null,
    priceDisplayType: null,
    showPrice: null,
    showVariantPrice: null,
  ).obs;
  @override
  void onInit() {
    productSettingService = ProductSettingService();

    getProductSetting();
    super.onInit();
  }

  Future getProductSetting() async {
    var apiResult = await productSettingService!.getProductSetting();
    var result = apiResult.data;
    if (result != null) {
      var response = productSettingVMFromJson(result);
      productSetting.value = response;
    } else {
      var apiResult = await productSettingService!.getProductSetting();
      var result = apiResult.data;
      if (result == null) return;
      var response = productSettingVMFromJson(result);
      productSetting.value = response;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}

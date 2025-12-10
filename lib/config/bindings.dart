import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/cart_count_controller.dart';
import 'package:scott_mobile_app/controllers/collection_filter_controller.dart';
import 'package:scott_mobile_app/controllers/common_controller.dart';
import 'package:scott_mobile_app/controllers/dynamic_form_controller.dart';
import 'package:scott_mobile_app/controllers/notification_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/plugins_controller.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import '../controllers/customer_controller.dart';
import '../controllers/product_controller.dart';
import '../controllers/order_controller.dart';
import '../controllers/catalogue_controller.dart';

/// Global bindings for dependency injection
/// This class initializes all controllers when the app starts
class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    // Initialize Controllers
    // Note: Controllers are ready to be integrated with your external GraphQL package
    Get.lazyPut<CustomerController>(() => CustomerController(), fenix: true);
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<CommonController>(() => CommonController(), fenix: true);
    Get.lazyPut<OrderSettingController>(
      () => OrderSettingController(),
      fenix: true,
    );
    Get.lazyPut<PluginsController>(() => PluginsController(), fenix: true);
    Get.lazyPut<DynamicFormController>(
      () => DynamicFormController(),
      fenix: true,
    );
    Get.lazyPut<CollectionFilterController>(
      () => CollectionFilterController(),
      fenix: true,
    );
    Get.lazyPut<CartCountController>(() => CartCountController(), fenix: true);
    Get.lazyPut<ProductSettingController>(
      () => ProductSettingController(),
      fenix: true,
    );
    Get.lazyPut<NotificationController>(
      () => NotificationController(),
      fenix: true,
    );

    Get.lazyPut<ProductController>(() => ProductController(), fenix: true);

    Get.lazyPut<OrderController>(() => OrderController(), fenix: true);

    Get.lazyPut<CatalogueController>(() => CatalogueController(), fenix: true);
  }
}

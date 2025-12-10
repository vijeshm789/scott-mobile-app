import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';

class ProductDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<ProductDetailController>(() => ProductDetailController());
  }
}

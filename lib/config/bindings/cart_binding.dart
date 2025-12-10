import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';

class CartBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<CartController>(() => CartController());
  }
}

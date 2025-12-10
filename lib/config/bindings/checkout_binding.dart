import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/checkout_controller.dart';

class CheckoutBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<CheckoutController>(() => CheckoutController());
  }
}

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/order_confirmation_controller.dart';

class OrderConfirmationBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<OrderConfirmationController>(
      () => OrderConfirmationController(),
    );
  }
}

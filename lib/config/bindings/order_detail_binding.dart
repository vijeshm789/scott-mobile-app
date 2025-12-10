import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/order_detail_controller.dart';

class OrderDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<OrderDetailController>(() => OrderDetailController());
  }
}

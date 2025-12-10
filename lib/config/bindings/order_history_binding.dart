import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/order_history_controller.dart';

class OrderHistoryBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<OrderHistoryController>(() => OrderHistoryController());
  }
}

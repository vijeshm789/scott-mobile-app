import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/home_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<HomeController>(() => HomeController());
  }
}

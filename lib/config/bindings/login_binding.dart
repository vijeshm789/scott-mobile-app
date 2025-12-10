import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/login_controller.dart';

class LoginBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<LoginController>(() => LoginController());
  }
}

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/account_controller.dart';

class MyAccountBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<AccountController>(() => AccountController());
  }
}

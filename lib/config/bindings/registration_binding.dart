import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/registration_controller.dart';

class RegistrationBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<RegistrationController>(() => RegistrationController());
  }
}

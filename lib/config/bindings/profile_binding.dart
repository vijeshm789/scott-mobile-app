import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/profile_controller.dart';

class ProfileBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<ProfileController>(() => ProfileController());
  }
}

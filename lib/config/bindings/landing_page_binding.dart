import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/landing_page_controller.dart';

class LandingPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<LandingPageController>(() => LandingPageController());
  }
}

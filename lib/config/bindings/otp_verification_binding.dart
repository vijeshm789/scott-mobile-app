import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/otp_verification_controller.dart';

class OtpVerificationBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<OtpVerificationController>(() => OtpVerificationController());
  }
}

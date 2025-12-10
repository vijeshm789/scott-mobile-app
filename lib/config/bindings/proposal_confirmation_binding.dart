import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/proposal_confirmation_controller.dart';

class ProposalConfirmationBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<ProposalConfirmationController>(
      () => ProposalConfirmationController(),
    );
  }
}

import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/proposal_detail_controller.dart';

class ProposalDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<ProposalDetailController>(() => ProposalDetailController());
  }
}

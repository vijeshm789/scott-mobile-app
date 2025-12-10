import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/proposal_history_controller.dart';

class ProposalHistoryBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<ProposalHistoryController>(() => ProposalHistoryController());
  }
}

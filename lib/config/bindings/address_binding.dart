import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/address_controller.dart';

class AddressBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<AddressController>(() => AddressController());
  }
}

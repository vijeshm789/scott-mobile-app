import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/add_address_controller.dart';

class AddAddressBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<AddAddressController>(() => AddAddressController());
  }
}

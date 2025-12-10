import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/collection_controller.dart';

class CollectionBinding implements Bindings {
  @override
  void dependencies() {
    Get.create<CollectionController>(() => CollectionController());
  }
}

import 'package:get/get.dart';
import '../models/catalogue.dart';

class CatalogueController extends GetxController {
  final RxList<Catalogue> catalogues = <Catalogue>[].obs;
  final Rx<Catalogue?> selectedCatalogue = Rx<Catalogue?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCatalogues();
  }

  Future<void> fetchCatalogues() async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getCatalogues();
      // catalogues.value = result;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch catalogues');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCatalogueById(String id) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getCatalogueById(id);
      // if (result != null) {
      //   selectedCatalogue.value = result;
      // }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch catalogue details');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> createCatalogue(Catalogue catalogue) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.createCatalogue(catalogue.toJson());

      // if (result != null) {
      //   catalogues.add(result);
      //   Get.snackbar('Success', 'Catalogue created successfully');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to create catalogue');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateCatalogue(String id, Catalogue catalogue) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.updateCatalogue(id, catalogue.toJson());

      // if (result != null) {
      //   final index = catalogues.indexWhere((c) => c.id == id);
      //   if (index != -1) {
      //     catalogues[index] = result;
      //   }
      //   Get.snackbar('Success', 'Catalogue updated successfully');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to update catalogue');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void selectCatalogue(Catalogue catalogue) {
    selectedCatalogue.value = catalogue;
  }

  void clearSelectedCatalogue() {
    selectedCatalogue.value = null;
  }
}

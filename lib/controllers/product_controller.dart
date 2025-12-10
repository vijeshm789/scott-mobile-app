import 'package:get/get.dart';
import '../models/product.dart';

class ProductController extends GetxController {
  final RxList<Product> products = <Product>[].obs;
  final RxList<Product> filteredProducts = <Product>[].obs;
  final Rx<Product?> selectedProduct = Rx<Product?>(null);
  final RxList<String> categories = <String>[].obs;
  final RxString selectedCategory = ''.obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    fetchCategories();
  }

  Future<void> fetchProducts({String? category}) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getProducts(category: category);
      // products.value = result;
      // filteredProducts.value = result;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch products');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProductById(String id) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getProductById(id);
      // if (result != null) {
      //   selectedProduct.value = result;
      // }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch product details');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProductsByCategory(String category) async {
    try {
      isLoading.value = true;
      error.value = '';
      selectedCategory.value = category;

      // Example: final result = await yourGraphQLService.getProductsByCategory(category);
      // filteredProducts.value = result;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch products');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    try {
      // Example: final result = await yourGraphQLService.getCategories();
      // categories.value = result;
    } catch (e) {
      error.value = e.toString();
    }
  }

  void selectProduct(Product product) {
    selectedProduct.value = product;
  }

  void clearSelectedProduct() {
    selectedProduct.value = null;
  }

  void filterProducts(String query) {
    if (query.isEmpty) {
      filteredProducts.value = products;
      return;
    }

    filteredProducts.value = products.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase()) ||
          product.designNo.toLowerCase().contains(query.toLowerCase()) ||
          product.color.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  void filterByCategory(String category) {
    if (category.isEmpty || category == 'All Categories') {
      filteredProducts.value = products;
      selectedCategory.value = '';
      return;
    }

    selectedCategory.value = category;
    filteredProducts.value = products.where((product) {
      return product.category == category;
    }).toList();
  }
}

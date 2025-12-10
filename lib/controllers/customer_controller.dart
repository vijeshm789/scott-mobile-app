// ignore_for_file: unnecessary_overrides

import 'package:get/get.dart';
import '../models/customer.dart';
import '../models/customer.dart' as models;

class CustomerController extends GetxController {
  final Rx<Customer?> currentCustomer = Rx<Customer?>(null);
  final RxList<Customer> customers = <Customer>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Load current customer on init
  }

  Future<void> fetchCustomer(String id) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final customer = await yourGraphQLService.getCustomer(id);

      // if (customer != null) {
      //   currentCustomer.value = customer;
      // }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch customer details');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAllCustomers() async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getAllCustomers();
      // customers.value = result;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch customers');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> createCustomer(Customer customer) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.createCustomer(customer.toJson());

      // if (result != null) {
      //   currentCustomer.value = result;
      //   Get.snackbar('Success', 'Customer created successfully');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to create customer');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateCustomer(String id, Customer customer) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.updateCustomer(id, customer.toJson());

      // if (result != null) {
      //   currentCustomer.value = result;
      //   Get.snackbar('Success', 'Customer updated successfully');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to update customer');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addAddress(models.Address address) async {
    try {
      isLoading.value = true;
      error.value = '';

      if (currentCustomer.value != null) {
        final updatedAddresses = [...currentCustomer.value!.addresses, address];
        final updatedCustomer = Customer(
          id: currentCustomer.value!.id,
          name: currentCustomer.value!.name,
          email: currentCustomer.value!.email,
          phone: currentCustomer.value!.phone,
          addresses: updatedAddresses,
          gstNo: currentCustomer.value!.gstNo,
          profileImage: currentCustomer.value!.profileImage,
        );

        currentCustomer.value = updatedCustomer;
        Get.snackbar('Success', 'Address added successfully');
        return true;
      }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to add address');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void setCurrentCustomer(Customer customer) {
    currentCustomer.value = customer;
  }

  void clearCustomer() {
    currentCustomer.value = null;
  }
}

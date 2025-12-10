// ignore_for_file: unused_local_variable

import 'package:get/get.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/customer.dart';

class OrderController extends GetxController {
  final RxList<Order> orders = <Order>[].obs;
  final RxList<Order> pendingOrders = <Order>[].obs;
  final RxList<Order> completedOrders = <Order>[].obs;
  final Rx<Order?> selectedOrder = Rx<Order?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  // Current order being created
  final RxList<OrderItem> currentOrderItems = <OrderItem>[].obs;
  final Rx<Customer?> currentCustomer = Rx<Customer?>(null);
  final RxDouble subtotal = 0.0.obs;
  final RxDouble brandingCost = 0.0.obs;
  final RxDouble cgst = 0.0.obs;
  final RxDouble sgst = 0.0.obs;
  final RxDouble total = 0.0.obs;
  final RxString deliveryDate = ''.obs;
  final RxString deliveryTime = ''.obs;
  final RxString comment = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders({String? status}) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getOrders(status: status);
      // orders.value = result;

      // Separate pending and completed orders
      // pendingOrders.value = result.where((o) => o.status != OrderStatus.completed).toList();
      // completedOrders.value = result.where((o) => o.status == OrderStatus.completed).toList();
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch orders');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchOrderById(String id) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.getOrderById(id);
      // if (result != null) {
      //   selectedOrder.value = result;
      // }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to fetch order details');
    } finally {
      isLoading.value = false;
    }
  }

  void startNewOrder(Customer customer) {
    currentCustomer.value = customer;
    currentOrderItems.clear();
    resetOrderCalculations();
  }

  void addProductToOrder(Product product, Map<String, int> sizeQuantities) {
    final existingIndex = currentOrderItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      // Update existing item
      currentOrderItems[existingIndex] = OrderItem(
        product: product,
        sizeQuantities: sizeQuantities,
      );
    } else {
      // Add new item
      currentOrderItems.add(
        OrderItem(product: product, sizeQuantities: sizeQuantities),
      );
    }

    calculateOrderTotals();
  }

  void removeProductFromOrder(String productId) {
    currentOrderItems.removeWhere((item) => item.product.id == productId);
    calculateOrderTotals();
  }

  void updateProductQuantity(
    String productId,
    Map<String, int> sizeQuantities,
  ) {
    final index = currentOrderItems.indexWhere(
      (item) => item.product.id == productId,
    );
    if (index != -1) {
      currentOrderItems[index] = OrderItem(
        product: currentOrderItems[index].product,
        sizeQuantities: sizeQuantities,
      );
      calculateOrderTotals();
    }
  }

  void calculateOrderTotals() {
    // Calculate subtotal
    double calculatedSubtotal = 0.0;
    double calculatedBrandingCost = 0.0;

    for (var item in currentOrderItems) {
      calculatedSubtotal += item.itemTotal;
      calculatedBrandingCost += item.product.brandingCost * item.totalQuantity;
    }

    subtotal.value = calculatedSubtotal;
    brandingCost.value = calculatedBrandingCost;

    // Calculate GST (assuming 2.5% CGST and 2.5% SGST = 5% total)
    final taxableAmount = calculatedSubtotal + calculatedBrandingCost;
    cgst.value = taxableAmount * 0.025;
    sgst.value = taxableAmount * 0.025;

    // Calculate total
    total.value = taxableAmount + cgst.value + sgst.value;
  }

  Future<bool> createOrder({
    String? roadArea,
    String? remarks,
    String? termsAndConditions,
  }) async {
    try {
      if (currentCustomer.value == null || currentOrderItems.isEmpty) {
        Get.snackbar('Error', 'Please select a customer and add products');
        return false;
      }

      isLoading.value = true;
      error.value = '';

      final order = Order(
        orderNo: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
        customer: currentCustomer.value!,
        items: currentOrderItems.toList(),
        subtotal: subtotal.value,
        brandingCost: brandingCost.value,
        cgst: cgst.value,
        sgst: sgst.value,
        total: total.value,
        deliveryDate: deliveryDate.value.isNotEmpty ? deliveryDate.value : null,
        deliveryTime: deliveryTime.value.isNotEmpty ? deliveryTime.value : null,
        comment: comment.value.isNotEmpty ? comment.value : null,
        createdAt: DateTime.now(),
        roadArea: roadArea,
        remarks: remarks,
        termsAndConditions: termsAndConditions,
      );

      // Example: final result = await yourGraphQLService.createOrder(order.toJson());

      // if (result != null) {
      //   orders.insert(0, result);
      //   pendingOrders.insert(0, result);
      //   clearCurrentOrder();
      //   Get.snackbar('Success', 'Order created successfully');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to create order');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Example: final result = await yourGraphQLService.updateOrderStatus(
      //   orderId,
      //   status.toString().split('.').last,
      // );

      // if (result != null) {
      //   final index = orders.indexWhere((o) => o.id == orderId);
      //   if (index != -1) {
      //     orders[index] = result;
      //   }
      //   Get.snackbar('Success', 'Order status updated');
      //   return true;
      // }
      return false;
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Error', 'Failed to update order status');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void clearCurrentOrder() {
    currentOrderItems.clear();
    currentCustomer.value = null;
    resetOrderCalculations();
    deliveryDate.value = '';
    deliveryTime.value = '';
    comment.value = '';
  }

  void resetOrderCalculations() {
    subtotal.value = 0.0;
    brandingCost.value = 0.0;
    cgst.value = 0.0;
    sgst.value = 0.0;
    total.value = 0.0;
  }

  void setDeliveryDetails(String date, String time) {
    deliveryDate.value = date;
    deliveryTime.value = time;
  }

  void setComment(String commentText) {
    comment.value = commentText;
  }
}

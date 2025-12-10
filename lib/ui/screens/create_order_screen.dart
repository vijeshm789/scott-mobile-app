import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../widgets/custom_button.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _commentController = TextEditingController();
  String? _selectedDeliveryDate;
  String? _selectedDeliveryTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.shopping_bag,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Create an Order', style: AppTextStyles.heading3),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Product Details Section
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Product Details',
                        style: AppTextStyles.heading3,
                      ),
                      CustomButton(
                        text: 'Add Another Product',
                        onPressed: () {
                          Get.toNamed('/product-catalog');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Selected products would be displayed here
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppDimensions.paddingLarge),
                      child: Text(
                        'No products added yet',
                        style: AppTextStyles.body2,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Comment Section
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Comment', style: AppTextStyles.body1),
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down),
                        onPressed: () {
                          // Toggle comment section
                        },
                      ),
                    ],
                  ),
                  TextField(
                    controller: _commentController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Add a comment...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Order Summary
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                children: [
                  _buildSummaryRow('Branding Cost', Helpers.formatCurrency(0)),
                  const Divider(),
                  _buildSummaryRow(
                    'Sub-Total',
                    Helpers.formatCurrency(3780.000),
                  ),
                  const Divider(height: 24, thickness: 2),
                  _buildSummaryRow('CGST', Helpers.formatCurrency(94.500)),
                  _buildSummaryRow('SGST', Helpers.formatCurrency(94.500)),
                  const Divider(height: 24, thickness: 2),
                  _buildSummaryRow(
                    'Total',
                    Helpers.formatCurrency(3969.000),
                    isTotal: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Delivery Details
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Delivery Date',
                              style: AppTextStyles.body1,
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () => _selectDate(context),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.divider),
                                  borderRadius: BorderRadius.circular(
                                    AppDimensions.borderRadius,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _selectedDeliveryDate ?? 'Select Date',
                                      style: AppTextStyles.body2,
                                    ),
                                    const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Deliver Time',
                              style: AppTextStyles.body1,
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () => _selectTime(context),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.divider),
                                  borderRadius: BorderRadius.circular(
                                    AppDimensions.borderRadius,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _selectedDeliveryTime ?? 'Select Time',
                                      style: AppTextStyles.body2,
                                    ),
                                    const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Place Order Button
            Padding(
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: CustomButton(
                text: 'PLACE ORDER',
                width: double.infinity,
                onPressed: _placeOrder,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.heading3
                : AppTextStyles.body1.copyWith(color: AppColors.textSecondary),
          ),
          Text(
            value,
            style: isTotal
                ? AppTextStyles.heading3
                : AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDeliveryDate = Helpers.formatDate(picked);
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDeliveryTime = picked.format(context);
      });
    }
  }

  void _placeOrder() {
    if (_selectedDeliveryDate == null || _selectedDeliveryTime == null) {
      Get.snackbar('Error', 'Please select delivery date and time');
      return;
    }

    // final orderController = Get.find<OrderController>();
    // orderController.setDeliveryDetails(_selectedDeliveryDate!, _selectedDeliveryTime!);
    // orderController.setComment(_commentController.text);
    // orderController.createOrder();

    Get.snackbar('Success', 'Order placed successfully');
    Get.back();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }
}

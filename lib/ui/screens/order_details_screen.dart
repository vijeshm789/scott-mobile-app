import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final Order order = Get.arguments as Order;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8E1),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Order Header
            Padding(
              padding: const EdgeInsets.all(AppDimensions.padding),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Order No: 36522',
                        style: AppTextStyles.heading2,
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.chat_outlined),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.phone_outlined),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text('Due on: 18/10/25', style: AppTextStyles.body2),
                  ),
                ],
              ),
            ),

            // Customer Info Card
            Container(
              margin: const EdgeInsets.all(AppDimensions.padding),
              padding: const EdgeInsets.all(AppDimensions.padding),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: const Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('DURGA RAM', style: AppTextStyles.heading3),
                        const SizedBox(height: 4),
                        Text(
                          'Total Order Value: ${Helpers.formatCurrency(24150.02)}',
                          style: AppTextStyles.body2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.padding),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Created: 18/10/25', style: AppTextStyles.caption),
              ),
            ),

            const SizedBox(height: 16),

            // Order Status
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimensions.padding,
              ),
              padding: const EdgeInsets.all(AppDimensions.padding),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('COMPLETE', style: AppTextStyles.heading3),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.borderRadiusSmall,
                      ),
                    ),
                    child: const Text(
                      'Status',
                      style: TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Product Details
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimensions.padding,
              ),
              padding: const EdgeInsets.all(AppDimensions.padding),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Product Image Placeholder
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadius,
                          ),
                        ),
                        child: const Icon(Icons.image, size: 40),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'CLASSICA-BL',
                                  style: AppTextStyles.heading3,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'R',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Design No. DN-3499',
                              style: AppTextStyles.caption,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              Helpers.formatCurrency(24150.02),
                              style: AppTextStyles.body1.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 8),
                  const Text('QTY:', style: AppTextStyles.body2),
                  const SizedBox(height: 8),
                  _buildSizeQuantityRow('S', 3),
                  _buildSizeQuantityRow('M', 1),
                  _buildSizeQuantityRow('L', 3),
                  _buildSizeQuantityRow('XL', 15),
                  _buildSizeQuantityRow('2XL', 3),
                  _buildSizeQuantityRow('3XL', 2),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeQuantityRow(String size, int quantity) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            size,
            style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
          ),
          Text('$quantity', style: AppTextStyles.body1),
        ],
      ),
    );
  }
}

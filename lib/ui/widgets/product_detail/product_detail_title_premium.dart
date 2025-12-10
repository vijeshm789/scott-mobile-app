import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductDetailTitlePremium extends StatelessWidget {
  ProductDetailTitlePremium({
    Key? key,
    required controller,
    required this.design,
  }) : _controller = controller,
       super(key: key);

  final design;
  final _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final product = _controller.product.value;
      final price = product.price;
      final isOutOfStock = product.isOutofstock ?? false;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stock Badge (Top Right Corner Style)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vendor and Product Type Badges
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (product.vendor != null && product.vendor!.isNotEmpty)
                      _buildPremiumBadge(
                        label: product.vendor.toString(),
                        icon: Icons.store_outlined,
                        color: AppColors.premiumGold,
                      ),
                    if (product.productType != null &&
                        product.productType!.isNotEmpty)
                      _buildPremiumBadge(
                        label: product.productType.toString(),
                        icon: Icons.category_outlined,
                        color: AppColors.elegantGray,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Stock Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isOutOfStock ? AppColors.error : AppColors.success,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color:
                          (isOutOfStock ? AppColors.error : AppColors.success)
                              .withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isOutOfStock
                          ? Icons.cancel_outlined
                          : Icons.check_circle_outline,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isOutOfStock ? 'OUT OF STOCK' : 'IN STOCK',
                      style: AppTextStyles.premiumBadge,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Premium Product Name
          Text(
            product.name.toString(),
            textAlign: themeController.defaultStyle(
              'textAlign',
              design['style']['textAlign'],
            ),
            style: AppTextStyles.premiumProductTitle,
          ),

          const SizedBox(height: 20),

          // Premium Price Section
          if (price != null) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Current Price
                Text(
                  '\$${price.sellingPrice?.toStringAsFixed(2) ?? '0.00'}',
                  style: AppTextStyles.premiumPrice,
                ),
                const SizedBox(width: 12),

                // Original Price (if discounted)
                if (price.compareAtPrice != null &&
                    price.compareAtPrice! > price.sellingPrice!) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      '\$${price.compareAtPrice?.toStringAsFixed(2)}',
                      style: AppTextStyles.premiumOldPrice,
                    ),
                  ),
                ],
              ],
            ),

            // Discount Badge
            if (price.compareAtPrice != null &&
                price.compareAtPrice! > price.sellingPrice!) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.accentRose, Color(0xFFE88896)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentRose.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      'SAVE ${(((price.compareAtPrice! - price.sellingPrice!) / price.compareAtPrice!) * 100).toStringAsFixed(0)}%',
                      style: AppTextStyles.premiumBadge,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'You save \$${(price.compareAtPrice! - price.sellingPrice!).toStringAsFixed(2)}',
                    style: AppTextStyles.premiumLabel.copyWith(
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ],
          ],

          // MOQ Information with Premium Styling
          if (product.moq != null && product.moq! > 1) ...[
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.softCream,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.premiumGold.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.premiumGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.shopping_basket_outlined,
                      size: 18,
                      color: AppColors.premiumGold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MINIMUM ORDER',
                          style: AppTextStyles.premiumLabel.copyWith(
                            color: AppColors.premiumGold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${product.moq} units or more',
                          style: AppTextStyles.premiumBody.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Divider
          const SizedBox(height: 24),
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.divider.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPremiumBadge({
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: AppTextStyles.premiumBadge.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

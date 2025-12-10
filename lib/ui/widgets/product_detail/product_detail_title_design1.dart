import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductDetailTitleDesign1 extends StatelessWidget {
  ProductDetailTitleDesign1({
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
    return Container(
      padding: const EdgeInsets.all(AppDimensions.padding),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.divider.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: AppColors.divider,
        ),
      ),
      child: Obx(
        () {
          final product = _controller.product.value;
          final price = product.price;
          final isOutOfStock = product.isOutofstock ?? false;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Name
              Text(
                product.name.toString(),
                textAlign: themeController.defaultStyle(
                  'textAlign',
                  design['style']['textAlign'],
                ),
                style: AppTextStyles.heading2,
              ),

              const SizedBox(height: AppDimensions.paddingSmall),

              // Vendor and Product Type Row
              Row(
                children: [
                  if (product.vendor != null && product.vendor!.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingSmall,
                        vertical: AppDimensions.paddingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.store_outlined,
                            size: AppDimensions.iconSizeSmall,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppDimensions.paddingSmall),
                          Text(
                            product.vendor.toString(),
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingSmall),
                  ],
                  if (product.productType != null &&
                      product.productType!.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingSmall,
                        vertical: AppDimensions.paddingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
                        border: Border.all(
                          color: AppColors.divider,
                        ),
                      ),
                      child: Text(
                        product.productType.toString(),
                        style: AppTextStyles.caption,
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: AppDimensions.padding),

              // Price and Stock Status Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Price Section
                  if (price != null) ...[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price',
                            style: AppTextStyles.caption,
                          ),
                          const SizedBox(height: AppDimensions.paddingSmall),
                          Row(
                            children: [
                              Text(
                                '\$${price.sellingPrice?.toStringAsFixed(2) ?? '0.00'}',
                                style: AppTextStyles.heading2.copyWith(
                                  color: AppColors.success,
                                ),
                              ),
                              if (price.compareAtPrice != null &&
                                  price.compareAtPrice! > price.sellingPrice!) ...[
                                const SizedBox(width: AppDimensions.paddingSmall),
                                Text(
                                  '\$${price.compareAtPrice?.toStringAsFixed(2)}',
                                  style: AppTextStyles.body2.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (price.compareAtPrice != null &&
                              price.compareAtPrice! > price.sellingPrice!) ...[
                            const SizedBox(height: AppDimensions.paddingSmall),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingSmall,
                                vertical: AppDimensions.paddingSmall,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.warning,
                                borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
                              ),
                              child: Text(
                                '${(((price.compareAtPrice! - price.sellingPrice!) / price.compareAtPrice!) * 100).toStringAsFixed(0)}% OFF',
                                style: AppTextStyles.caption.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],

                  // Stock Status
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.padding,
                      vertical: AppDimensions.paddingSmall,
                    ),
                    decoration: BoxDecoration(
                      color: isOutOfStock ? AppColors.error : AppColors.success,
                      borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isOutOfStock
                              ? Icons.cancel_outlined
                              : Icons.check_circle_outline,
                          size: AppDimensions.iconSizeSmall,
                          color: Colors.white,
                        ),
                        const SizedBox(width: AppDimensions.paddingSmall),
                        Text(
                          isOutOfStock ? 'Out of Stock' : 'In Stock',
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // MOQ Information
              if (product.moq != null && product.moq! > 1) ...[
                const SizedBox(height: AppDimensions.paddingSmall),
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: AppDimensions.iconSizeSmall,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: AppDimensions.paddingSmall),
                      Text(
                        'Minimum Order Quantity: ${product.moq}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

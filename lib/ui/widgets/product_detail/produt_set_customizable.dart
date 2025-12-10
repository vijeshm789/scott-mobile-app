// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductSetCustomizable extends StatelessWidget {
  const ProductSetCustomizable({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final _controller;

  @override
  Widget build(BuildContext context) {
    final productSettingController = Get.find<ProductSettingController>();
    final productSetting = productSettingController.productSetting.value;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Column(
          spacing: 10.0,
          // runSpacing: 10.0,
          children: [
            for (var variant in _controller.product.value.variants) ...[
              Container(
                // width: (MediaQuery.of(context).size.width - 52) / 2,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[850] : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isDark ? Colors.grey[700]! : AppColors.divider,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (variant.trackQuantity == true &&
                        variant.continueSellingWhenOutOfStock == false) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (int.tryParse(variant.totalQuantity.toString()) ??
                                      0) <
                                  (int.tryParse(
                                        _controller.product.value.moq
                                                ?.toString() ??
                                            '0',
                                      ) ??
                                      0)
                              ? AppColors.error.withValues(alpha: 0.1)
                              : AppColors.success.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          (int.tryParse(variant.totalQuantity.toString()) ??
                                      0) <
                                  (int.tryParse(
                                        _controller.product.value.moq
                                                ?.toString() ??
                                            '0',
                                      ) ??
                                      0)
                              ? 'Out of Stock'
                              : "${variant.preferenceVariant?.attributeFieldValue ?? ''} (${variant.totalQuantity?.toString() ?? '0'})",
                          style: TextStyle(
                            fontSize: 10.0,
                            fontWeight: FontWeight.w600,
                            color:
                                (int.tryParse(
                                          variant.totalQuantity.toString(),
                                        ) ??
                                        0) <
                                    (int.tryParse(
                                          _controller.product.value.moq
                                                  ?.toString() ??
                                              '0',
                                        ) ??
                                        0)
                                ? AppColors.error
                                : AppColors.success,
                          ),
                        ),
                      ),
                    ] else ...[
                      Text(
                        "${variant.preferenceVariant?.attributeFieldValue ?? ''}",
                        style: TextStyle(
                          fontSize: 11.0,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.grey[300]
                              : AppColors.textPrimary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Quantity',
                        labelStyle: TextStyle(
                          fontSize: 10.0,
                          color: isDark
                              ? Colors.grey[400]
                              : AppColors.textSecondary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: isDark
                                ? Colors.grey[700]!
                                : AppColors.divider,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: isDark
                                ? Colors.grey[700]!
                                : AppColors.divider,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 10,
                        ),
                        filled: true,
                        fillColor: isDark
                            ? Colors.grey[800]
                            : AppColors.background,
                      ),
                      style: TextStyle(
                        fontSize: 12.0,
                        color: isDark
                            ? Colors.grey[200]
                            : AppColors.textPrimary,
                      ),
                      keyboardType: TextInputType.number,
                      enabled:
                          (int.tryParse(variant.totalQuantity.toString()) ??
                              0) >=
                          (int.tryParse(
                                _controller.product.value.moq?.toString() ??
                                    '0',
                              ) ??
                              0),
                      onChanged: (value) {
                        _controller.selectedValue(variant.variantId, value);
                      },
                    ),
                    if (productSetting.showVariantPrice == true) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.local_offer,
                            size: 12,
                            color: AppColors.success,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${_controller.product.value.currencySymbol}${productSetting.priceDisplayType == 'mrp' ? variant.price?.mrp : variant.price?.sellingPrice}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.success,
                            ),
                          ),
                          Text(
                            ' /pc',
                            style: TextStyle(
                              fontSize: 9,
                              color: isDark
                                  ? Colors.grey[400]
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

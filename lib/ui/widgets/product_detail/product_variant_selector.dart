// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductVariantSelector extends StatelessWidget {
  const ProductVariantSelector({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final ProductDetailController _controller;

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = brightness == Brightness.dark;

    return Obx(() {
      final productVariant = _controller.product.value.productVariant ?? [];
      if (productVariant.isNotEmpty)
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < productVariant.length; i++) ...[
                _buildVariantSection(productVariant[i], isDark, i),
                if (i < productVariant.length - 1)
                  const SizedBox(height: 16),
              ],
            ],
          ),
        );
      else
        return Container();
    });
  }

  Widget _buildVariantSection(dynamic element, bool isDark, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Variant Label
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isDark
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  _getIconForVariant(element.attributeLabelName.toString()),
                  size: 16,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                element.attributeLabelName.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: isDark ? Colors.grey[300] : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        // Variant Options
        if (element.variantOptions != null &&
            element.variantOptions!.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var data in element.variantOptions!) ...[
                if (_controller.hasVariant(element, data))
                  _buildVariantOption(element, data, isDark),
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildVariantOption(
    dynamic element,
    dynamic data,
    bool isDark,
  ) {
    final isSelected = _controller.isVariantSelected(element, data);

    return GestureDetector(
      onTap: () {
        _controller.onSelectVariant({
          'variant': element.toJson(),
          'variantOption': data.toJson(),
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : isDark
                  ? Colors.grey[800]
                  : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : isDark
                    ? Colors.grey[700]!
                    : AppColors.divider,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              const Icon(
                Icons.check_circle,
                size: 16,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              data.attributeFieldValue!,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 12,
                color: isSelected
                    ? Colors.white
                    : isDark
                        ? Colors.grey[300]
                        : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForVariant(String variantName) {
    final name = variantName.toLowerCase();
    if (name.contains('size')) {
      return Icons.straighten;
    } else if (name.contains('color') || name.contains('colour')) {
      return Icons.palette;
    } else if (name.contains('material')) {
      return Icons.texture;
    } else if (name.contains('style')) {
      return Icons.style;
    } else {
      return Icons.tune;
    }
  }
}

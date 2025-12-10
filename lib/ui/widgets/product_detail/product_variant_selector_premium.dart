// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductVariantSelectorPremium extends StatelessWidget {
  const ProductVariantSelectorPremium({Key? key, required controller})
      : _controller = controller,
        super(key: key);

  final ProductDetailController _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final productVariant = _controller.product.value.productVariant ?? [];
      if (productVariant.isEmpty) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < productVariant.length; i++) ...[
            _buildPremiumVariantSection(productVariant[i], i),
            if (i < productVariant.length - 1)
              const SizedBox(height: 24),
          ],
        ],
      );
    });
  }

  Widget _buildPremiumVariantSection(dynamic element, int index) {
    final variantType = _getVariantType(element.attributeLabelName.toString());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Premium Variant Label
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              Text(
                element.attributeLabelName.toString().toUpperCase(),
                style: AppTextStyles.premiumLabel,
              ),
              const SizedBox(width: 8),
              Obx(() {
                final selectedOption = _getSelectedOption(element);
                if (selectedOption != null) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.luxuryBlack,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      selectedOption,
                      style: AppTextStyles.premiumBadge,
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            ],
          ),
        ),

        // Variant Options based on type
        if (element.variantOptions != null && element.variantOptions!.isNotEmpty)
          _buildVariantOptions(element, variantType),
      ],
    );
  }

  Widget _buildVariantOptions(dynamic element, VariantType type) {
    switch (type) {
      case VariantType.color:
        return _buildColorSwatches(element);
      case VariantType.size:
        return _buildSizeGrid(element);
      case VariantType.material:
      case VariantType.style:
        return _buildMaterialOptions(element);
      default:
        return _buildDefaultOptions(element);
    }
  }

  // Color Swatches Display
  Widget _buildColorSwatches(dynamic element) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (var data in element.variantOptions!) ...[
          if (_controller.hasVariant(element, data))
            _buildColorSwatch(element, data),
        ],
      ],
    );
  }

  Widget _buildColorSwatch(dynamic element, dynamic data) {
    final isSelected = _controller.isVariantSelected(element, data);
    final colorName = data.attributeFieldValue!.toLowerCase();
    final swatchColor = _getColorFromName(colorName);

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
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: swatchColor,
                border: Border.all(
                  color: isSelected
                      ? AppColors.luxuryBlack
                      : AppColors.divider,
                  width: isSelected ? 3 : 2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.luxuryBlack.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 24,
                      shadows: [
                        Shadow(
                          color: Colors.black45,
                          blurRadius: 4,
                        ),
                      ],
                    )
                  : null,
            ),
            const SizedBox(height: 8),
            Text(
              data.attributeFieldValue!,
              style: AppTextStyles.premiumLabel.copyWith(
                color: isSelected
                    ? AppColors.luxuryBlack
                    : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Size Grid Display
  Widget _buildSizeGrid(dynamic element) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (var data in element.variantOptions!) ...[
          if (_controller.hasVariant(element, data))
            _buildSizeOption(element, data),
        ],
      ],
    );
  }

  Widget _buildSizeOption(dynamic element, dynamic data) {
    final isSelected = _controller.isVariantSelected(element, data);
    final sizeValue = data.attributeFieldValue!;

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
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.luxuryBlack
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.luxuryBlack
                : AppColors.divider,
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.luxuryBlack.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Center(
          child: Text(
            sizeValue,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isSelected
                  ? Colors.white
                  : AppColors.luxuryBlack,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }

  // Material/Style Options Display
  Widget _buildMaterialOptions(dynamic element) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (var data in element.variantOptions!) ...[
          if (_controller.hasVariant(element, data))
            _buildMaterialOption(element, data),
        ],
      ],
    );
  }

  Widget _buildMaterialOption(dynamic element, dynamic data) {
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          gradient: isSelected
              ? AppColors.premiumGradient
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.premiumGold
                : AppColors.divider,
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.premiumGold.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              const Icon(
                Icons.check_circle,
                size: 18,
                color: AppColors.premiumGold,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              data.attributeFieldValue!,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : AppColors.luxuryBlack,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Default Options Display
  Widget _buildDefaultOptions(dynamic element) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (var data in element.variantOptions!) ...[
          if (_controller.hasVariant(element, data))
            _buildDefaultOption(element, data),
        ],
      ],
    );
  }

  Widget _buildDefaultOption(dynamic element, dynamic data) {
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
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.luxuryBlack
              : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? AppColors.luxuryBlack
                : AppColors.divider,
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.luxuryBlack.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Text(
          data.attributeFieldValue!,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? Colors.white
                : AppColors.luxuryBlack,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  // Helper Methods
  VariantType _getVariantType(String variantName) {
    final name = variantName.toLowerCase();
    if (name.contains('color') || name.contains('colour')) {
      return VariantType.color;
    } else if (name.contains('size')) {
      return VariantType.size;
    } else if (name.contains('material')) {
      return VariantType.material;
    } else if (name.contains('style')) {
      return VariantType.style;
    }
    return VariantType.other;
  }

  String? _getSelectedOption(dynamic element) {
    try {
      for (var data in element.variantOptions!) {
        if (_controller.isVariantSelected(element, data)) {
          return data.attributeFieldValue!;
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Color _getColorFromName(String colorName) {
    final colorMap = {
      'red': const Color(0xFFE53935),
      'blue': const Color(0xFF1E88E5),
      'green': const Color(0xFF43A047),
      'yellow': const Color(0xFFFDD835),
      'orange': const Color(0xFFFB8C00),
      'purple': const Color(0xFF8E24AA),
      'pink': const Color(0xFFD81B60),
      'brown': const Color(0xFF6D4C41),
      'black': const Color(0xFF212121),
      'white': const Color(0xFFFAFAFA),
      'gray': const Color(0xFF9E9E9E),
      'grey': const Color(0xFF9E9E9E),
      'navy': const Color(0xFF1A237E),
      'beige': const Color(0xFFF5F5DC),
      'gold': const Color(0xFFFFD700),
      'silver': const Color(0xFFC0C0C0),
      'maroon': const Color(0xFF880E4F),
      'teal': const Color(0xFF00897B),
      'lime': const Color(0xFFC0CA33),
      'indigo': const Color(0xFF3949AB),
    };

    for (var entry in colorMap.entries) {
      if (colorName.contains(entry.key)) {
        return entry.value;
      }
    }

    // Default color if not found
    return AppColors.elegantGray;
  }
}

enum VariantType {
  color,
  size,
  material,
  style,
  other,
}

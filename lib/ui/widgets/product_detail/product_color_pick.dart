// ignore_for_file: deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductColorPick extends StatelessWidget {
  const ProductColorPick({Key? key, required controller})
    : _controller = controller,
      super(key: key);
  final _controller;

  @override
  Widget build(BuildContext context) {
    final productSettingController = Get.find<ProductSettingController>();
    final productSetting = productSettingController.productSetting.value;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Obx(() {
      int totalQuantity = _controller.calculateTotalQuantity();
      var userId = GetStorage().read('utoken');

      return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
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
                    Icons.palette,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "Select ${_controller.product.value.preferenceVariant.attributeLabelName}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isDark ? Colors.grey[300] : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Color Options
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: List.generate(
                _controller.product.value.packVariant?.length ?? 0,
                (fieldIndex) {
                  final fieldValue = _controller.product.value.packVariant![fieldIndex];

                  bool isSelected = _controller.attributeFieldValues.any(
                    (attr) =>
                        attr['attributeFieldValueId'] == fieldValue.attributeFieldValueId &&
                        attr['color'] == fieldValue.fieldValue,
                  );

                  return GestureDetector(
                    onTap: () {
                      if (_controller.attributeFieldValues.isNotEmpty) {
                        _controller.updateDefaultColor(fieldValue);
                      } else {
                        _controller.selectedColorVariants(fieldValue);
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: fieldValue.colorCode != null
                          ? Container(
                              width: 44.0,
                              height: 44.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(
                                  int.parse(
                                    fieldValue.colorCode!.replaceFirst('#', '0xFF'),
                                  ),
                                ),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : isDark
                                      ? Colors.grey[600]!
                                      : AppColors.divider,
                                  width: isSelected ? 3.0 : 2.0,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(alpha: 0.4),
                                          blurRadius: 8,
                                          spreadRadius: 1,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: isSelected
                                  ? Center(
                                      child: Container(
                                        width: 18,
                                        height: 18,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          size: 12,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    )
                                  : null,
                            )
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : isDark
                                    ? Colors.grey[800]
                                    : Colors.white,
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : isDark
                                      ? Colors.grey[700]!
                                      : AppColors.divider,
                                  width: isSelected ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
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
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isSelected) ...[
                                    const Icon(
                                      Icons.check_circle,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Text(
                                    fieldValue.fieldValue,
                                    style: TextStyle(
                                      fontSize: 11.0,
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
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
                    ),
                  );
                },
              ),
            ),

            if (_controller.product.value.showPriceAfterLogin == false ||
                (_controller.product.value.showPriceAfterLogin == true && userId != null)) ...[
              const SizedBox(height: 20),

              // Selected Colors Section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                    ? AppColors.success.withValues(alpha: 0.15)
                    : AppColors.success.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 16,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Selected Items',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              ..._controller.attributeFieldValues.map((field) {
                bool isDefault = _controller.attributeFieldValues.first == field;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[850] : Colors.white,
                    border: Border.all(
                      color: isDark ? Colors.grey[700]! : AppColors.divider,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Color Header
                      Container(
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: isDark
                            ? AppColors.primary.withValues(alpha: 0.15)
                            : AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(7.0),
                            topRight: Radius.circular(7.0),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                if (field['colorCode'] != null)
                                  Container(
                                    width: 20.0,
                                    height: 20.0,
                                    margin: const EdgeInsets.only(right: 8.0),
                                    decoration: BoxDecoration(
                                      color: Color(
                                        int.parse(field['colorCode'].replaceFirst('#', '0xFF')),
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isDark ? Colors.grey[600]! : AppColors.divider,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                Text(
                                  "${field['color']}",
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Obx(() {
                                  var remainingColors = _controller.getRemainingColors();
                                  if (remainingColors.isEmpty) return const SizedBox.shrink();

                                  return GestureDetector(
                                    onTap: () {
                                      _showColorChangeDialog(context, remainingColors, field, isDark);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                        vertical: 6.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isDark
                                          ? AppColors.info.withValues(alpha: 0.2)
                                          : AppColors.info.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(6.0),
                                        border: Border.all(
                                          color: AppColors.info.withValues(alpha: 0.5),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.swap_horiz,
                                            color: AppColors.info,
                                            size: 12.0,
                                          ),
                                          const SizedBox(width: 4.0),
                                          Text(
                                            'Change',
                                            style: TextStyle(
                                              color: AppColors.info,
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                                if (!isDefault) ...[
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () {
                                      _controller.removeColor(field['color']);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: isDark
                                          ? AppColors.error.withValues(alpha: 0.2)
                                          : AppColors.error.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        color: AppColors.error,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),

                      if (field['isCustomizable'] == true) ...[
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: List.generate(
                              (field['availableSize'] as List).length,
                              (sizeIndex) {
                                var sizeInfo = field['availableSize'][sizeIndex];
                                String size = sizeInfo['size'];
                                String totalQuantity = sizeInfo['totalQuantity'].toString();
                                String sellingPrice = productSetting.priceDisplayType == 'mrp'
                                    ? sizeInfo['mrp'].toString()
                                    : sizeInfo['sellingPrice'].toString();
                                TextEditingController controller =
                                    field['inputValues'][sizeIndex]['value'];
                                bool showQuantity = sizeInfo['trackQuantity'] == true &&
                                    sizeInfo['continueSellingWhenOutOfStock'] == false;

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 8.0),
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.grey[800] : AppColors.background,
                                    borderRadius: BorderRadius.circular(6.0),
                                    border: Border.all(
                                      color: isDark ? Colors.grey[700]! : AppColors.divider,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Size',
                                                  style: TextStyle(
                                                    fontSize: 9.0,
                                                    color: isDark
                                                      ? Colors.grey[400]
                                                      : AppColors.textSecondary,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  size,
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.w600,
                                                    color: isDark ? Colors.white : AppColors.textPrimary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (showQuantity)
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 6,
                                                vertical: 3,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.warning.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                '$totalQuantity in stock',
                                                style: TextStyle(
                                                  fontSize: 9.0,
                                                  color: AppColors.warning,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      TextField(
                                        controller: controller,
                                        decoration: InputDecoration(
                                          labelText: 'Quantity',
                                          labelStyle: TextStyle(
                                            fontSize: 10.0,
                                            color: isDark
                                              ? Colors.grey[400]
                                              : AppColors.textSecondary,
                                          ),
                                          filled: true,
                                          fillColor: isDark ? Colors.grey[850] : Colors.white,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: BorderSide(
                                              color: isDark ? Colors.grey[700]! : AppColors.divider,
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: BorderSide(
                                              color: isDark ? Colors.grey[700]! : AppColors.divider,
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
                                            vertical: 10.0,
                                            horizontal: 10.0,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? Colors.white : AppColors.textPrimary,
                                        ),
                                        keyboardType: TextInputType.number,
                                        onChanged: (value) {
                                          _controller.updateQuantity(
                                            field['color'],
                                            size,
                                            value,
                                          );
                                        },
                                      ),
                                      if (productSetting.showVariantPrice == true) ...[
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.local_offer,
                                              size: 11,
                                              color: AppColors.success,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${_controller.product.value.currencySymbol}$sellingPrice',
                                              style: TextStyle(
                                                fontSize: 11.0,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.success,
                                              ),
                                            ),
                                            Text(
                                              '/pc',
                                              style: TextStyle(
                                                fontSize: 9.0,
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
                                );
                              },
                            ),
                          ),
                        ),
                      ],

                      if (field['isCustomizable'] == false) ...[
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                field['isAssorted'] == false
                                    ? "1 Set: ${field['setQuantity']} Pieces"
                                    : field['isAssorted'] == true
                                    ? "1 Set: ${field['setQuantity']} Pieces; Assorted ${field['fieldValue']}"
                                    : "",
                                style: TextStyle(
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.grey[300] : AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (var variant in field['availableSize']) ...[
                                    Text(
                                      "${variant['size']} = ${variant['moq']}",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: isDark ? Colors.grey[400] : AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Quantity",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.0,
                                      color: isDark ? Colors.grey[300] : AppColors.textPrimary,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.grey[800] : AppColors.background,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: isDark ? Colors.grey[700]! : AppColors.divider,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              var value = int.parse(field['value'].text) - 1;
                                              if (value > 0) {
                                                _controller.updateQuantity(
                                                  field['color'],
                                                  null,
                                                  value.toString(),
                                                );
                                              }
                                            },
                                            borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(6),
                                              bottomLeft: Radius.circular(6),
                                            ),
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              child: Icon(
                                                Icons.remove,
                                                size: 16,
                                                color: AppColors.error,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isDark
                                              ? AppColors.primary.withValues(alpha: 0.2)
                                              : AppColors.primary.withValues(alpha: 0.1),
                                            border: Border.symmetric(
                                              vertical: BorderSide(
                                                color: isDark ? Colors.grey[700]! : AppColors.divider,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            field['value'].text,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                        Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              var value = int.parse(field['value'].text) + 1;
                                              _controller.updateQuantity(
                                                field['color'],
                                                null,
                                                value.toString(),
                                              );
                                            },
                                            borderRadius: const BorderRadius.only(
                                              topRight: Radius.circular(6),
                                              bottomRight: Radius.circular(6),
                                            ),
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              child: Icon(
                                                Icons.add,
                                                size: 16,
                                                color: AppColors.success,
                                              ),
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
                      ],
                    ],
                  ),
                );
              }).toList(),

              Obx(() {
                var remainingColors = _controller.getRemainingColors();
                if (remainingColors.isEmpty) return const SizedBox.shrink();

                return GestureDetector(
                  onTap: () {
                    _showAddColorDialog(context, remainingColors, isDark);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: isDark
                        ? AppColors.secondary.withValues(alpha: 0.15)
                        : AppColors.secondary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: AppColors.secondary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add_circle,
                          size: 16.0,
                          color: AppColors.secondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Add Another Color',
                          style: TextStyle(
                            fontSize: 12.0,
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 16),

              // Total Quantity
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                    ? AppColors.success.withValues(alpha: 0.15)
                    : AppColors.success.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.inventory,
                      size: 16,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Total Quantity: ',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '$totalQuantity',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  void _showColorChangeDialog(BuildContext context, List remainingColors, dynamic field, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          backgroundColor: isDark ? Colors.grey[850] : Colors.white,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isDark
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(Icons.palette, color: AppColors.primary, size: 16),
              ),
              const SizedBox(width: 8),
              Text(
                'Change Color',
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          content: Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: List.generate(remainingColors.length, (fieldIndex) {
              final fieldValue = remainingColors[fieldIndex];
              return GestureDetector(
                onTap: () {
                  _controller.selectedColorVariantsbyIndex(
                    fieldValue,
                    field,
                    context,
                    field,
                  );
                },
                child: fieldValue['colorCode'] != null
                    ? Container(
                        width: 40.0,
                        height: 40.0,
                        decoration: BoxDecoration(
                          color: Color(
                            int.parse(fieldValue['colorCode']!.replaceFirst('#', '0xFF')),
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? Colors.grey[600]! : AppColors.divider,
                            width: 2,
                          ),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[800] : Colors.white,
                          border: Border.all(
                            color: isDark ? Colors.grey[700]! : AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        child: Text(
                          fieldValue['fieldValue'],
                          style: TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ),
              );
            }),
          ),
        );
      },
    );
  }

  void _showAddColorDialog(BuildContext context, List remainingColors, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          backgroundColor: isDark ? Colors.grey[850] : Colors.white,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isDark
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(Icons.palette, color: AppColors.primary, size: 16),
              ),
              const SizedBox(width: 8),
              Text(
                'Select Another Color',
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          content: Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: List.generate(remainingColors.length, (fieldIndex) {
              final fieldValue = remainingColors[fieldIndex];
              return GestureDetector(
                onTap: () {
                  _controller.selectedColorVariants(fieldValue);
                  Navigator.pop(context);
                },
                child: fieldValue['colorCode'] != null
                    ? Container(
                        width: 40.0,
                        height: 40.0,
                        decoration: BoxDecoration(
                          color: Color(
                            int.parse(fieldValue['colorCode']!.replaceFirst('#', '0xFF')),
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? Colors.grey[600]! : AppColors.divider,
                            width: 2,
                          ),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[800] : Colors.white,
                          border: Border.all(
                            color: isDark ? Colors.grey[700]! : AppColors.divider,
                          ),
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        child: Text(
                          fieldValue['fieldValue'],
                          style: TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ),
              );
            }),
          ),
        );
      },
    );
  }
}

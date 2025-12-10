import 'package:flutter/material.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ProductQuantityUpdate extends StatelessWidget {
  const ProductQuantityUpdate({
    Key? key,
    this.tag,
    this.size,
    required controller,
  }) : _controller = controller,
       super(key: key);
  final String? tag;
  final _controller;
  final dynamic size;

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Info Section
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _controller.product.value.type == 'pack'
                          ? Icons.inventory_2
                          : Icons.shopping_bag,
                      color: AppColors.primary,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _controller.product.value.type == 'pack'
                            ? "1 Pack: ${_controller.product.value.packQuantity.totalQuantity} Pieces"
                            : _controller.product.value.type == 'set' &&
                                  _controller.product.value.isAssorted == false
                            ? "1 Set: ${_controller.product.value.setQuantity.totalQuantity} Pieces"
                            : _controller.product.value.type == 'set' &&
                                  _controller.product.value.isAssorted == true
                            ? "1 Set: ${_controller.product.value.setQuantity.totalQuantity} Pieces; Assorted ${_controller.product.value.preferenceVariant.attributeLabelName}"
                            : "",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_controller.product.value.type == 'pack' ||
                    _controller.product.value.type == 'set') ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _controller.product.value.type == 'pack'
                        ? _controller.product.value.packQuantity.setQuantities
                            .map<Widget>((setQuantity) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.grey[800] : Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: isDark
                                    ? Colors.grey[700]!
                                    : AppColors.divider,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    setQuantity.fieldValue,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  ...setQuantity.variantQuantites
                                      .map<Widget>((variant) {
                                    return Text(
                                      "${variant.attributeFieldValue}:${variant.moq} ",
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: isDark
                                          ? Colors.grey[400]
                                          : AppColors.textSecondary,
                                      ),
                                    );
                                  }).toList(),
                                ],
                              ),
                            );
                          }).toList()
                        : _controller.product.value.type == 'set'
                            ? _controller
                                .product.value.setQuantity.variantQuantites
                                .map<Widget>((variant) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.grey[800] : Colors.white,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: isDark
                                        ? Colors.grey[700]!
                                        : AppColors.divider,
                                    ),
                                  ),
                                  child: Text(
                                    "${variant.attributeFieldValue} = ${variant.moq}",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: isDark
                                        ? Colors.grey[300]
                                        : AppColors.textSecondary,
                                    ),
                                  ),
                                );
                              }).toList()
                            : [],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Quantity Selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Quantity",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: isDark ? Colors.grey[300] : AppColors.textPrimary,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[800] : AppColors.background,
                  borderRadius: BorderRadius.circular(8),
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
                          _controller.quantityMinus(
                            size == null ? 0 : size,
                            _controller.product.value,
                          );
                        },
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          bottomLeft: Radius.circular(8),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Icon(
                            Icons.remove,
                            size: 18,
                            color: AppColors.error,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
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
                        size == null ? '0' : size.toString(),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          _controller.quantityAdd(
                            size == null ? 0 : size,
                            _controller.product.value,
                          );
                        },
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Icon(
                            Icons.add,
                            size: 18,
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
    );
  }
}

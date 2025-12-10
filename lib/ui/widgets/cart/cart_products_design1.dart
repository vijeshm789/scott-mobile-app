// ignore_for_file: invalid_use_of_protected_member, unnecessary_null_comparison

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/cached_network_image.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CartProductsDesign1 extends StatelessWidget {
  CartProductsDesign1({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final CartController _controller;
  final productSettingController = Get.find<ProductSettingController>();

  @override
  Widget build(BuildContext context) {
    final productSetting = productSettingController.productSetting.value;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Obx(() {
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        physics: ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Cart Items (${_controller.productList.value.length})",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Color(0xFF1C1C1E),
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            ..._controller.productList.value.map<Widget>((product) {
              return Container(
                margin: const EdgeInsets.only(bottom: 16.0),
                decoration: BoxDecoration(
                  color: isDark ? Color(0xFF1C1C1E) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Color(0xFF38383A) : Color(0xFFE5E5EA),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? Colors.black.withOpacity(0.3)
                          : Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Image
                            GestureDetector(
                              onTap: () {
                                if (product.pricingType != 'free') {
                                  Get.toNamed('/detail', arguments: product);
                                }
                              },
                              child: Container(
                                width: 90,
                                height: 110,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isDark
                                        ? Color(0xFF38383A)
                                        : Color(0xFFE5E5EA),
                                    width: 1,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(11),
                                  child: CachedNetworkImageWidget(
                                    image:
                                        productImageUrl +
                                        product.image.imageId +
                                        '/' +
                                        "78-102" +
                                        "/" +
                                        product.image.imageName,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (product.pricingType != 'free') {
                                        Get.toNamed(
                                          '/detail',
                                          arguments: product,
                                        );
                                      }
                                    },
                                    child: Text(
                                      product.productName,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? Colors.white
                                            : Color(0xFF1C1C1E),
                                        letterSpacing: -0.2,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  if (product.sTypename == 'product') ...[
                                    if (product.productVariant != null &&
                                        product.productVariant!.isNotEmpty)
                                      for (var element
                                          in product.productVariant!)
                                        Text(
                                          "${element.attributeLabelName} : ${element.attributeFieldValue}",
                                        ),
                                    SizedBox(height: 5),
                                  ],
                                  if (product.sTypename == "pack" &&
                                      product.isCustomizable == true) ...[
                                    if (product.setIsCustomizable == false) ...[
                                      Container(
                                        margin: EdgeInsets.only(bottom: 5),
                                        child: Text(
                                          "1 Set = ${product.setQuantityValue} Pieces; ${getSetQuantity(product.variants)}",
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ),
                                    ] else if (product.isAssorted == true) ...[
                                      Container(
                                        child: Text(
                                          "1 Set = ${product.setQuantityValue} Pieces; Assorted ${product.preferenceVariant!.attributeLabelName};",
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                  if (product.sTypename == 'set' &&
                                      product.isCustomizable == false &&
                                      product.isAssorted == true)
                                    Container(
                                      child: Text(
                                        "1 Set = ${product.moq} Pieces; Assorted ${product.setQuantity!.variantType};",
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  if (product.sTypename == 'set' &&
                                      product.isCustomizable == false &&
                                      product.isAssorted == false)
                                    Container(
                                      margin: EdgeInsets.only(bottom: 5),
                                      child: Text(
                                        "1 Set = ${product.moq} Pieces; ${getSetQuantity(product.setQuantity!.variantQuantites)}",
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  if (product.sTypename == 'pack' &&
                                      product.isCustomizable == false) ...[
                                    Container(
                                      margin: EdgeInsets.only(bottom: 3),
                                      child: Text(
                                        "1 Pack = ${product.moq} Pieces;",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                    if (product.packQuantity!.setQuantities !=
                                            null &&
                                        product
                                            .packQuantity!
                                            .setQuantities!
                                            .isNotEmpty)
                                      for (var qty
                                          in product
                                              .packQuantity!
                                              .setQuantities!)
                                        Container(
                                          margin: EdgeInsets.only(bottom: 3),
                                          child: Text(
                                            "${qty.attributeFieldValue}: ${getSetQuantity(qty.variantQuantites)}",
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                  ],
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      if (productSetting.priceDisplayType ==
                                          'mrp') ...[
                                        Text(
                                          product.price.currencySymbol +
                                              product.price.mrp.toString() +
                                              (product.sTypename == "pack" ||
                                                      product.sTypename == "set"
                                                  ? " / Piece"
                                                  : ""),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                            color: isDark
                                                ? Colors.white
                                                : Color(0xFF1C1C1E),
                                          ),
                                        ),
                                      ] else ...[
                                        Text(
                                          product.price.currencySymbol +
                                              product.price.sellingPrice
                                                  .toString() +
                                              (product.sTypename == "pack" ||
                                                      product.sTypename == "set"
                                                  ? " / Piece"
                                                  : ""),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                            color: isDark
                                                ? Colors.white
                                                : Color(0xFF1C1C1E),
                                          ),
                                        ),
                                      ],
                                      const SizedBox(width: 6),
                                      if (productSetting.priceDisplayType ==
                                              'mrp-and-selling-price' &&
                                          product.sTypename != "pack" &&
                                          product.sTypename != "set") ...[
                                        Text(
                                          product.price.currencySymbol +
                                              product.price.mrp.toString(),
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            fontSize: 13,
                                            color: isDark
                                                ? Colors.white54
                                                : Colors.black45,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                      ],
                                      if (product.price.discount != null &&
                                          product.price.discount > 0)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.green.shade50,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            border: Border.all(
                                              color: Colors.green.shade300,
                                              width: 1,
                                            ),
                                          ),
                                          child: Text(
                                            '${product.price.discount}% OFF',
                                            style: TextStyle(
                                              color: Colors.green.shade700,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 11,
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(
                                        0.08,
                                      ),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      "Total: ${product.price.currencySymbol}${product.totalPrice.toString()}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        color: AppColors.primary,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                  ),
                                  if (product.discount != null) ...[
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.green.shade50,
                                            Colors.green.shade100,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.green.shade300,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.green,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.local_offer,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                if (product.discount!.title !=
                                                    null)
                                                  Text(
                                                    product.discount!.title!,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          Colors.green.shade800,
                                                    ),
                                                  ),
                                                if (product
                                                        .discount!
                                                        .discountPrice !=
                                                    null)
                                                  Text(
                                                    "You save ${product.price.currencySymbol}${product.discount!.discountPrice}",
                                                    style: TextStyle(
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          Colors.green.shade700,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (product.pricingType != 'free') ...[
                                    const SizedBox(height: 10),
                                    if ((product.sTypename == "pack" &&
                                            product.isCustomizable == false) ||
                                        (product.sTypename == "pack" &&
                                            product.isCustomizable == true &&
                                            product.setIsCustomizable ==
                                                false) ||
                                        (product.sTypename == "set" &&
                                            product.isCustomizable == false) ||
                                        (product.sTypename == "set" &&
                                            product.isAssorted == true) ||
                                        product.sTypename == "product")
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            "QTY:",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: isDark
                                                  ? Colors.white
                                                  : Color(0xFF1C1C1E),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? Color(0xFF2C2C2E)
                                                  : Color(0xFFF2F2F7),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: isDark
                                                    ? Color(0xFF38383A)
                                                    : Color(0xFFE5E5EA),
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Material(
                                                  color: Colors.transparent,
                                                  child: InkWell(
                                                    onTap: () {
                                                      if (product.quantity >
                                                          1) {
                                                        _controller
                                                            .updateProductQuantityReduce(
                                                              product.sId,
                                                              product.variantId,
                                                              product.quantity ??
                                                                  0,
                                                              product,
                                                            );
                                                      }
                                                    },
                                                    borderRadius:
                                                        BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                10,
                                                              ),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            vertical: 10,
                                                            horizontal: 12,
                                                          ),
                                                      child: Icon(
                                                        Icons.remove,
                                                        size: 16,
                                                        color: isDark
                                                            ? Colors.white70
                                                            : Color(0xFF3C3C43),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 10,
                                                        horizontal: 16,
                                                      ),
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    product.quantity.toString(),
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: isDark
                                                          ? Colors.white
                                                          : Color(0xFF1C1C1E),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  child: InkWell(
                                                    onTap: () {
                                                      _controller
                                                          .updateProductQuantityAdd(
                                                            product.sId,
                                                            product.variantId,
                                                            product.quantity ??
                                                                0,
                                                            product,
                                                          );
                                                    },
                                                    borderRadius:
                                                        BorderRadius.only(
                                                          topRight:
                                                              Radius.circular(
                                                                10,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            vertical: 10,
                                                            horizontal: 12,
                                                          ),
                                                      child: Icon(
                                                        Icons.add,
                                                        size: 16,
                                                        color: isDark
                                                            ? Colors.white70
                                                            : Color(0xFF3C3C43),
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
                                  const SizedBox(height: 10),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (product.pricingType != 'free') ...[
                          const SizedBox(height: 10),
                          if ((product.sTypename == "pack" &&
                                  product.isCustomizable == true &&
                                  product.setIsCustomizable == true) ||
                              (product.sTypename == "set" &&
                                  product.isCustomizable == true))
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Variants Section Header
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.tune,
                                        size: 16,
                                        color: AppColors.primary,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        "Select Variants",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? Colors.white
                                              : Color(0xFF1C1C1E),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Variants Grid
                                Wrap(
                                  spacing: 12.0,
                                  runSpacing: 12.0,
                                  children: product.variants.map<Widget>((
                                    variant,
                                  ) {
                                    final isOutOfStock =
                                        variant.trackQuantity == true &&
                                        variant.continueSellingWhenOutOfStock ==
                                            false &&
                                        variant.totalQuantity <= 0;
                                    final isLowStock =
                                        variant.trackQuantity == true &&
                                        variant.continueSellingWhenOutOfStock ==
                                            false &&
                                        variant.totalQuantity > 0 &&
                                        variant.totalQuantity <= 5;

                                    return Container(
                                      padding: const EdgeInsets.all(12.0),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? Color(0xFF2C2C2E)
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isOutOfStock
                                              ? Colors.red.withValues(
                                                  alpha: 0.3,
                                                )
                                              : isDark
                                              ? Color(0xFF38383A)
                                              : Color(0xFFE5E5EA),
                                          width: 1.5,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: isDark
                                                ? Colors.black.withValues(
                                                    alpha: 0.2,
                                                  )
                                                : Colors.black.withValues(
                                                    alpha: 0.04,
                                                  ),
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Variant Name and Stock
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  variant.attributeFieldValue,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 13,
                                                    color: isDark
                                                        ? Colors.white
                                                        : Color(0xFF1C1C1E),
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          // Stock Indicator
                                          if (variant.trackQuantity == true &&
                                              variant.continueSellingWhenOutOfStock ==
                                                  false) ...[
                                            const SizedBox(height: 6),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: isOutOfStock
                                                    ? Colors.red.withValues(
                                                        alpha: 0.1,
                                                      )
                                                    : isLowStock
                                                    ? Colors.orange.withValues(
                                                        alpha: 0.1,
                                                      )
                                                    : Colors.green.withValues(
                                                        alpha: 0.1,
                                                      ),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    isOutOfStock
                                                        ? Icons.error_outline
                                                        : Icons
                                                              .inventory_2_outlined,
                                                    size: 12,
                                                    color: isOutOfStock
                                                        ? Colors.red
                                                        : isLowStock
                                                        ? Colors.orange.shade700
                                                        : Colors.green.shade700,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    isOutOfStock
                                                        ? 'Out of Stock'
                                                        : 'Stock: ${variant.totalQuantity}',
                                                    style: TextStyle(
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: isOutOfStock
                                                          ? Colors.red
                                                          : isLowStock
                                                          ? Colors
                                                                .orange
                                                                .shade700
                                                          : Colors
                                                                .green
                                                                .shade700,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                          const SizedBox(height: 10),
                                          // Quantity Controls
                                          Row(
                                            children: [
                                              Text(
                                                "Qty:",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: isDark
                                                      ? Colors.white70
                                                      : Color(0xFF3C3C43),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? Color(0xFF1C1C1E)
                                                        : Color(0xFFF2F2F7),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                    border: Border.all(
                                                      color: isDark
                                                          ? Color(0xFF38383A)
                                                          : Color(0xFFE5E5EA),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      // Decrease Button
                                                      Material(
                                                        color:
                                                            Colors.transparent,
                                                        child: InkWell(
                                                          onTap:
                                                              isOutOfStock ||
                                                                  (variant.quantity ??
                                                                          0) <=
                                                                      0
                                                              ? null
                                                              : () {
                                                                  int
                                                                  currentQty =
                                                                      variant
                                                                          .quantity ??
                                                                      0;
                                                                  if (currentQty >
                                                                      0) {
                                                                    _controller.updateProductQuantityWithInput(
                                                                      product
                                                                          .sId,
                                                                      variant
                                                                          .variantId,
                                                                      currentQty -
                                                                          1,
                                                                      product
                                                                          .setId,
                                                                    );
                                                                  }
                                                                },
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                topLeft:
                                                                    Radius.circular(
                                                                      8,
                                                                    ),
                                                                bottomLeft:
                                                                    Radius.circular(
                                                                      8,
                                                                    ),
                                                              ),
                                                          child: Container(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  vertical: 6,
                                                                  horizontal: 8,
                                                                ),
                                                            child: Icon(
                                                              Icons.remove,
                                                              size: 14,
                                                              color:
                                                                  isOutOfStock ||
                                                                      (variant.quantity ??
                                                                              0) <=
                                                                          0
                                                                  ? (isDark
                                                                        ? Colors
                                                                              .white24
                                                                        : Colors
                                                                              .black26)
                                                                  : (isDark
                                                                        ? Colors
                                                                              .white70
                                                                        : Color(
                                                                            0xFF3C3C43,
                                                                          )),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      // Quantity Display
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 6,
                                                                horizontal: 4,
                                                              ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            (variant.quantity ??
                                                                    0)
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: isDark
                                                                  ? Colors.white
                                                                  : Color(
                                                                      0xFF1C1C1E,
                                                                    ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      // Increase Button
                                                      Material(
                                                        color:
                                                            Colors.transparent,
                                                        child: InkWell(
                                                          onTap: isOutOfStock
                                                              ? null
                                                              : () {
                                                                  int
                                                                  currentQty =
                                                                      variant
                                                                          .quantity ??
                                                                      0;
                                                                  _controller.updateProductQuantityWithInput(
                                                                    product.sId,
                                                                    variant
                                                                        .variantId,
                                                                    currentQty +
                                                                        1,
                                                                    product
                                                                        .setId,
                                                                  );
                                                                },
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                topRight:
                                                                    Radius.circular(
                                                                      8,
                                                                    ),
                                                                bottomRight:
                                                                    Radius.circular(
                                                                      8,
                                                                    ),
                                                              ),
                                                          child: Container(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  vertical: 6,
                                                                  horizontal: 8,
                                                                ),
                                                            child: Icon(
                                                              Icons.add,
                                                              size: 14,
                                                              color:
                                                                  isOutOfStock
                                                                  ? (isDark
                                                                        ? Colors
                                                                              .white24
                                                                        : Colors
                                                                              .black26)
                                                                  : AppColors
                                                                        .primary,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          // Price Display
                                          if (productSetting.showVariantPrice ==
                                              true) ...[
                                            const SizedBox(height: 8),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary
                                                    .withValues(alpha: 0.08),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.payments_outlined,
                                                    size: 12,
                                                    color: AppColors.primary,
                                                  ),
                                                  SizedBox(width: 4),
                                                  if (productSetting
                                                          .priceDisplayType ==
                                                      'mrp')
                                                    Text(
                                                      '${product.price.currencySymbol}${variant.mrp} / Pc',
                                                      style: TextStyle(
                                                        color:
                                                            AppColors.primary,
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    )
                                                  else
                                                    Text(
                                                      '${product.price.currencySymbol}${variant.sellingPrice} / Pc',
                                                      style: TextStyle(
                                                        color:
                                                            AppColors.primary,
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          const SizedBox(height: 10),
                        ],
                        if (product.pricingType != 'free') ...[
                          // Modern Action Buttons Section
                          Container(
                            padding: EdgeInsets.only(top: 12),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: isDark
                                      ? Color(0xFF38383A)
                                      : Color(0xFFE5E5EA),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        showModalBottomSheet(
                                          context: context,
                                          backgroundColor: Colors.transparent,
                                          builder: (BuildContext context) {
                                            return Container(
                                              padding: const EdgeInsets.all(
                                                24.0,
                                              ),
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? Color(0xFF1C1C1E)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(20),
                                                  topRight: Radius.circular(20),
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Remove Item?",
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: isDark
                                                          ? Colors.white
                                                          : Color(0xFF1C1C1E),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 12),
                                                  Text(
                                                    "Are you sure you want to remove this item from your cart?",
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      color: isDark
                                                          ? Colors.white70
                                                          : Color(0xFF3C3C43),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 24),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        },
                                                        child: Text(
                                                          "Cancel",
                                                          style: TextStyle(
                                                            color: isDark
                                                                ? Colors.white70
                                                                : Color(
                                                                    0xFF3C3C43,
                                                                  ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(width: 12),
                                                      ElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                          _controller
                                                              .removeProduct(
                                                                product.sId,
                                                                product.setId,
                                                              );
                                                        },
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.red,
                                                          foregroundColor:
                                                              Colors.white,
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal: 24,
                                                                vertical: 12,
                                                              ),
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                          ),
                                                        ),
                                                        child: const Text(
                                                          "Remove",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? Color(0xFF2C2C2E)
                                              : Color(0xFFF2F2F7),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: Colors.red.withOpacity(0.3),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              CupertinoIcons.trash,
                                              size: 18,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              "Remove",
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      );
    });
  }

  getSetQuantity(setQuantity) {
    var quantity = '';
    if (setQuantity != null && setQuantity.isNotEmpty)
      for (var element in setQuantity) {
        quantity += '${element.attributeFieldValue} = ${element.moq}; ';
      }
    return quantity;
  }
}

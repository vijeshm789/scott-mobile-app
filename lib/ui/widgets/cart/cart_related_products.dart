// ignore_for_file: unnecessary_null_comparison, invalid_use_of_protected_member, deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/config/config.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';
import 'package:scott_mobile_app/controllers/product_setting_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class CartRelatedProductsV1 extends StatelessWidget {
  const CartRelatedProductsV1({Key? key, required controller})
    : _controller = controller,
      super(key: key);
  final CartController _controller;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Modern Section Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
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
                  "Similar Products",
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
          // Horizontal Scrollable Products
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: _controller.relatedProducts.value.length,
              itemBuilder: (context, index) {
                final element = _controller.relatedProducts.value[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ItemCard(
                    controller: _controller,
                    product: element,
                    isDark: isDark,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

class ItemCard extends StatelessWidget {
  final dynamic product;
  final bool isDark;

  ItemCard({
    Key? key,
    this.product,
    required controller,
    this.isDark = false,
  })  : _controller = controller,
        super(key: key);

  final CartController _controller;
  final productSettingController = Get.find<ProductSettingController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          '/productDetail',
          preventDuplicates: false,
          arguments: product,
        );
      },
      child: Container(
        width: 170,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: productImageUrl +
                        product.imageId +
                        '/' +
                        "420-560" +
                        '/' +
                        product.images.imageName,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    width: 170,
                    height: 170,
                  ),
                ),
                if (product.isOutofstock)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "OUT OF STOCK",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (product.showWishlist)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          _controller.addToWishList(product.sId, product);
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            product.isWishlist == true
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: product.isWishlist == true
                                ? Colors.red
                                : Color(0xFF3C3C43),
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Product Info Section
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isDark ? Colors.white : Color(0xFF1C1C1E),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 6),
                  buildProductPrice(product),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Column buildProductPrice(product) {
  //   return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  //     product.showPrice
  //         ? Text(
  //             '\u{20B9} ' + product.price.sellingPrice!.toString(),
  //             style: TextStyle(
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.w600,
  //                 color: Color(0XFFF52F2F)),
  //           )
  //         : Text(
  //             '\u{20B9} ' +
  //                 product.price.sellingPrice!.toString() +
  //                 ' - ' +
  //                 '\u{20B9} ' +
  //                 product.price.mrp!.toString(),
  //             style: TextStyle(
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.w600,
  //                 color: Color(0XFFF52F2F))),
  //     Row(
  //       children: [
  //         Text(
  //           product.moq != null ? product.moq.toString() : '1 ',
  //           style: TextStyle(fontSize: 10),
  //         ),
  //         // Text(
  //         //   ' ' + product.priceType != null
  //         //       ? product?.priceType + " (Min. Order)"
  //         //       : " (Min. Order)",
  //         //   style: TextStyle(fontSize: 10),
  //         // )
  //       ],
  //     )
  //   ]);
  // }

  Container buildProductPrice(product) {
    final productSetting = productSettingController.productSetting.value;

    // print("product==>>>> ${product.toJson()}");
    return Container(
      // width: SizeConfig.screenWidth / 2.8,
      width: (SizeConfig.screenWidth / 2.2) - 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (product.showPrice == true) ...[
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // SizedBox(width: 5),
                if (productSetting.priceDisplayType == 'mrp') ...[
                  Text(
                    "MRP : " +
                        product.price.currencySymbol +
                        product.price.mrp.toString() +
                        (product.type == "pack" || product.type == "set"
                            ? " / piece"
                            : ""),
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ] else ...[
                  Text(
                    product.price.currencySymbol +
                        product.price.sellingPrice.toString() +
                        (product.type == "pack" || product.type == "set"
                            ? " / piece"
                            : ""),
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ],
                SizedBox(width: 5),
                if (productSetting.priceDisplayType ==
                        'mrp-and-selling-price' &&
                    product.type != "pack" &&
                    product.type != "set") ...[
                  Text('MRP: ', style: TextStyle(fontSize: 10)),
                  Text(
                    product.price.currencySymbol + product.price.mrp.toString(),
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough,
                      fontSize: 10,
                    ),
                  ),
                ],
                Text(
                  (product.price.discount != null && product.price.discount > 0)
                      ? '${product.price.discount} % Off'
                      : '',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ] else ...[
            SizedBox.shrink(), // or an empty Container() if you prefer
          ],
        ],
      ),
    );
  }
}

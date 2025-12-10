// ignore_for_file: unnecessary_null_comparison, avoid_unnecessary_containers, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_color_pick.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_quantity_update.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_variant_selector.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/produt_set_customizable.dart';

class ProductDetailVariantDesign1 extends StatelessWidget {
  ProductDetailVariantDesign1({
    Key? key,
    required controller,
    required this.design,
  }) : _controller = controller,
       super(key: key);

  final design;
  final ProductDetailController _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      // decoration: BoxDecoration(
      //   color: isDark ? Colors.grey[850] : Colors.white,
      //   borderRadius: BorderRadius.circular(12),
      //   boxShadow: [
      //     BoxShadow(
      //       color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
      //       blurRadius: 8,
      //       offset: const Offset(0, 2),
      //     ),
      //   ],
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_controller.product.value.type == 'pack' &&
              _controller.product.value.isCustomizable == true)
            ProductColorPick(controller: _controller),
          if (_controller.product.value.type == 'pack' &&
                  _controller.product.value.isCustomizable == false ||
              _controller.product.value.type == 'set' &&
                  _controller.product.value.isCustomizable == false ||
              _controller.product.value.type == 'set' &&
                  _controller.product.value.isAssorted == true)
            Obx(
              () => ProductQuantityUpdate(
                controller: _controller,
                size: _controller.product.value.quantity,
              ),
            ),
          if (_controller.product.value.type == 'set' &&
              _controller.product.value.isCustomizable == true)
            ProductSetCustomizable(controller: _controller),
          if (_controller.product.value.type == 'product')
            ProductVariantSelector(controller: _controller),
        ],
      ),
    );
  }
}

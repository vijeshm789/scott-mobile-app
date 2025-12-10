// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_related_products_design2.dart';

class ProductDetailRelatedProducts extends StatelessWidget {
  ProductDetailRelatedProducts({
    Key? key,
    required controller,
    required this.design,
    required this.products,
  }) : _controller = controller,
       super(key: key);

  final design;
  final products;
  final _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    var instanceId = themeController.instanceId('product');
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (instanceId == 'design2')
          ProductDetailRelatedProductsDesign2(
            controller: _controller,
            design: design,
          ),
      ],
    );
  }
}

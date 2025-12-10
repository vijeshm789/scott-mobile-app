// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_color_pick.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_quantity_update.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_variant_selector_premium.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/produt_set_customizable.dart';

class ProductDetailVariantPremium extends StatelessWidget {
  const ProductDetailVariantPremium({
    Key? key,
    required controller,
    required this.design,
  })  : _controller = controller,
        super(key: key);

  final design;
  final ProductDetailController _controller;

  @override
  Widget build(BuildContext context) {
    return Column(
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
          ProductVariantSelectorPremium(controller: _controller),
      ],
    );
  }
}

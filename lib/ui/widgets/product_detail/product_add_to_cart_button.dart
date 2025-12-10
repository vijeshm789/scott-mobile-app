// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_add_to_cart_button_design1.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_add_to_cart_button_premium.dart';

class ProductAddToCartButton extends StatelessWidget {
  ProductAddToCartButton({Key? key, required controller, required this.design})
    : _controller = controller,
      super(key: key);

  final design;
  final _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (design['instanceId'] == 'premium')
          ProductAddToCartPremium(controller: _controller, design: design)
        else if (design['instanceId'] == 'design1')
          ProductAddToCartDesign1(controller: _controller, design: design)
        else
          // Default to premium design for best user experience
          ProductAddToCartPremium(controller: _controller, design: design),
      ],
    );
  }
}

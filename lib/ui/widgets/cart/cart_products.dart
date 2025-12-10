// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/cart_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/cart/cart_products_design1.dart';

class CartProducts extends StatelessWidget {
  CartProducts({Key? key, required this.design, required controller})
    : _controller = controller,
      super(key: key);
  final design;
  final CartController _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (design['instanceId'] == 'design1')
          CartProductsDesign1(controller: _controller),
      ],
    );
  }
}

// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_add_to_catalog_button_design1.dart';

class ProductAddToCatalogButton extends StatelessWidget {
  ProductAddToCatalogButton({
    Key? key,
    required controller,
    required this.design,
  }) : _controller = controller,
       super(key: key);

  final design;
  final _controller;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (design['instanceId'] == 'design1')
          ProductAddToCatalogDesign1(controller: _controller, design: design),
      ],
    );
  }
}

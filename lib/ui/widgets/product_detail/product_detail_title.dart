// ignore_for_file: invalid_use_of_protected_member, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_title_design1.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_title_design2.dart';

class ProductDetailTitle extends StatelessWidget {
  ProductDetailTitle({Key? key, required controller, required this.design})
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
        if (design['instanceId'] == 'design1')
          ProductDetailTitleDesign1(controller: _controller, design: design)
        else if (design['instanceId'] == 'design2')
          ProductDetailTitleDesign2(controller: _controller, design: design),
      ],
    );
  }
}

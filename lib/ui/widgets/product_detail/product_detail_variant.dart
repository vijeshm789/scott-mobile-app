// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/detail_page_size_chart_design1.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/detail_page_size_chart_design2.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_variant_design1.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_variant_premium.dart';

class ProductDetailVariant extends StatelessWidget {
  ProductDetailVariant({Key? key, required controller, required this.design})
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
          ProductDetailVariantPremium(controller: _controller, design: design)
        else if (design['instanceId'] == 'design1')
          ProductDetailVariantDesign1(controller: _controller, design: design)
        else
          // Default to premium design for best user experience
          ProductDetailVariantPremium(controller: _controller, design: design),

        Obx(() {
          if (_controller.isSizeChart.value == true &&
              _controller.displayMode.value == "Embedded Mode") {
            return DetailPageSizeChartDesign1(
              product: _controller.product.value,
              shop: _controller.shop.value,
              code: _controller.code.value,
            );
          } else if (_controller.isSizeChart.value == true &&
              _controller.displayMode.value == "Inline Mode")
            return DetailPageSizeChartDesign2(
              product: _controller.product.value,
              shop: _controller.shop.value,
              code: _controller.code.value,
            );
          return const SizedBox.shrink();
        }),
      ],
    );
  }
}

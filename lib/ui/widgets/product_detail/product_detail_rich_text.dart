// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_collapse.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_collapse_design2.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_rich_text_design3.dart';

class ProdcutDetailRichText extends StatelessWidget {
  ProdcutDetailRichText({Key? key, required this.design}) : super(key: key);
  final themeController = Get.find<ThemeController>();

  final design;

  @override
  Widget build(BuildContext context) {
    var instanceId = themeController.instanceId('rich-text-block');
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (instanceId == 'design1')
          ProductDetailCollapse(
            designBlock: design,
            title: design['source']['title'],
            description: design['source']['html'],
          )
        else if (instanceId == 'design2')
          ProductDetailCollapseDesign2(
            designBlock: design,
            title: design['source']['title'],
            description: design['source']['html'],
          )
        else if (instanceId == 'design3')
          ProductDetailRichTextDesign3(
            designBlock: design,
            title: design['source']['title'],
            description: design['source']['html'],
          ),
      ],
    );
  }
}

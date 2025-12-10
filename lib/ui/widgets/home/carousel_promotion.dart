// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/home/carousel_promotion_design1.dart';

class CarouselPromotion extends StatelessWidget {
  CarouselPromotion({Key? key, required this.controller, required this.design})
    : super(key: key);

  final dynamic controller;
  final Map<String, dynamic> design;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    final String _instanceId = design['instanceId'] == 'design1'
        ? themeController.instanceId(design['componentId'])
        : design['instanceId'];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // if (_instanceId == 'design1')
        //   CarouselPromotionDesign1(
        //     key: const ValueKey('design1'),
        //     controller: controller,
        //     design: design,
        //   )
        if (_instanceId == 'design1')
          CarouselPromotionDesign1(
            key: const ValueKey('design1'),
            controller: controller,
            design: design,
          ),
      ],
    );
  }
}

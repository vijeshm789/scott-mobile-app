import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';

class ProductImageBannerDesign2 extends StatelessWidget {
  ProductImageBannerDesign2({Key? key, required this.design}) : super(key: key);

  final design;
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () {
          var link = design['source']['link'];
          if (link != null) {
            themeController.navigateByType(link['kind'], link: link['value']);
          }
        },
        child: Image.network(design['source']['image'], fit: BoxFit.cover),
      ),
    );
  }
}

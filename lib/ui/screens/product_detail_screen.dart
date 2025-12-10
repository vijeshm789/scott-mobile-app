// ignore_for_file: deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/product_detail_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_blocks.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_footer.dart';
import 'package:scott_mobile_app/ui/widgets/product_detail/product_detail_header.dart';

class ProductDetailScreen extends StatelessWidget {
  ProductDetailScreen({Key? key}) : super(key: key);

  late final dynamic _controller = Get.find<ProductDetailController>();
  late final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final template = _controller.template.value;
      final header = template['layout']['header'];
      final footerDesign = themeController.bottomBarType.value;
      final footer = template['layout']['footer'];
      final actionButton = themeController.floatingActionButton(footer);
      final isLoading = _controller.isLoading.value;

      return SafeArea(
        child: Scaffold(
          key: const ValueKey('product_detail_scaffold'),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            key: const ValueKey('product_detail_appbar'),
            backgroundColor: themeController.headerStyle(
              'backgroundColor',
              header['style']['root']['backgroundColor'],
            ),
            automaticallyImplyLeading: false,
            titleSpacing: 0.0,
            elevation: 0.5,
            forceMaterialTransparency: false,
            title: isLoading
                ? const SizedBox.shrink()
                : ProductDetailHeader(
                    key: const ValueKey('product_detail_header'),
                    controller: _controller,
                  ),
          ),
          body: isLoading
              ? Center(child: LoadingIcon())
              : ProductDetailBlocks(
                  key: const ValueKey('product_detail_blocks'),
                  controller: _controller,
                ),
          extendBody:
              footer['componentId'] == 'footer-navigation' &&
              footerDesign == 'design1',
          floatingActionButtonLocation: footerDesign == 'design3'
              ? FloatingActionButtonLocation.centerDocked
              : null,
          floatingActionButton:
              (footerDesign == 'design3' && actionButton != null)
              ? CustomFAB(
                  key: const ValueKey('product_detail_fab'),
                  template: template,
                  actionButton: actionButton,
                )
              : null,
          bottomNavigationBar: isLoading
              ? const SizedBox.shrink()
              : ProductDetailFooter(
                  key: const ValueKey('product_detail_footer'),
                  controller: _controller,
                ),
        ),
      );
    });
  }
}

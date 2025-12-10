// ignore_for_file: unused_local_variable, invalid_use_of_protected_member, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/checkout_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_body.dart';
import 'package:scott_mobile_app/ui/widgets/checkout/checkout_footer.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/common_header.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';

class CheckoutScreen extends StatelessWidget {
  final _controller = Get.find<CheckoutController>();
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    final dynamic argument = Get.arguments;
    return Obx(() {
      var header = _controller.template.value['layout'] != null
          ? _controller.template.value['layout']['header']
          : null;
      var footer = _controller.template.value['layout']['footer'];
      var actionButton = themeController.floatingActionButton(footer);
      var isDesign3 = themeController.bottomBarType.value == 'design3';
      final brightness = Theme.of(context).brightness;

      return SafeArea(
        child: Scaffold(
          appBar: (header != null && header.isNotEmpty)
              ? AppBar(
                  backgroundColor: themeController.headerStyle(
                    'backgroundColor',
                    header['style']['root']['backgroundColor'],
                  ),
                  automaticallyImplyLeading: false,
                  titleSpacing: 0.0,
                  elevation: 0.0,
                  forceMaterialTransparency: true,
                  title: CommonHeader(header: header),
                )
              : null,
          body: Obx(
            () => _controller.isLoading.value
                ? LoadingIcon()
                : CheckoutBody(controller: _controller),
          ),
          floatingActionButtonLocation: isDesign3
              ? FloatingActionButtonLocation.centerDocked
              : null,
          floatingActionButton: (isDesign3 && actionButton != null)
              ? CustomFAB(
                  template: _controller.template.value,
                  actionButton: actionButton,
                )
              : null,
          extendBody:
              themeController.bottomBarType.value == 'design1' &&
              footer['componentId'] == 'footer-navigation',
          bottomNavigationBar: CheckoutFooter(controller: _controller),
        ),
      );
    });
  }
}

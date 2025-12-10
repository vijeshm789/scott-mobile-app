// ignore_for_file: invalid_use_of_protected_member, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/landing_page_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design1.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design2.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design4.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design5.dart';
import 'package:scott_mobile_app/ui/widgets/home/home_blocks.dart';
import 'package:scott_mobile_app/ui/widgets/home/home_header.dart';

class LandingPageScreen extends StatelessWidget {
  final _controller = Get.find<LandingPageController>();
  final themeController = Get.find<ThemeController>();
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Obx(() {
      if (_controller.isTemplateLoading.value) {
        return Scaffold(
          backgroundColor: brightness == Brightness.dark
              ? Colors.black
              : Colors.white,
          body: LoadingIcon(),
        );
      }

      final layout = _controller.template.value['layout'];
      final header = layout?['header'];
      final footer = layout?['footer'];

      // Optimize footer checks by computing them once
      final footerDesign = _getFooterDesign(footer);
      final actionButton = themeController.floatingActionButton(footer);
      final isTransparentHeader =
          header != null &&
          header.isNotEmpty &&
          header['source']['transparent'] == true;

      return SafeArea(
        top: false,
        child: Scaffold(
          key: const Key('home_screen'),
          extendBodyBehindAppBar: isTransparentHeader,
          appBar: _buildAppBar(_controller, header),
          body: Stack(children: [_buildMainContent(_controller, brightness)]),
          floatingActionButtonLocation: footerDesign == 'design3'
              ? FloatingActionButtonLocation.centerDocked
              : null,
          floatingActionButton:
              (footerDesign == 'design3' && actionButton != null)
              ? CustomFAB(
                  key: const Key('custom_fab'),
                  template: _controller.template.value,
                  actionButton: actionButton,
                )
              : null,
          bottomNavigationBar: _buildFooter(footerDesign, _controller),
          drawerEnableOpenDragGesture: false,
          extendBody: footerDesign == 'design1',
        ),
      );
    });
  }

  PreferredSizeWidget? _buildAppBar(
    LandingPageController controller,
    dynamic header,
  ) {
    if (!controller.isNavbar.value || header == null || header.isEmpty) {
      return null;
    }

    return AppBar(
      key: const Key('home_app_bar'),
      automaticallyImplyLeading: false,
      titleSpacing: 0.0,
      title: HomeHeader(controller: controller),
      backgroundColor: Colors.transparent,
      forceMaterialTransparency: true,
    );
  }

  Widget _buildMainContent(
    LandingPageController controller,
    Brightness brightness,
  ) {
    return Container(
      child: controller.isLoading.value
          ? LoadingIcon()
          : SizedBox.expand(child: HomeBlocks(controller: controller)),
    );
  }

  Widget? _buildFooter(String? footerDesign, LandingPageController controller) {
    if (footerDesign == null) return null;

    final template = controller.template.value;
    switch (footerDesign) {
      case 'design2':
        return FooterDesign2(template: template);
      case 'design4':
        return FooterDesign4(template: template);
      case 'design3':
        return FooterDesign3(template: template);
      case 'design5':
        return FooterDesign5(template: template);
      case 'design1':
        return FooterDesign1(template: template);
      default:
        return null;
    }
  }

  String? _getFooterDesign(dynamic footer) {
    if (footer == null) return null;

    final instanceId = footer['instanceId'];
    final isVisible = footer['visibility']['hide'] == false;

    return isVisible ? instanceId : null;
  }
}

// ignore_for_file: unused_local_variable, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/collection_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_blocks.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_footer.dart';
import 'package:scott_mobile_app/ui/widgets/collection/collection_header.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';

class CollectionScreen extends StatelessWidget {
  final dynamic _controller = Get.find<CollectionController>();
  final themeController = Get.find<ThemeController>();

  CollectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final template = _controller.template.value;
      final layout = template['layout'];
      final header = layout['header'];
      final bottomHeader = layout['bottom-header'];
      final footer = layout['footer'];
      final isBottomHeader = bottomHeader != null && bottomHeader.isNotEmpty;
      final actionButton = themeController.floatingActionButton(footer);
      final isDesign3 = themeController.bottomBarType.value == 'design3';

      return SafeArea(
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: themeController.headerStyle(
              'backgroundColor',
              header['style']['root']['backgroundColor'],
            ),
            automaticallyImplyLeading: false,
            titleSpacing: 0.0,
            elevation: 0.5,
            forceMaterialTransparency: isBottomHeader,
            title: _controller.isLoading.value
                ? const SizedBox.shrink()
                : CollectionHeader(controller: _controller),
          ),
          body: Obx(
            () => _controller.isLoading.value
                ? Center(child: LoadingIcon())
                : CollectionBlocks(controller: _controller),
          ),
          floatingActionButtonLocation: isDesign3
              ? FloatingActionButtonLocation.centerDocked
              : null,
          floatingActionButton: (isDesign3 && actionButton != null)
              ? CustomFAB(template: template, actionButton: actionButton)
              : null,
          extendBody:
              themeController.bottomBarType.value == 'design1' &&
              footer['componentId'] == 'footer-navigation',
          bottomNavigationBar: CollectionFooter(controller: _controller),
        ),
      );
    });
  }
}

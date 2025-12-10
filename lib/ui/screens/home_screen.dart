// ignore_for_file: invalid_use_of_protected_member, deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:scott_mobile_app/controllers/home_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/common_header.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design1.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design2.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design3.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design4.dart';
import 'package:scott_mobile_app/ui/widgets/footer/footer_design5.dart';
import 'package:scott_mobile_app/ui/widgets/home/home_blocks.dart';
import 'package:scott_mobile_app/ui/widgets/home/home_header.dart';

class HomeScreen extends StatelessWidget {
  final _controller = Get.find<HomeController>();
  final themeController = Get.find<ThemeController>();

  // Custom cache manager for welcome/splash images
  static final customCacheManager = CacheManager(
    Config(
      'welcome_splash_cache',
      stalePeriod: const Duration(days: 7), // Keep cache for 7 days
      maxNrOfCacheObjects: 20, // Max 20 cached images
    ),
  );

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return SafeArea(
      child: Obx(() {
        if (themeController.isWelcomeImageLoading.value == true) {
          return Scaffold(
            backgroundColor: themeController.defaultStyle(
              'background',
              themeController.welcomeImageBackgroundColor.value,
            ),
            body: Center(
              child: _buildWelcomeImage(themeController, brightness),
            ),
          );
        }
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
        final bottomHeader = layout?['bottom-header'];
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
            appBar: _buildAppBar(_controller, header, bottomHeader),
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
      }),
    );
  }

  PreferredSizeWidget? _buildAppBar(
    HomeController controller,
    dynamic header,
    bottomHeader,
  ) {
    if (!controller.isNavbar.value || header == null || header.isEmpty) {
      return null;
    }
    final isBottomHeader = bottomHeader != null && bottomHeader.isNotEmpty;
    return AppBar(
      key: const Key('home_app_bar'),
      automaticallyImplyLeading: false,
      titleSpacing: 0.0,
      toolbarHeight: header['style']['root']['height'] != null
          ? header['style']['root']['height'].toDouble()
          : 60,
      title: HomeHeader(controller: controller),
      backgroundColor: Colors.transparent,
      bottom: (controller.isLoading.value == false && isBottomHeader)
          ? PreferredSize(
              child: Container(
                color: themeController.headerStyle(
                  'backgroundColor',
                  bottomHeader?['style']['root']['backgroundColor'],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: CommonHeader(header: bottomHeader),
              ),
              preferredSize: Size.fromHeight(
                bottomHeader!['style']['root']['height'] != null
                    ? bottomHeader['style']['root']['height'].toDouble()
                    : 50,
              ),
            )
          : const PreferredSize(
              preferredSize: Size.fromHeight(0.0),
              child: SizedBox.shrink(),
            ),
      forceMaterialTransparency: true,
    );
  }

  Widget _buildMainContent(HomeController controller, Brightness brightness) {
    return Container(
      child: controller.isLoading.value
          ? LoadingIcon()
          : SizedBox.expand(child: HomeBlocks(controller: controller)),
    );
  }

  // Build welcome/splash image - loads instantly from local file like an asset
  Widget _buildWelcomeImage(ThemeController controller, Brightness brightness) {
    // If local file exists, load it instantly (like an asset)
    if (controller.welcomeImageLocalPath.value.isNotEmpty) {
      return Image.file(
        File(controller.welcomeImageLocalPath.value),
        fit: BoxFit.contain,
        // Instant load, no animation
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          return child; // No fade animation
        },
      );
    }

    // Fallback to network image (first time only)
    return CachedNetworkImage(
      imageUrl: controller.welcomeImage.value,
      cacheManager: customCacheManager,
      fit: BoxFit.contain,
      fadeInDuration: const Duration(milliseconds: 0),
      fadeOutDuration: const Duration(milliseconds: 0),
    );
  }

  Widget? _buildFooter(String? footerDesign, HomeController controller) {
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

// ignore_for_file: invalid_use_of_protected_member, deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/address_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/address/address_body.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/common_header.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/loading_icon.dart';

class AddressScreen extends StatelessWidget {
  final _controller = Get.find<AddressController>();
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var header = _controller.template.value['layout'] != null
          ? _controller.template.value['layout']['header']
          : null;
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
          body: _controller.isLoading.value
              ? LoadingIcon()
              : AddressBody(controller: _controller),
        ),
      );
    });
  }
}

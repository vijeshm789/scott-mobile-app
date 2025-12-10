// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/add_address_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/add_address/add_address_body.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/common_header.dart';

class AddAddressScreen extends StatelessWidget {
  final _controller = Get.find<AddAddressController>();
  final themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      var header = _controller.template.value['layout'] != null
          ? _controller.template.value['layout']['header']
          : null;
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
          body: AddAddressBody(controller: _controller),
        ),
      );
    });
  }
}

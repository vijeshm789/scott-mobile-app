// ignore_for_file: invalid_use_of_protected_member, unused_field

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/account_controller.dart';
import 'package:scott_mobile_app/controllers/order_setting_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class MyAccountMenuDesign1 extends StatelessWidget {
  MyAccountMenuDesign1({Key? key, required controller, required this.design})
    : _controller = controller,
      super(key: key);
  final design;
  final AccountController _controller;
  final themeController = Get.find<ThemeController>();
  final orderSettingController = Get.find<OrderSettingController>();

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Obx(() {
      var orderSetting = orderSettingController.orderSetting.value;
      return Container(
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 20),
            for (var menu in design['source']['lists']) ...[
              if (isMenuAllowed(menu, orderSetting)) ...[
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: getProportionateScreenHeight(10),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: getProportionateScreenHeight(46),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        overlayColor: AppColors.primary,
                        side: BorderSide(color: Colors.transparent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        themeController.navigateByType(
                          design['options'][menu['key']]['screenId'],
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              // Icon(icon, color: Colors.black),
                              themeController.iconByTheme(
                                design['options'][menu['key']]['icon'],
                                brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              SizedBox(width: getProportionateScreenWidth(10)),
                              Text(
                                design['options'][menu['key']]['label'],
                                style: TextStyle(
                                  color: brightness == Brightness.dark
                                      ? Colors.white
                                      : Colors.black,
                                  fontSize: getProportionateScreenWidth(14),
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: brightness == Brightness.dark
                                ? Colors.white
                                : Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      );
    });
  }

  bool isMenuAllowed(menu, orderSetting) {
    if (menu['screenId'] == 'proposalHistory' &&
        orderSetting.isProposal == true) {
      if (orderSetting.userType!.contains(
        _controller.userProfile.value.userType,
      )) {
        return true;
      } else {
        return false;
      }
    }
    return true;
  }
}

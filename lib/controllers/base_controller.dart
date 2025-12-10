import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/utils/constants.dart';

mixin class BaseController {
  void showLoading(String message) {
    var brightness = Get.isDarkMode ? Brightness.dark : Brightness.light;
    Get.dialog(
      Dialog(
        surfaceTintColor: Colors.transparent,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: AppColors.primary),
              SizedBox(width: 20),
              Text(
                message,
                style: TextStyle(
                  color: brightness == Brightness.dark
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void hideLoading() {
    if (Get.isDialogOpen!) Get.back();
  }
}

// ignore_for_file: deprecated_member_use, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/otp_verification_controller.dart';
import 'package:scott_mobile_app/ui/widgets/otp_verification/otp_verification_body.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class OtpVerificationScreen extends StatelessWidget {
  final _controller = Get.find<OtpVerificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: SafeArea(
        child: OtpVerifciationBody(otpController: _controller),
      ),
    );
  }
}

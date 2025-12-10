import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/ui/widgets/registration/registration_body.dart';
import 'package:scott_mobile_app/ui/widgets/registration/registration_footer.dart';
import '../../utils/constants.dart';
import '../../controllers/registration_controller.dart';

class RegistrationScreen extends StatelessWidget {
  RegistrationScreen({super.key});

  final controller = Get.find<RegistrationController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary.withValues(alpha: 0.05),
              AppColors.cardBackground,
              AppColors.secondary.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(child: RegistrationFormBody(controller: controller)),
              RegistrationFooter(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}

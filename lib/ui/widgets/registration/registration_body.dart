// ignore_for_file: invalid_use_of_protected_member, deprecated_member_use, unnecessary_type_check, use_super_parameters

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/registration_controller.dart';
import 'package:scott_mobile_app/controllers/theme_controller.dart';
import 'package:scott_mobile_app/ui/widgets/registration/registration_form_field.dart';
import 'package:scott_mobile_app/ui/widgets/registration/user_type.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class RegistrationFormBody extends StatelessWidget {
  const RegistrationFormBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final RegistrationController _controller;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      return Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: _controller.isLoading.value
              ? Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),

                      // Logo Section with modern design
                      Hero(
                        tag: 'app_logo',
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Obx(
                            () => CachedNetworkImage(
                              imageUrl: themeController.logo.value,
                              height: 100,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => const SizedBox(
                                height: 100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => const Icon(
                                Icons.business,
                                size: 100,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Title
                      Text(
                        _controller.isUserType.value
                            ? 'Select User Type'
                            : 'Create Account',
                        style: AppTextStyles.heading1.copyWith(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        _controller.isUserType.value
                            ? 'Choose your account type to continue'
                            : 'Fill in the details to register',
                        style: AppTextStyles.body2.copyWith(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 40),

                      // Content in Card
                      Container(
                        width: size.width > 600 ? 500 : double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.borderRadiusLarge,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_controller.isUserType.value) ...[
                              UserTypeBody(controller: _controller),
                            ] else ...[
                              RegistrationFormField(controller: _controller),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        ),
      );
    });
  }

  String getUserType(String type) {
    switch (type) {
      case 'individual-buyer':
        return "Individual Buyer";
      case 'distributor':
        return "Distributor";
      case 'wholesaler':
        return "Wholesaler";
      case 'retailer':
        return "Retailer";
      default:
        return "";
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/constants.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final RxBool isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  Future<void> handleRequestOTP() async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading.value = true;

      try {
        // Call GraphQL API
        // final response = await _authApiService.forgotPassword(
        //   email: emailController.text.trim(),
        // );

        // if (response.isSuccess && response.data != null) {
        //   // Show success message
        //   Get.snackbar(
        //     'OTP Sent',
        //     response.data!.message,
        //     backgroundColor: AppColors.success,
        //     colorText: Colors.white,
        //     snackPosition: SnackPosition.BOTTOM,
        //     margin: const EdgeInsets.all(16),
        //     duration: const Duration(seconds: 3),
        //   );

        //   // Navigate back to login after 2 seconds
        //   await Future.delayed(const Duration(seconds: 2));
        //   Get.back();
        // } else {
        //   // Show error message
        //   Get.snackbar(
        //     'Failed',
        //     response.firstErrorMessage ?? 'Failed to send OTP',
        //     backgroundColor: AppColors.error,
        //     colorText: Colors.white,
        //     snackPosition: SnackPosition.BOTTOM,
        //     margin: const EdgeInsets.all(16),
        //   );
        // }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to send OTP. Please try again.',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      } finally {
        isLoading.value = false;
      }
    }
  }
}

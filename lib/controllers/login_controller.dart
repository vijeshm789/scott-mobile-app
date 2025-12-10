// ignore_for_file: implementation_imports

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/routes.dart';
import 'package:scott_graphql_package/src/services/login_service.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final RxBool obscurePassword = true.obs;
  final RxBool isLoading = false.obs;

  final LoginService loginService = LoginService();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  Future<void> handleLogin() async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading.value = true;

      try {
        // Call GraphQL API
        var input = {
          "emailId": emailController.text.trim(),
          "password": passwordController.text,
        };
        final response = await loginService.loginUser(input);
        if (response.isSuccess && response.data != null) {
          // Save token to local storage
          // Show success message
          var data = response.data;
          if (data['error'] == false) {
            Get.snackbar(
              'Success',
              'Login successful!',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
              duration: const Duration(seconds: 2),
            );
            Get.offAllNamed(AppRoutes.home);
          } else {
            Get.snackbar(
              'Login Failed',
              data['message'] ?? 'Invalid credentials',
              backgroundColor: Colors.red,
              colorText: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
            );
          }

          // Navigate to home
        } else {
          // Show error message
          Get.snackbar(
            'Login Failed',
            response.firstErrorMessage ?? 'Invalid credentials',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to login. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  void navigateToRegistration() {
    Get.toNamed(AppRoutes.registration);
  }

  void navigateToForgotPassword() {
    Get.toNamed(AppRoutes.forgotPassword);
  }
}

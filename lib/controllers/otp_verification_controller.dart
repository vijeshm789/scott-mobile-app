// ignore_for_file: unused_local_variable, prefer_typing_uninitialized_variables, unnecessary_this, prefer_interpolation_to_compose_strings, unnecessary_overrides

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:scott_mobile_app/controllers/cart_count_controller.dart';
import 'package:scott_mobile_app/controllers/notification_controller.dart';
import 'package:scott_graphql_package/src/services/user_service.dart';

class OtpVerificationController extends GetxController {
  final List<String> otpValues = [];
  var userData;
  var verificationId;
  var mobileNumberVerified = false.obs;
  var emailVerified = false.obs;
  var isLoading = false.obs;
  final storage = GetStorage();
  UserService? userService;
  FirebaseAuth? auth;
  final _countController = Get.find<CartCountController>();
  final _notificationController = Get.find<NotificationController>();

  @override
  void onInit() {
    super.onInit();
    auth = FirebaseAuth.instance;
    var args = Get.arguments;
    userData = args['userData'];
    verificationId = args['verificationId'];
    storage.write('userData', userData);
    userService = UserService();
  }

  List<String> getOtpValues() {
    return otpValues;
  }

  void handleMobileOtpVerify(String otp) {
    // saveOtp(otp);
    // print('Mobile OTP saved: ${getOtpValues()}');
  }

  Future handleVerify(smsOtp, emailOtp, type) async {
    if (isLoading.value == true) return;
    var userid = storage.read('userData');
    var data = {
      "tempId": userid['tempId'],
      "emailOtp": "",
      "smsOtp": "",
      // "verifyType":"",
    };
    if (userid['smsOtp'] == true && userid['emailOtp'] == false) {
      data["smsOtp"] = smsOtp;
      // data['verifyType'] = "sms";
    }
    if (userid['emailOtp'] == true && userid['smsOtp'] == false) {
      data["emailOtp"] = emailOtp;
      // data['verifyType'] = "email";
    }

    var inputData = {
      "tempId": userid['tempId'],
      "emailOtp": emailOtp,
      "smsOtp": smsOtp,
      "verifyType": emailOtp.isNotEmpty ? "email" : "sms",
    };
    if (type == 'sms') {
      if (smsOtp != null && smsOtp.isNotEmpty) {
        verifySMSOTP(smsOtp, inputData);
      } else {
        showErrorMessage("OTP is required");
      }
    } else if (type == 'email') {
      if (emailOtp != null && emailOtp.isNotEmpty) {
        if (this.userData['smsOtp'] == true &&
            this.userData['emailOtp'] == true) {
          isLoading.value = true;
          var apiResult = await userService!.createEmailAndSmsOtp(inputData);
          var result = apiResult.data;
          isLoading.value = false;
          if (result['error'] == false) {
            emailVerified.value = true;
            showSuccessMessage(result['message']);
          } else if (result['error'] == true) {
            showErrorMessage(result['message']);
          }
        } else {
          var input = {'tempId': this.userData['tempId'], 'emailOtp': emailOtp};
          isLoading.value = true;
          var apiResult = await userService!.createEmailorSmsOtp(input);
          var result = apiResult.data;
          if (result['error'] == false) {
            showSuccessMessage(result['message']);
            _countController.getCartCount();
            // _countController.getWishlistCount();
            // Get.offAllNamed('/home');
            var token = await _notificationController
                .checkPermissionAndGetToken();
            await userService!.updateNotificationTokenForMobile(token);
            isLoading.value = false;
            navigateByArgument();
          } else {
            showErrorMessage(result['message']);
          }
        }
      } else {
        showErrorMessage("OTP is required");
      }
    }
  }

  Future verifySMSOTP(otp, input) async {
    try {
      isLoading.value = true;
      var credential = await auth!.signInWithCredential(
        PhoneAuthProvider.credential(
          verificationId: verificationId,
          smsCode: otp,
        ),
      );
      isLoading.value = false;
      if (credential.user != null) {
        if (this.userData['smsOtp'] == true &&
            this.userData['emailOtp'] == true) {
          isLoading.value = true;
          var apiResult = await userService!.createEmailAndSmsOtp(input);
          var result = apiResult.data;
          isLoading.value = false;
          if (result['error'] == false) {
            mobileNumberVerified.value = true;
            showSuccessMessage(result['message']);
          } else if (result['error'] == true) {
            showErrorMessage(result['message']);
          }
        } else {
          var input = {'tempId': this.userData['tempId'], 'smsOtp': otp};
          isLoading.value = true;
          var apiResult = await userService!.createEmailorSmsOtp(input);
          var result = apiResult.data;
          isLoading.value = false;
          if (result['error'] == false) {
            showSuccessMessage(result['message']);
            _countController.getCartCount();
            // _countController.getWishlistCount();
            // Get.offAllNamed('/home');
            var token = await _notificationController
                .checkPermissionAndGetToken();
            await userService!.updateNotificationTokenForMobile(token);
            navigateByArgument();
          } else {
            showErrorMessage(result['message']);
          }
        }
      }
    } catch (error) {
      showErrorMessage("Incorrect OTP");
    }
  }

  Future resendOTP(resend) async {
    if (isLoading.value == true) return;
    isLoading.value = true;
    var apiResult = await userService!.resendOTP(
      this.userData['tempId'],
      resend,
    );
    var result = apiResult.data;
    isLoading.value = false;
    if (result['error'] == false) {
      showSuccessMessage(result['message']);
      if (resend == 'sms') {
        isLoading.value = true;
        await auth!.verifyPhoneNumber(
          phoneNumber: "+91" + this.userData['mobileNumber'],
          verificationCompleted: _onVerificationCompleted,
          verificationFailed: _onVerificationFailed,
          codeSent: (verificationId, resendToken) {
            isLoading.value = false;
            this.verificationId = verificationId;
          },
          codeAutoRetrievalTimeout: _onCodeTimeout,
          timeout: const Duration(seconds: 60),
        );
      }
    } else {
      showErrorMessage(result['message']);
    }
  }

  _onVerificationCompleted(PhoneAuthCredential authCredential) async {
    User? user = FirebaseAuth.instance.currentUser;

    if (authCredential.smsCode != null) {
      try {
        UserCredential credential = await user!.linkWithCredential(
          authCredential,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'provider-already-linked') {
          await auth!.signInWithCredential(authCredential);
        }
      }
    }
  }

  _onVerificationFailed(FirebaseAuthException exception) {
    // print("hello 2");
    if (exception.code == 'invalid-phone-number') {}
  }

  // _onCodeSent(String verificationId, int? forceResendingToken) async {
  //   print("hello 3");
  //   print(verificationId);
  //   print(forceResendingToken);
  //   print("code sent");
  // }

  _onCodeTimeout(String timeout) {
    // print("hello 4");
  }

  Future userCreatedSubmit() async {
    if (isLoading.value == true) return;
    isLoading.value = true;
    var apiResult = await userService!.userCreatedSubmit(
      this.userData['tempId'],
    );
    var result = apiResult.data;
    isLoading.value = false;
    if (result['error'] == false) {
      showSuccessMessage(result['message']);
      _countController.getCartCount();
      // _countController.getWishlistCount();
      // Get.offAllNamed('/home');
      var token = await _notificationController.checkPermissionAndGetToken();
      await userService!.updateNotificationTokenForMobile(token);
      navigateByArgument();
    } else {
      showErrorMessage(result['message']);
    }
  }

  navigateByArgument() async {
    var argument = Get.arguments;
    if (argument != null) {
      var path = argument['path'];
      var pathArgs = argument['arguments'];
      if (pathArgs != null) {
        await Get.offAllNamed(path, arguments: pathArgs);
      } else {
        await Get.offAllNamed(path ?? '/home');
      }
    } else {
      await Get.offAllNamed("/home");
    }
  }

  void showSuccessMessage(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void showErrorMessage(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    super.onClose();
  }
}

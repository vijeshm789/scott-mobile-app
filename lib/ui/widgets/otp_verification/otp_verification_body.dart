import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/otp_verification_controller.dart';
import 'package:scott_mobile_app/ui/widgets/custom_button.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class OtpVerifciationBody extends StatelessWidget {
  final TextEditingController mobileOtpController = TextEditingController();
  final TextEditingController emailOtpController = TextEditingController();
  OtpVerifciationBody({Key? key, required this.otpController})
      : super(key: key);

  final OtpVerificationController otpController;

  @override
  Widget build(BuildContext context) {
    final userData = otpController.userData;
    final bool smsOtp = userData['smsOtp'] ?? false;
    final bool emailOtp = userData['emailOtp'] ?? false;

    return Obx(
      () => SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),

              // Logo Section
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                ),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/logo.png',
                      height: 80,
                      errorBuilder: (context, error, stackTrace) {
                        return const Column(
                          children: [
                            Text(
                              'SCOTT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            Text(
                              'INTERNATIONAL',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                letterSpacing: 4,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Title
              const Text(
                'OTP VERIFICATION',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              // Subtitle
              Text(
                'Enter the verification codes sent to your ${smsOtp && emailOtp ? 'mobile and email' : smsOtp ? 'mobile number' : 'email'}',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Mobile OTP Section
              if (smsOtp)
                if (otpController.mobileNumberVerified.value == true)
                  _buildVerifiedCard(
                    icon: Icons.phone_android,
                    message: 'Mobile Number Verified Successfully',
                  )
                else
                  _buildOtpInputCard(
                    context: context,
                    title: 'Mobile Number Verification',
                    subtitle: 'Enter the 6-digit code sent to your phone',
                    icon: Icons.phone_android,
                    controller: mobileOtpController,
                    labelText: 'Enter Mobile OTP',
                    onVerify: () {
                      otpController.handleVerify(
                        mobileOtpController.text,
                        '',
                        'sms',
                      );
                    },
                    onResend: () {
                      otpController.resendOTP('sms');
                    },
                    buttonText: 'Verify Mobile Number',
                  ),

              if (smsOtp && emailOtp) const SizedBox(height: 24),

              // Email OTP Section
              if (emailOtp)
                if (otpController.emailVerified.value == true)
                  _buildVerifiedCard(
                    icon: Icons.email,
                    message: 'Email Verified Successfully',
                  )
                else
                  _buildOtpInputCard(
                    context: context,
                    title: 'Email Verification',
                    subtitle: 'Enter the 6-digit code sent to your email',
                    icon: Icons.email,
                    controller: emailOtpController,
                    labelText: 'Enter Email OTP',
                    onVerify: () {
                      otpController.handleVerify(
                        '',
                        emailOtpController.text,
                        'email',
                      );
                    },
                    onResend: () {
                      otpController.resendOTP('email');
                    },
                    buttonText: 'Verify Email',
                  ),

              // Submit Button (shown when both are required and verified)
              if (smsOtp && emailOtp &&
                  otpController.mobileNumberVerified.value == true &&
                  otpController.emailVerified.value == true) ...[
                const SizedBox(height: 40),
                CustomButton(
                  onPressed: () {
                    otpController.userCreatedSubmit();
                  },
                  text: "Complete Verification",
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerifiedCard({
    required IconData icon,
    required String message,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(
          color: AppColors.success.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      icon,
                      size: 18,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      message,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpInputCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required TextEditingController controller,
    required String labelText,
    required VoidCallback onVerify,
    required VoidCallback onResend,
    required String buttonText,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(
          color: AppColors.divider,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // OTP Input Field
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 8,
            ),
            textAlign: TextAlign.center,
            maxLength: 6,
            decoration: InputDecoration(
              labelText: labelText,
              labelStyle: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                borderSide: const BorderSide(color: AppColors.divider),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                borderSide: const BorderSide(color: AppColors.divider),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                borderSide: const BorderSide(color: AppColors.primary, width: 2),
              ),
              filled: true,
              fillColor: AppColors.background,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 16,
              ),
              counterText: '',
            ),
          ),

          const SizedBox(height: 16),

          // Resend OTP Link
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onResend,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.refresh,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Resend OTP',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Verify Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onVerify,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                ),
                elevation: 0,
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0066FF);
  static const Color secondary = Color(0xFF4CAF50);
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);

  // Status colors
  static const Color pending = Color(0xFFFFA726);
  static const Color completed = Color(0xFF4CAF50);
  static const Color cancelled = Color(0xFFD32F2F);

  // Premium E-commerce colors
  static const Color premiumGold = Color(0xFFD4AF37);
  static const Color premiumSilver = Color(0xFFC0C0C0);
  static const Color luxuryBlack = Color(0xFF1A1A1A);
  static const Color elegantGray = Color(0xFF2D2D2D);
  static const Color softCream = Color(0xFFFAF9F6);
  static const Color accentRose = Color(0xFFB76E79);
  static const Color premiumNavy = Color(0xFF0A1931);
  static const Color shimmerLight = Color(0xFFF8F8F8);

  // Gradient colors
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFF1A1A1A), Color(0xFF2D2D2D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldAccent = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFFFD700)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppDimensions {
  static const double padding = 16.0;
  static const double paddingSmall = 8.0;
  static const double paddingLarge = 24.0;
  static const double borderRadius = 8.0;
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusLarge = 16.0;
  static const double elevation = 2.0;
  static const double iconSize = 24.0;
  static const double iconSizeSmall = 18.0;
  static const double iconSizeLarge = 32.0;
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle body1 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Premium E-commerce text styles
  static const TextStyle premiumProductTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.luxuryBlack,
    letterSpacing: -0.5,
    height: 1.3,
  );

  static const TextStyle premiumPrice = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.luxuryBlack,
    letterSpacing: -1.0,
  );

  static const TextStyle premiumOldPrice = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    decoration: TextDecoration.lineThrough,
  );

  static const TextStyle premiumDiscount = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.accentRose,
    letterSpacing: 0.5,
  );

  static const TextStyle premiumLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: 1.2,
  );

  static const TextStyle premiumSectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.luxuryBlack,
    letterSpacing: 0.3,
  );

  static const TextStyle premiumBody = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.elegantGray,
    height: 1.6,
    letterSpacing: 0.1,
  );

  static const TextStyle premiumBadge = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: 0.8,
  );
}

class AppStrings {
  static const String appName = 'Scott Mobile App';
  static const String customerDetails = 'Customer Details';
  static const String createOrder = 'Create an Order';
  static const String orders = 'Orders';
  static const String products = 'Products';
  static const String catalogue = 'Catalogue';
  static const String profile = 'Profile';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String invalidMobileNumber =
      'Enter your 10-digit valid phone number';
  static const String invalidEmailId = 'Please enter valid email';
  static const String invalidPassword = 'Please enter your password';
  static const String add = 'Add';
  static const String search = 'Search';
  static const String filter = 'Filter';
}

class AppRegex {
  static RegExp emailValidatorRegExp = RegExp(
    r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );
  static RegExp mobileValidatorRegExp = RegExp(r'^[0-9]{10}$');
}

parseToDouble(String? value) {
  if (value == null || value.isEmpty) return 0;
  num parsedValue = num.parse(value);
  var result = parsedValue % 1 == 0 ? parsedValue.toInt() : parsedValue;
  return result;
}

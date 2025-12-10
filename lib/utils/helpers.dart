import 'package:intl/intl.dart';

class Helpers {
  // Format currency
  static String formatCurrency(double amount, {String symbol = '₹'}) {
    final formatter = NumberFormat('#,##,##0.00', 'en_IN');
    return '$symbol${formatter.format(amount)}';
  }

  // Format date
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    final formatter = DateFormat(format);
    return formatter.format(date);
  }

  // Format date time
  static String formatDateTime(
    DateTime dateTime, {
    String format = 'dd/MM/yyyy HH:mm',
  }) {
    final formatter = DateFormat(format);
    return formatter.format(dateTime);
  }

  // Parse date
  static DateTime? parseDate(String dateStr, {String format = 'dd/MM/yyyy'}) {
    try {
      final formatter = DateFormat(format);
      return formatter.parse(dateStr);
    } catch (e) {
      return null;
    }
  }

  // Validate email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // Validate phone
  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\+?[\d\s-]{10,}$');
    return phoneRegex.hasMatch(phone);
  }

  // Validate GST number
  static bool isValidGST(String gst) {
    final gstRegex = RegExp(
      r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$',
    );
    return gstRegex.hasMatch(gst);
  }

  // Format phone number
  static String formatPhone(String phone) {
    if (phone.length == 10) {
      return '+91 ${phone.substring(0, 5)}${phone.substring(5)}';
    }
    return phone;
  }

  // Calculate GST
  static Map<String, double> calculateGST(double amount, {double rate = 0.05}) {
    final cgst = amount * (rate / 2);
    final sgst = amount * (rate / 2);
    final total = amount + cgst + sgst;

    return {'cgst': cgst, 'sgst': sgst, 'total': total};
  }

  // Truncate text
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    }
    return '${text.substring(0, maxLength)}...';
  }

  // Get initials from name
  static String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }
}

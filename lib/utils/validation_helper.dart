import 'package:scott_mobile_app/models/enum.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class ValidationHelper {
  static String validate(
    InputType inputType,
    dynamic value, {
    String errorMsg = "",
  }) {
    switch (inputType) {
      case InputType.text:
        if (value.isEmpty) {
          return errorMsg;
        }
        break;
      case InputType.number:
        if (value!.isEmpty) {
          return errorMsg;
        }
        break;
      case InputType.phone:
        if (value!.isEmpty) {
          return errorMsg;
        } else if (!AppRegex.mobileValidatorRegExp.hasMatch(value)) {
          return AppStrings.invalidMobileNumber;
        }
        break;
      case InputType.email:
        if (value!.isEmpty) {
          return errorMsg;
        } else if (!AppRegex.emailValidatorRegExp.hasMatch(value)) {
          return AppStrings.invalidEmailId;
        }
        break;
      case InputType.password:
        if (value!.isEmpty) {
          return AppStrings.invalidPassword;
        }
        break;
      default:
    }
    return '';
  }
}

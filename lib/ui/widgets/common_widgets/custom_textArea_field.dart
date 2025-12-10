// ignore_for_file: must_be_immutable, unused_field, unused_element

import 'package:flutter/material.dart';
import 'package:scott_mobile_app/models/enum.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/validation_helper.dart';

// import '../../controller/sign_up_controller.dart';

class CustomTextAreaFieldV1 extends StatelessWidget {
  CustomTextAreaFieldV1({
    Key? key,
    required this.textEditingController,
    this.hintText,
    this.labelText,
    this.inputType,
    required controller,
    this.isReadOnly,
    this.onTap,
    this.errorMsg,
    this.enabled = true,
    this.suffixIcon,
    this.onSuffixTap,
    this.onTextChange,
    this.onValidate,
    this.maxlength,
    this.pattern,
    this.required,
    this.focusNode,
    this.fieldName,
    this.isTextChanged = false,
    this.isPhoneCode = false,
    this.isLightTheam = false,
    this.isSuffixButton = false,
    this.suffixButtonTxt = "",
  }) : _controller = controller,
       super(key: key);

  final String? errorMsg;
  final String? labelText;
  final bool? enabled;
  final String? hintText;
  final TextEditingController textEditingController;
  final IconData? suffixIcon;
  bool isPhoneCode = false;
  bool suffixButton = false;
  String suffixButtonText = "";
  final InputType? inputType;
  final _controller;
  final GestureTapCallback? onTap;
  final GestureTapCallback? onSuffixTap;
  final Function? onTextChange;
  final bool? isReadOnly;
  final bool? isTextChanged;
  String? fieldName;
  FocusNode? focusNode;
  Function? onValidate;
  final bool? isLightTheam;
  final int? maxlength;
  final bool? isSuffixButton;
  final bool? required;
  final String? suffixButtonTxt;
  final String? pattern;

  @override
  Widget build(BuildContext context) {
    var validationMsg;
    suffixButton = isSuffixButton!;
    suffixButtonText = suffixButtonTxt!;
    return TextFormField(
      focusNode: focusNode != null ? focusNode : null,
      enabled: enabled!,
      obscureText: inputType == InputType.password ? true : false,
      readOnly: isReadOnly != null ? isReadOnly! : false,
      keyboardType: buildTextInputType(inputType),
      maxLines: inputType == InputType.multiLine ? 3 : 1,
      maxLength: maxlength,
      controller: textEditingController,
      onChanged: (value) {
        if (isTextChanged!) {
          onTextChange!(value);
        }

        //removeValidateError(value, inputType, errorMsg);
      },
      validator: (value) {
        if (errorMsg != null && errorMsg!.isNotEmpty) {
          validationMsg = ValidationHelper.validate(
            inputType!,
            value,
            errorMsg: errorMsg!,
          );
          if (validationMsg != '') {
            if (onValidate != null) onValidate!(fieldName);
            return validationMsg;
          }
        }
        if (value != null &&
            value.isNotEmpty &&
            pattern != null &&
            pattern!.isNotEmpty) {
          var regex = RegExp(pattern!);
          String convertJsRegexToFlutter(String jsRegex) {
            return jsRegex.replaceAll(r"\\", r"\");
          }

          if (!regex.hasMatch(value)) {
            if (onValidate != null) onValidate!(fieldName);
            return getValidationMessage(labelText!);
          }
        }
        return null;
      },
      decoration: InputDecoration(
        labelStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.background,
        isDense: true,
        prefixIcon: isPhoneCode ? buildPhoneCodePrefix() : null,
        labelText: required == true ? labelText! + '*' : labelText,
        hintText: hintText,
        suffix: suffixButton
            ? InkWell(
                onTap: onSuffixTap,
                child: Text(
                  suffixButtonText,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : null,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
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
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 2,
          ),
        ),
      ),
    );
  }

  Padding buildPhoneCodePrefix() {
    return Padding(
      padding: const EdgeInsets.all(2),
      // child: Text(
      //   '+91',
      //   style: TextStyle(fontSize: 16),
      // ),
    );
  }

  getValidationMessage(String message) {
    String modifiedMessage = message
        .split(' ')
        .map((word) {
          return word[0].toLowerCase() + word.substring(1);
        })
        .join(' ');
    return "Enter a valid $modifiedMessage";
  }

  final OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    // borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: AppColors.primary),
    gapPadding: 8,
  );
  TextInputType buildTextInputType(type) {
    switch (type) {
      case InputType.email:
        return TextInputType.emailAddress;
      case InputType.password:
        return TextInputType.text;
      case InputType.number:
        return TextInputType.number;
      case InputType.phone:
        return TextInputType.number;
      case InputType.multiLine:
        return TextInputType.multiline;
      default:
        return TextInputType.text;
    }
  }
}

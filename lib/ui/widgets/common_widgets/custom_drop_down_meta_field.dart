import 'package:flutter/material.dart';
import 'package:scott_mobile_app/utils/constants.dart';

class CustomDropdownMetaField extends StatelessWidget {
  CustomDropdownMetaField({
    Key? key,
    required this.dropdownList,
    required this.lableText,
    required this.selectedType,
    required this.controller,
    required this.name,
    this.hintText,
    required enabled,
  }) : super(key: key);
  final dropdownList;
  final lableText;
  final selectedType;
  final controller;
  final String? hintText;
  final name;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.background,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        errorStyle: const TextStyle(color: AppColors.error, fontSize: 12.0),
        labelText: lableText,
        hintText: hintText,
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
      ),
      isEmpty: false,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedType != null ? selectedType : null,
          isDense: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
          onChanged: (String? newValue) {
            controller.dropMetaValueChange(newValue, name);
          },
          items: dropdownList.map<DropdownMenuItem<String>>((dynamic value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

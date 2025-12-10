// ignore_for_file: camel_case_types, invalid_use_of_protected_member, unused_local_variable, curly_braces_in_flow_control_structures, prefer_if_null_operators, prefer_const_constructors_in_immutables, use_super_parameters, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scott_mobile_app/controllers/registration_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_checkbox.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_drop_down_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_drop_down_meta_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_radio_button.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_textArea_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_text_field_v1.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/size_config.dart';

class RegistrationFormField extends StatefulWidget {
  @override
  _registerFormState createState() => _registerFormState();
  RegistrationFormField({Key? key, required controller})
    : _controller = controller,
      super(key: key);
  final RegistrationController _controller;
}

class _registerFormState extends State<RegistrationFormField> {
  final _formKey = GlobalKey<FormState>();
  final List<String> errors = [];

  void addError({String? error}) {
    if (!errors.contains(error))
      setState(() {
        errors.add(error != null ? error : '');
      });
  }

  void removeError({String? error}) {
    if (errors.contains(error))
      setState(() {
        errors.remove(error != null ? error : '');
      });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var element
                in widget._controller.dynamicForm.value.formField!)
              element.fieldType == "metafield"
                  ? buildMetaFormField(element)
                  : buildFormField(element),
            SizedBox(height: getProportionateScreenHeight(20)),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget._controller.isLoading.value
                    ? null
                    : () {
                        if (_formKey.currentState != null) {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            widget._controller.submitRegistration();
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
                ),
                child: widget._controller.isLoading.value
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget._controller.dynamicForm.value.form!.buttonLabel ??
                                "Submit",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward,
                            size: 20,
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildFormField(element) {
    Widget field;
    switch (element.type) {
      case 'text':
        field = buildTextField(element);
        break;
      case 'number':
        field = buildTextField(element);
        break;
      case 'select':
        field = buildSelectTextField(element);
        break;
      case 'radio':
        field = buildRadioButton(element);
        break;
      case 'checkbox':
        field = buildCheckboxField(element);
        break;
      case 'email':
        field = buildTextField(element);
        break;
      case 'password':
        field = buildTextField(element);
        break;
      case 'phone':
        field = buildTextField(element);
        break;
      case 'textarea':
        field = buildTextField(element);
        break;
      default:
        field = buildTextField(element);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: field,
    );
  }

  buildMetaFormField(element) {
    Widget field;

    if (element.metafield.type == "single-line-text" &&
        element.metafield.isPresetChoices == true) {
      field = buildSelectTextMetaField(element);
    } else {
      switch (element.metafield.type) {
        case "single-line-text":
          field = buildTextMetaField(element);
          break;
        case "integer":
          field = buildTextMetaField(element);
          break;
        case "multi-line-text":
          field = buildTextAreaMetaField(element);
          break;
        case "file":
          field = buildMetaFileUploader(element);
          break;
        default:
          field = buildTextMetaField(element);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: field,
    );
  }

  Container buildTextMetaField(element) {
    // print("buildTextMetaField element ----->>> ${element.toJson()}");
    return widget._controller.getHiddenField(element.metafield.name)
        ? Container(
            child: Column(
              children: [
                CustomTextFieldV1(
                  minlength: element.metafield.minimumCharacterCount,
                  maxlength: element.metafield.maximumCharacterCount,
                  textEditingController: getTextEditingController(element),
                  hintText: element.placeHolder,
                  labelText: element.label,
                  enabled: widget._controller.getDisableField(element.name),
                  errorMsg: element.required == true
                      ? 'Enter ' + element.label
                      : null,
                  inputType: widget._controller.getInputMetaType(element),
                  // pattern: validationPattern,
                  pattern: element.metafield.regularExpression,
                  controller: widget._controller,
                  isTextChanged: element.name == 'pincode',
                  onTextChange: element.name == 'pincode'
                      ? (value) {
                          widget._controller.onPinCodeChange(value, context);
                        }
                      : null,
                  isPhoneCode:
                      (element.name == 'whatsAppNumber' ||
                      element.name == 'mobileNumber'),
                ),
              ],
            ),
          )
        : Container();
  }

  Widget buildTextField(element) {
    var validationPattern;
    if (element.settings != null && element.settings.validation != null) {
      for (var validation in element.settings.validation) {
        // print("validation==1 ${validation.toJson()}");
        if (validation.rule == '3') {
          // print("validationPattern123 ${validation.rule}");
          // print("validationPattern123 ${validation.value}");
          validationPattern = validation.value;
          // print("validationPattern123 ${validationPattern}");
          break;
        } else if (validation.rule == '1') {
          validationPattern = r'^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,4}$';
          // print("validationPattern1234 ${validationPattern}");
          break;
        }
        // print("validationPattern==12 ${validationPattern}");
      }
    }
    // print("validationPattern==1 ${validationPattern}");
    return widget._controller.getHiddenField(element.name)
        ? Obx(() {
            var visibleField =
                widget._controller.visibilityField.value[element.name];
            return Container(
              child: Column(
                children: [
                  CustomTextFieldV1(
                    textEditingController: getTextEditingController(element),
                    hintText: element.placeHolder,
                    labelText: element.label,
                    enabled: widget._controller.getDisableField(element.name),
                    errorMsg: element.required == true
                        ? 'Enter ' + element.label
                        : null,
                    inputType: widget._controller.getInputType(element),
                    pattern: validationPattern,
                    suffixIcon: element.type == 'password'
                        ? visibleField == true
                              ? Icons.visibility
                              : Icons.visibility_off
                        : null,
                    onSuffixTap: element.type == 'password'
                        ? () {
                            widget._controller.changeVisibility(element.name);
                          }
                        : null,
                    controller: widget._controller,
                    isTextChanged: element.name == 'pincode',
                    onTextChange: element.name == 'pincode'
                        ? (value) {
                            widget._controller.onPinCodeChange(value, context);
                          }
                        : null,
                    isPhoneCode:
                        (element.name == 'whatsAppNumber' ||
                        element.name == 'mobileNumber'),
                  ),
                ],
              ),
            );
          })
        : Container();
  }

  Container buildTextAreaMetaField(element) {
    // print("buildTextAreaMetaField element ----->>> ${element.toJson()}");

    if (!widget._controller.getHiddenField(element.metafield.name)) {
      return Container();
    }

    bool isTextArea =
        widget._controller.getInputType(element) == TextInputType.multiline;

    return Container(
      child: Column(
        children: [
          CustomTextAreaFieldV1(
            textEditingController: getTextEditingController(element),
            hintText: element.placeHolder,
            labelText: element.label,
            enabled: widget._controller.getDisableField(element.name),
            errorMsg: element.required == true
                ? 'Enter ${element.label}'
                : null,
            inputType: widget._controller.getInputMetaType(element),
            pattern: element.metafield.regularExpression,
            controller: widget._controller,
            isTextChanged: element.name == 'pincode',
            onTextChange: element.name == 'pincode'
                ? (value) {
                    widget._controller.onPinCodeChange(value, context);
                  }
                : null,
            isPhoneCode:
                (element.name == 'whatsAppNumber' ||
                element.name == 'mobileNumber'),
          ),
        ],
      ),
    );
  }

  Widget buildMetaFileUploader(element) {
    // print("file element ----->>> ${element.toJson()}");

    if (!widget._controller.getHiddenField(element.metafield.name)) {
      return Container();
    }

    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Upload a file",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 15,
                  ),
                ),
                onPressed: () {
                  if (element.metafield.valueType == "multiple") {
                    widget._controller.pickFileBulk(
                      ImageSource.gallery,
                      element.sId,
                    );
                  } else {
                    widget._controller.pickFileSingle(
                      ImageSource.gallery,
                      element.sId,
                    );
                  }
                },
                child: const Text(
                  'Select File',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(width: 10),
              Obx(
                () => Flexible(
                  child: Text(
                    (widget._controller.videoNameMap[element.sId]
                                as List<String>?)
                            ?.join(", ") ??
                        "No file selected",
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Select a File between 5MB to 15MB",
            style: const TextStyle(color: Colors.black, fontSize: 12),
          ),
          const SizedBox(height: 10),
          Obx(
            () => widget._controller.isError.value
                ? Text(
                    widget._controller.errorMessage[element.sId] ?? "",
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  )
                : const SizedBox.shrink(),
          ),
          // SizedBox(height: 20),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     ElevatedButton(
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: Colors.black,
          //         padding: EdgeInsets.symmetric(vertical: 7, horizontal: 10),
          //       ),
          //       onPressed: () => Navigator.pop(Get.context!, false),
          //       child: const Text("Close"),
          //     ),
          //     SizedBox(width: 15),
          //     ElevatedButton(
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: Colors.black,
          //         padding: EdgeInsets.symmetric(vertical: 7, horizontal: 10),
          //       ),
          //       onPressed: () {
          //         widget._controller.uploadVideo(element.sId);
          //       },
          //       child: const Text("Upload"),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Container buildSelectTextField(element) {
    return widget._controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomDropdownField(
                  // name: element.name,
                  // enabled: widget._controller.getDisableField(element.name),
                  // placeholder: element.placeHolder,
                  dropdownList: element.settings.options,
                  lableText: element.label,
                  selectedType: getSelectType(element),
                  controller: widget._controller,
                ),
              ],
            ),
          )
        : Container();
  }

  Container buildSelectTextMetaField(element) {
    return widget._controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomDropdownMetaField(
                  name: element.name,
                  enabled: widget._controller.getDisableField(element.name),
                  hintText: element.placeHolder,
                  dropdownList: element.metafield.presetChoices,
                  lableText: element.label,
                  selectedType: getSelectmetafieldType(element),
                  controller: widget._controller,
                ),
              ],
            ),
          )
        : Container();
  }

  Container buildRadioButton(element) {
    return widget._controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomRadioButton(
                  controller: widget._controller,
                  enabled: widget._controller.getDisableField(element.name),
                  label: element.label,
                  name: element.name,
                  element: element,
                  options: element.settings.options,
                  value: getCheckBoxValue(element),
                ),
              ],
            ),
          )
        : Container();
  }

  Container buildCheckboxField(element) {
    return widget._controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                for (var input in element.settings.options)
                  CustomCheckbox(
                    controller: widget._controller,
                    name: element.name,
                    label: input.name,
                    element: input,
                    enabled: widget._controller.getDisableField(element.name),
                    value: getCheckBoxValue(element),
                  ),
              ],
            ),
          )
        : Container();
  }

  getSelectType(element) {
    var _fController = widget._controller.textController.value.firstWhere(
      (textField) => textField[element.name] != null,
    );
    if (_fController[element.name].text.isNotEmpty) {
      var value = _fController[element.name].text;
      var selectedType = element.settings.options.firstWhere(
        (da) => da.value == value,
      );
      if (selectedType != null)
        return selectedType;
      else
        return null;
    } else {
      return null;
    }
  }

  getSelectmetafieldType(element) {
    var _fController = widget._controller.textController.value.firstWhere(
      (textField) => textField[element.name] != null,
    );
    if (_fController[element.metafield.name] != null) {
      var value = _fController[element.metafield.name];
      var selectedType = element.metafield.presetChoices.firstWhere(
        (da) => da.value == value,
      );
      if (selectedType != null)
        return selectedType;
      else
        return null;
    } else {
      return null;
    }
  }

  getCheckBoxValue(element) {
    var textEditingController = widget._controller.textController.value
        .firstWhere((textField) => textField[element.name] != null);
    if (textEditingController[element.name].text.isNotEmpty)
      return textEditingController[element.name].text;
    else
      return null;
  }

  getTextEditingController(element) {
    var textEditingController = widget._controller.textController.value
        .firstWhere((textField) => textField[element.name] != null);
    return textEditingController[element.name];
  }
}

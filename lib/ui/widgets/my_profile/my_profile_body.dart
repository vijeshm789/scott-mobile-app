// ignore_for_file: invalid_use_of_protected_member, unused_element, unused_local_variable, unused_field, prefer_interpolation_to_compose_strings, use_build_context_synchronously, prefer_typing_uninitialized_variables, avoid_unnecessary_containers, no_leading_underscores_for_local_identifiers, curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:scott_mobile_app/controllers/profile_controller.dart';
import 'package:scott_mobile_app/models/enum.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_checkbox.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_drop_down_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_drop_down_meta_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_radio_button.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_textArea_field.dart';
import 'package:scott_mobile_app/ui/widgets/common_widgets/custom_text_field_v1.dart';
import 'package:scott_mobile_app/ui/widgets/my_profile/updatePassword_popup.dart';
import 'package:scott_mobile_app/utils/constants.dart';
import 'package:scott_mobile_app/utils/validation_helper.dart';

class MyProfileBody extends StatelessWidget {
  MyProfileBody({Key? key, required controller})
    : _controller = controller,
      super(key: key);

  final ProfileController _controller;
  final _formKey = GlobalKey<FormState>();
  final _emailFormKey = GlobalKey<FormState>();
  final _emailMetaFormKey = GlobalKey<FormState>();

  final _mobileFormKey = GlobalKey<FormState>();
  final RxString emailError = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Personal Information Section
            _buildModernSectionCard(
              icon: Icons.person_outline_rounded,
              title: 'Personal Information',
              sectionType: 'personal-info',
              formKey: _formKey,
              child: Form(key: _formKey, child: _buildPersonalInfo()),
            ),
            const SizedBox(height: 16),

            // Email Section
            if (_controller.dynamicForm.value.formField!.any(
              (element) => element.name == 'emailId',
            ))
              _buildModernSectionCard(
                icon: Icons.email_outlined,
                title: 'Email Id',
                sectionType: 'email-id',
                formKey: _emailFormKey,
                child: Form(key: _emailFormKey, child: _buildEmailInfo()),
              ),
            const SizedBox(height: 16),

            // Mobile Number Section
            if (_controller.dynamicForm.value.formField!.any(
              (element) => element.name == 'mobileNumber',
            ))
              _buildModernSectionCard(
                icon: Icons.phone_outlined,
                title: 'Mobile Number',
                sectionType: 'mobile-number',
                formKey: _mobileFormKey,
                child: Form(key: _mobileFormKey, child: _buildNumInfo()),
              ),
            const SizedBox(height: 16),

            // Password Section
            _buildPasswordCard(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildModernSectionCard({
    required IconData icon,
    required String title,
    required String sectionType,
    required GlobalKey<FormState> formKey,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Icon, Title and Action Buttons
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                // Action Buttons
                Obx(() {
                  final isActive =
                      _controller.activeSection.value == sectionType;
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isActive)
                        Material(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                          child: InkWell(
                            onTap: () {
                              _controller.cancelUpdate();
                              _controller.activeSection.value = '';
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (isActive) const SizedBox(width: 8),
                      Material(
                        color: isActive
                            ? AppColors.primary
                            : AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        child: InkWell(
                          onTap: () {
                            if (isActive) {
                              if (formKey.currentState != null) {
                                if (formKey.currentState!.validate()) {
                                  formKey.currentState!.save();
                                  _controller.submitUpdate();
                                }
                              }
                            } else {
                              _controller.activeSection.value = sectionType;
                            }
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isActive
                                      ? Icons.save_outlined
                                      : Icons.edit_outlined,
                                  size: 16,
                                  color: isActive
                                      ? Colors.white
                                      : AppColors.primary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isActive ? 'Save' : 'Edit',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isActive
                                        ? Colors.white
                                        : AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
            const SizedBox(height: 16),
            Divider(height: 1, color: Colors.grey.shade200),
            const SizedBox(height: 16),
            // Content
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.lock_outline_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Keep your account secure',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Material(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                onTap: () {
                  Get.bottomSheet(
                    MyUpdatePasswordPopup(),
                    enterBottomSheetDuration: const Duration(milliseconds: 200),
                    isScrollControlled: true,
                    backgroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.edit_outlined,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Change',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalInfo() {
    // print(
    //     "_controller.dynamicForm.value --->>>> ${_controller.dynamicForm.value.toJson()}");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var element in _controller.dynamicForm.value.formField!)
          if (!_controller.personalInforFields.contains(element.name)) ...[
            // buildFormField(element),
            element.fieldType == "metafield"
                ? buildMetaFormField(element)
                : buildFormField(element),
            const SizedBox(height: 10),
          ],
        // _buildTextField(
        //   'First Name',
        //   _controller.firstNameController,
        //   _controller.isEditingPersonalInfo.value,
        //   (value) => ValidationHelper.validate(InputType.text, value,
        //       errorMsg: "First Name is required"),
        // ),
        // _buildTextField(
        //   'Last Name',
        //   _controller.lastNameController,
        //   _controller.isEditingPersonalInfo.value,
        //   (value) => ValidationHelper.validate(InputType.text, value,
        //       errorMsg: "Last Name is required"),
        // ),
      ],
    );
  }

  Widget _buildEmailInfo() {
    var emailField = _controller.dynamicForm.value.formField!.firstWhere(
      (element) => element.name == 'emailId',
    );

    return CustomTextFieldV1(
      textEditingController: _controller.emailController,
      hintText: emailField.placeHolder,
      isReadOnly: _controller.activeSection.value != 'email-id',
      labelText: emailField.label,
      errorMsg: emailField.required == true
          ? 'Enter ' + emailField.label!
          : null,
      inputType: InputType.email,
      controller: _controller,
    );
  }

  Widget _buildNumInfo() {
    var mobileField = _controller.dynamicForm.value.formField!.firstWhere(
      (element) => element.name == 'mobileNumber',
    );
    return CustomTextFieldV1(
      textEditingController: _controller.mobileController,
      hintText: mobileField.placeHolder,
      isReadOnly: _controller.activeSection.value != 'mobile-number',
      labelText: mobileField.label,
      errorMsg: mobileField.required == true
          ? 'Enter ' + mobileField.label!
          : null,
      inputType: InputType.number,
      controller: _controller,
    );
  }

  Widget _buildAdditionalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          'GST Number',
          _controller.gstNumberController,
          _controller.isEditingAdditionalInfo.value,
          (value) => ValidationHelper.validate(
            InputType.text,
            value,
            errorMsg: "GST Number is required",
          ),
        ),
        _buildTextField(
          'Company Name',
          _controller.companyNameController,
          _controller.isEditingAdditionalInfo.value,
          (value) => ValidationHelper.validate(
            InputType.text,
            value,
            errorMsg: "Company Name is required",
          ),
        ),
        _buildTextField(
          'Additional Email Id',
          _controller.additionalEmailController,
          _controller.isEditingAdditionalInfo.value,
          (value) => ValidationHelper.validate(
            InputType.email,
            value,
            errorMsg: "Additional Email Id is required",
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    bool isEditing,
    String? Function(String?) validator,
  ) {
    final brightness = Theme.of(Get.context!).brightness;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        readOnly: !isEditing,
        cursorColor: brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
        decoration: InputDecoration(
          floatingLabelStyle: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        keyboardType: label.contains('Email')
            ? TextInputType.emailAddress
            : TextInputType.text,
        style: const TextStyle(fontSize: 13),
        validator: validator,
      ),
    );
  }

  Future<void> _showOtpDialog(BuildContext context) async {
    TextEditingController otpController = TextEditingController();
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter OTP'),
          content: TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: const InputDecoration(hintText: 'Enter 6-digit OTP'),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Submit'),
              onPressed: () async {
                await _controller.verifyOtpAndSaveEmail(otpController.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _handleEditToggle(RxBool isEditing, VoidCallback updateFunction) {
    _closeOtherSections(isEditing);
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      updateFunction();
    }
  }

  void _closeOtherSections(RxBool activeSection) {
    if (activeSection != _controller.isEditingPersonalInfo) {
      _controller.isEditingPersonalInfo.value = false;
    }
    if (activeSection != _controller.isEditingEmail) {
      _controller.isEditingEmail.value = false;
    }
    if (activeSection != _controller.isEditingMobile) {
      _controller.isEditingMobile.value = false;
    }
    if (activeSection != _controller.isEditingAdditionalInfo) {
      _controller.isEditingAdditionalInfo.value = false;
    }
  }

  buildFormField(element) {
    switch (element.type) {
      case 1:
        return buildTextField(element);
      case 2:
        return buildTextField(element);
      case 4:
        return buildSelectTextField(element);
      case 5:
        return buildRadioButton(element);
      case 6:
        return buildCheckboxField(element);
      case 7:
        return buildTextField(element);
      case 8:
        return buildTextField(element);
      case 9:
        return buildTextField(element);
      case 11:
        return buildTextField(element);
      default:
        return buildTextField(element);
    }
  }

  buildMetaFormField(element) {
    if (element.metafield.type == "single-line-text" &&
        element.metafield.isPresetChoices == true) {
      return buildSelectTextMetaField(element);
    }

    if (element.metafield.type == "single-line-text" &&
        element.metafield.key == "email_id") {
      return _buildEmailMetaInfo(element);
    }

    if (element.metafield.type == "integer") {
      return _buildMobileMetaInfo(element);
    }

    switch (element.metafield.type) {
      case "single-line-text":
        return buildTextMetaField(element);
      case "multi-line-text":
        return buildTextAreaMetaField(element);
      case "file":
        return buildMetaFileUploader(element);
      default:
        return buildTextMetaField(element);
    }
  }

  Container buildTextField(element) {
    var validationPattern;
    if (element.settings != null && element.settings.validation != null) {
      for (var validation in element.settings.validation) {
        if (validation.rule == '3') {
          validationPattern = validation.value;
          break;
        } else if (validation.rule == '1') {
          validationPattern = r'^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,4}$';
          break;
        }
      }
    }
    return _controller.getHiddenField(element.name)
        ? Container(
            child: Column(
              children: [
                CustomTextFieldV1(
                  textEditingController: getTextEditingController(element),
                  hintText: element.placeHolder,
                  isReadOnly:
                      _controller.activeSection.value != 'personal-info',
                  labelText: element.label,
                  enabled: _controller.getDisableField(element.name),
                  errorMsg: element.required == true
                      ? 'Enter ' + element.label
                      : null,
                  inputType: _controller.getInputType(element),
                  pattern: validationPattern,
                  controller: _controller,
                  isTextChanged: element.name == 'pincode',
                  onTextChange: element.name == 'pincode'
                      ? (value) {
                          _controller.onPinCodeChange(value, Get.context);
                        }
                      : null,
                  isPhoneCode:
                      (element.name == 'whatsAppNumber' ||
                      element.name == 'mobileNumber'),
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container buildTextMetaField(element) {
    return _controller.getHiddenField(element.metafield.name)
        ? Container(
            child: Column(
              children: [
                CustomTextFieldV1(
                  minlength: element.metafield.minimumCharacterCount,
                  maxlength: element.metafield.maximumCharacterCount,
                  textEditingController: getTextEditingController(element),
                  hintText: element.placeHolder,
                  labelText: element.label,
                  enabled: _controller.getDisableField(element.name),
                  errorMsg: element.required == true
                      ? 'Enter ' + element.label
                      : null,
                  inputType: _controller.getInputMetaType(element),
                  // pattern: validationPattern,
                  pattern: element.metafield.regularExpression,
                  controller: _controller,
                  isTextChanged: element.name == 'pincode',
                  onTextChange: element.name == 'pincode'
                      ? (value) {
                          _controller.onPinCodeChange(value, Get.context);
                        }
                      : null,
                  isPhoneCode:
                      (element.name == 'whatsAppNumber' ||
                      element.name == 'mobileNumber'),
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container _buildMobileMetaInfo(element) {
    return _controller.getHiddenField(element.metafield.name)
        ? Container(
            child: Column(
              children: [
                CustomTextFieldV1(
                  minlength: element.metafield.minimumCharacterCount,
                  maxlength: element.metafield.maximumCharacterCount,
                  textEditingController: getTextEditingController(element),
                  hintText: element.placeHolder,
                  labelText: element.label,
                  enabled: _controller.getDisableField(element.name),
                  errorMsg: element.required == true
                      ? 'Enter ' + element.label
                      : null,
                  inputType: _controller.getInputMetaType(element),
                  // pattern: validationPattern,
                  pattern: element.metafield.regularExpression,
                  controller: _controller,
                  isTextChanged: element.name == 'pincode',
                  onTextChange: element.name == 'pincode'
                      ? (value) {
                          _controller.onPinCodeChange(value, Get.context);
                        }
                      : null,
                  isPhoneCode:
                      (element.name == 'whatsAppNumber' ||
                      element.name == 'mobileNumber'),
                  isReadOnly:
                      _controller.activeSection.value != 'personal-info',
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container _buildEmailMetaInfo(element) {
    return _controller.getHiddenField(element.metafield.name)
        ? Container(
            child: Column(
              children: [
                CustomTextFieldV1(
                  minlength: element.metafield.minimumCharacterCount,
                  maxlength: element.metafield.maximumCharacterCount,
                  textEditingController: getTextEditingController(element),
                  hintText: element.placeHolder,
                  labelText: element.label,
                  enabled: _controller.getDisableField(element.name),
                  errorMsg: element.required == true
                      ? 'Enter ' + element.label
                      : null,
                  inputType: _controller.getInputMetaType(element),
                  // pattern: validationPattern,
                  pattern: element.metafield.regularExpression,
                  controller: _controller,
                  isTextChanged: element.name == 'pincode',
                  onTextChange: element.name == 'pincode'
                      ? (value) {
                          _controller.onPinCodeChange(value, Get.context);
                        }
                      : null,
                  isPhoneCode:
                      (element.name == 'whatsAppNumber' ||
                      element.name == 'mobileNumber'),
                  isReadOnly:
                      _controller.activeSection.value != 'personal-info',
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Widget buildMetaFileUploader(element) {
    var metafield = _controller.profileData.value['metafields']?.firstWhere(
      (meta) => meta['customDataId'] == element.metafield.sId,
      orElse: () => null,
    );

    if (metafield == null ||
        !_controller.getHiddenField(element.metafield.name)) {
      return Container();
    }

    String title = metafield['key'] ?? "Change a file";
    List<Map<String, dynamic>> files = [];

    if (metafield['customDataValueType'] == "multiple") {
      files = List<Map<String, dynamic>>.from(
        metafield['references']?['files'] ?? [],
      );
    } else if (metafield['customDataValueType'] == "single") {
      var file = metafield['reference']?['file'];
      if (file != null) files.add(file);
    }

    return Container(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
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
                  if (metafield['customDataValueType'] == "multiple") {
                    _controller.pickFileBulk(
                      ImageSource.gallery,
                      element.metafield.sId,
                    );
                  } else {
                    _controller.pickFileSingle(
                      ImageSource.gallery,
                      element.metafield.sId,
                    );
                  }
                },
                child: const Text(
                  'Select File',
                  style: TextStyle(fontSize: 12, color: AppColors.secondary),
                ),
              ),
              const SizedBox(width: 10),
              files.isNotEmpty
                  ? Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: files.map((file) {
                          return GestureDetector(
                            onTap: () => _controller.openFile(file['fileUrl']),
                            child: Text(
                              file['fileName'] ?? "Unnamed File",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                      ),
                    )
                  : const Text(
                      "No file selected",
                      style: TextStyle(fontSize: 12),
                    ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Select a File between 5MB to 15MB",
            style: TextStyle(color: Colors.black, fontSize: 12),
          ),
          const SizedBox(height: 10),
          Obx(
            () => _controller.isError.value
                ? Text(
                    _controller.errorMessage[metafield['_id']] ?? "",
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Container buildSelectTextField(element) {
    return _controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomDropdownField(
                  // name: element.name,
                  // enabled: _controller.getDisableField(element.name),
                  // placeholder: element.placeHolder,
                  dropdownList: element.settings.options,
                  lableText: element.label,
                  selectedType: getSelectType(element),
                  controller: _controller,
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container buildTextAreaMetaField(element) {
    // print("buildTextAreaMetaField element ----->>> ${element.toJson()}");

    if (!_controller.getHiddenField(element.metafield.name)) {
      return Container();
    }

    bool isTextArea =
        _controller.getInputType(element) == TextInputType.multiline;

    return Container(
      child: Column(
        children: [
          CustomTextAreaFieldV1(
            textEditingController: getTextEditingController(element),
            hintText: element.placeHolder,
            labelText: element.label,
            enabled: _controller.getDisableField(element.name),
            errorMsg: element.required == true
                ? 'Enter ${element.label}'
                : null,
            inputType: _controller.getInputMetaType(element),
            pattern: element.metafield.regularExpression,
            controller: _controller,
            isTextChanged: element.name == 'pincode',
            onTextChange: element.name == 'pincode'
                ? (value) {
                    _controller.onPinCodeChange(value, Get.context);
                  }
                : null,
            isPhoneCode:
                (element.name == 'whatsAppNumber' ||
                element.name == 'mobileNumber'),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Container buildRadioButton(element) {
    return _controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomRadioButton(
                  controller: _controller,
                  enabled: _controller.getDisableField(element.name),
                  label: element.label,
                  name: element.name,
                  element: element,
                  options: element.settings.options,
                  value: getCheckBoxValue(element),
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container buildCheckboxField(element) {
    return _controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                for (var input in element.settings.options)
                  CustomCheckbox(
                    controller: _controller,
                    name: element.name,
                    label: input.name,
                    element: input,
                    enabled: _controller.getDisableField(element.name),
                    value: getCheckBoxValue(element),
                  ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  Container buildSelectTextMetaField(element) {
    return _controller.getHiddenField(element.name) == true
        ? Container(
            child: Column(
              children: [
                CustomDropdownMetaField(
                  name: element.name,
                  enabled: _controller.getDisableField(element.name),
                  hintText: element.placeHolder,
                  dropdownList: element.metafield.presetChoices,
                  lableText: element.label,
                  selectedType: getSelectmetafieldType(element),
                  controller: _controller,
                ),
                const SizedBox(height: 10),
              ],
            ),
          )
        : Container();
  }

  getSelectmetafieldType(element) {
    var _fController = _controller.textController.value.firstWhere(
      (textField) => textField[element.name] != null,
    );
    if (_fController[element.metafield.name] != null) {
      var value = _fController[element.metafield.name];
      var selectedType = element.metafield.presetChoices.firstWhere(
        (da) => da.value == value,
      );
      // print("selectedType---->>> ${selectedType}");
      if (selectedType != null)
        return selectedType;
      else
        return null;
    } else {
      return null;
    }
  }

  getSelectType(element) {
    var _fController = _controller.textController.value.firstWhere(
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

  getCheckBoxValue(element) {
    var textEditingController = _controller.textController.value.firstWhere(
      (textField) => textField[element.name] != null,
    );
    if (textEditingController[element.name].text.isNotEmpty)
      return textEditingController[element.name].text;
    else
      return null;
  }

  getTextEditingController(element) {
    // print("element.name---->>> ${element.toJson()}");
    var textEditingController = _controller.textController.value.firstWhere(
      (textField) => textField[element.name] != null,
    );
    return textEditingController[element.name];
  }

  Widget _buildSearchAndInviteRow(BuildContext context) {
    // return Row(
    //   children: [
    //     SizedBox(width: 10),
    //     ElevatedButton(
    //       onPressed: () => _showFormPopup(context, isEdit: false),
    //       child: Text('Change Password'),
    //     ),
    //   ],
    // );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Password",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: () {
            // updateController.assignRegistrationForm(
            //     _controller.userProfile.value, 'personal-info');
            // updateController.setInitialValues(
            //     _controller.userProfile.value, 'personal-info');
            Get.bottomSheet(
              Container(child: MyUpdatePasswordPopup()),
              enterBottomSheetDuration: const Duration(milliseconds: 200),
              isScrollControlled: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            );
            // .then((value) {
            //   _controller.getProfile(_controller.userId);
            // });
          },
          child: const Text(
            "Change",
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ),
      ],
    );
  }

  void _showFormPopup(BuildContext context, {required bool isEdit}) {
    final TextEditingController oldPassWordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmNewPasswordController =
        TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16.0,
            right: 16.0,
            top: 16.0,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: oldPassWordController,
                    decoration: const InputDecoration(
                      labelText: 'Old Password *',
                    ),
                    obscureText: true,
                    validator: (value) => value!.trim().isEmpty
                        ? 'Current Password is required'
                        : null,
                  ),
                  TextFormField(
                    controller: newPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'New Password *',
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'New Password is required';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: confirmNewPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'Confirm New Password *',
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm Password is required';
                      }
                      if (value != newPasswordController.text) {
                        return "New Password and Confirm Password don't match";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pop(context);
                        // Call API or perform password change logic
                      }
                    },
                    child: const Text('Change Password'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
